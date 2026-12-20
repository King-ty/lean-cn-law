import CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusal

/-!
# 劳动仲裁组庭、回避与解聘的证据界限

[《中华人民共和国劳动争议调解仲裁法》](https://chinajob.mohrss.gov.cn/c/2022-07-15/356212.shtml)（2008-05-01 起施行的版本）。
从受理时点分别检查组庭、通知的工作日数和先后顺序，分开检验回避决定与通知的形式，再核对回避和解聘各自的法定事由。
-/

namespace CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence
open CnLaw.Organization
open CnLaw.Semantics.LaborArbitration.FormationRecusal

theorem composition_negated_iff (n : Nat) (chair sole : FactStatus) :
    composition.expected n chair sole = .negated ↔
      (n ≠ 3 ∨ chair = .negated) ∧ (n ≠ 1 ∨ sole = .negated) := by
  by_cases h : n = 3
  · subst n
    simp [composition]
  · by_cases k : n = 1 <;> simp [composition, h, k]

theorem composition_pending_iff (n : Nat) (chair sole : FactStatus) :
    composition.expected n chair sole = .undetermined ↔
      (n = 3 ∧ chair = .undetermined) ∨ (n = 1 ∧ sole = .undetermined) := by
  by_cases h : n = 3
  · subst n
    simp [composition]
  · by_cases k : n = 1 <;> simp [composition, h, k]

theorem formation_notice_negated_iff (a b : Option Nat) (written actual : FactStatus) :
    formationNotice.expected a b written actual = .negated ↔
      (written = .negated ∨ actual = .negated) ∨ (∃ d, a = some d ∧ 5 < d) ∨
      (∃ x y, a = some x ∧ b = some y ∧ y < x) ∨ (∃ d, b = some d ∧ 5 < d) := by
  cases a <;> cases b <;>
    simp [formationNotice, FactStatus.and_eq_negated_iff, FactStatus.ofBool_eq_negated_iff]

theorem formation_notice_proved_iff (a b : Option Nat) (w x : FactStatus) :
    formationNotice.expected a b w x = .established ↔
      (w = .established ∧ x = .established) ∧
        ∃ d e, a = some d ∧ b = some e ∧ d ≤ e ∧ e ≤ 5 := by
  cases a <;> cases b <;>
    simp [formationNotice, FactStatus.and_eq_established_iff,
      FactStatus.ofBool_eq_established_iff] <;> omega

theorem recusal_negated_iff (g : Grounds) :
    recusal.expected g = .negated ↔
      ((g.party = .negated ∧ g.kinOfParty = .negated ∧ g.kinOfAgent = .negated) ∧
        g.interested = .negated) ∧
      (g.otherRelation = .negated ∨ g.possiblePrejudice = .negated) ∧
      g.privateMeeting = .negated ∧ g.acceptedHospitalityOrGifts = .negated := by
  simp only [recusal, FactStatus.or_eq_negated_iff, FactStatus.and_eq_negated_iff]

theorem recusal_decision_negated_iff (r : Response) :
    (handling.expected r).1 = .negated ↔
      (r.competent = .negated ∨ ∃ d, r.decisionDays = some d ∧ 3 < d) ∨
      r.writtenDecision = .negated ∧ (r.oralDecision = .negated ∨ r.recorded = .negated) := by
  simp only [handling, FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff]
  cases r.decisionDays <;> simp [FactStatus.ofBool_eq_negated_iff]

theorem recusal_notice_negated_iff (r : Response) :
    (handling.expected r).2 = .negated ↔
      r.oralNotice = .negated ∧ r.writtenNotice = .negated :=
  FactStatus.or_eq_negated_iff _ _

theorem decision_before_notice_evidence (d : Nat) (h : d ≤ 3) (written : FactStatus) :
    handling.expected ⟨.established, some d, .established, .established,
      .negated, .negated, written⟩ = (.established, written) := by
  cases written <;> simp [handling, h, FactStatus.ofBool, FactStatus.or, FactStatus.and]

theorem removal_negated_iff (g : Grounds) (bribe abuse award : FactStatus) :
    dismissal.expected g bribe abuse award = .negated ↔
      (g.privateMeeting = .negated ∧ g.acceptedHospitalityOrGifts = .negated) ∧
      bribe = .negated ∧ abuse = .negated ∧ award = .negated := by
  simp only [dismissal, FactStatus.or_eq_negated_iff]

theorem interest_and_award_separate (g : Grounds) (award : FactStatus)
    (hi : g.interested = .established) (hm : g.privateMeeting = .negated)
    (hg : g.acceptedHospitalityOrGifts = .negated) :
    recusal.expected g = .established ∧
      dismissal.expected g .negated .negated award = award := by
  exact ⟨(grounds_iff g).mpr (.inl (.inr hi)), by
    simp only [dismissal, hm, hg, FactStatus.negated_or]⟩

end CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence
