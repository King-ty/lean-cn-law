import CnLaw.Semantics.Administrative.CivilServant.Discipline

/-!
# 公务员定期考核通知、处分程序与自动解除的证据边界

[《中华人民共和国公务员法》](https://www.stats.gov.cn/gk/tjfg/xgfxfg/202503/t20250310_1958920.html)（2019-06-01 起施行的版本）。
分别核对通知是否合规、等次及用途是否可知、处分程序是否符合要求、自动解除条件是否齐备。只要查实因申辩加重处分，其他环节即使尚待核实，也足以否定本次程序合规。
-/

namespace CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence
open CnLaw.Organization
open CnLaw.Semantics.CivilServant.Discipline

theorem notice_defect_iff (r : Rating) (w p : FactStatus) :
    ratingNotice.expected (some r) w p = .negated ↔
      w = .negated ∨ p = .negated := by
  cases r <;> exact FactStatus.and_eq_negated_iff w p

theorem notice_pending_iff (r : Rating) (w p : FactStatus) :
    ratingNotice.expected (some r) w p = .undetermined ↔
      (w = .undetermined ∧ p ≠ .negated) ∨ (w ≠ .negated ∧ p = .undetermined) := by
  cases r <;> exact FactStatus.and_eq_undetermined_iff w p

theorem uses_missing_iff (r : Option Rating) (w p : FactStatus) :
    (assessment.expected r w p).2 = none ↔ r = none := by
  cases r <;> simp [assessment]

theorem uses_stable_under_notice_change (r : Option Rating) (w p w' p' : FactStatus) :
    (assessment.expected r w p).2 = (assessment.expected r w' p').2 := by
  rfl

theorem discipline_defect_iff (f : Record) :
    procedure.expected .established f = .negated ↔
      f.investigationOrdered = .negated ∨ f.findingsDisclosed = .negated ∨
      f.basisDisclosed = .negated ∨ f.hearingRespected = .negated ∨
      f.aggravatedForDefence = .established ∨ f.timely = .negated ∨
      f.competent = .negated ∨ f.prescribedProcedure = .negated ∨
      f.writtenToPerson = .negated := by
  change FactStatus.all [f.investigationOrdered, f.findingsDisclosed, f.basisDisclosed,
    f.hearingRespected, f.aggravatedForDefence.not, f.timely, f.competent,
    f.prescribedProcedure, f.writtenToPerson] = .negated ↔ _
  simp [FactStatus.all, FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

theorem discipline_unconfirmed_scope (a : FactStatus) (f : Record)
    (h : a ≠ .established) :
    procedure.expected a f = .undetermined := by
  cases a <;> first | contradiction | rfl

theorem defence_aggravation_decisive (f : Record) :
    procedure.expected .established { f with aggravatedForDefence := .established } =
      .negated := by
  rw [discipline_defect_iff]
  simp

theorem release_barred_iff (p : Penalty) (elapsed repent again : FactStatus) :
    automatic.expected .established p elapsed repent again = .negated ↔
      p = .expulsion ∨ elapsed = .negated ∨ repent = .negated ∨
        again = .established := by
  change (if p = .expulsion then FactStatus.negated else
    elapsed.and (repent.and again.not)) = .negated ↔ _
  by_cases hp : p = .expulsion <;>
    simp [hp, FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

theorem repeat_controls_release (p : Penalty) (hp : p ≠ .expulsion) (again : FactStatus) :
    automatic.expected .established p .established .established again = again.not := by
  cases p <;> cases again <;> first | contradiction | rfl

theorem unconfirmed_release_effects (p : Penalty) (e r a : FactStatus)
    (h : p = .expulsion ∨ e ≠ .established ∨ r ≠ .established ∨ a ≠ .negated) :
    afterRelease.expected p (automatic.expected .established p e r a) =
      (.undetermined, .undetermined) := by
  simp only [civil_release_effects, civil_automatic_release]
  rcases h with h | h | h | h <;> simp [h]

end CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence
