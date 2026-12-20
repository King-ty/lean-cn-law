## Evidence for tribunal formation, recusal and removal in labour arbitration

[Statutory text](https://chinajob.mohrss.gov.cn/c/2022-07-15/356212.shtml) (edition effective 2008-05-01, `cn_09_007`)

Module and namespace: `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence`.

Check both time limits from acceptance, distinguish a recusal decision from its notice, and separate the grounds for recusal from those for removal.

| Article | Boundary tested | Lean theorem |
| --- | --- | --- |
| [Art. 31](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L14) | A panel of three needs a chair. A sole arbitrator needs eligibility. Other counts fail. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.composition_negated_iff` |
| [Art. 31](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L22) | Only the fact required for the selected panel size can leave the result open. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.composition_pending_iff` |
| [Art. 32](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L30) | A disproved form, actual notice, deadline or chronological order suffices even with missing dates. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.formation_notice_negated_iff` |
| [Art. 32](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L37) | Both dates are required for a positive result. Formation cannot follow notice, and notice must be within five working days. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.formation_notice_proved_iff` |
| [Art. 33](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L45) | Exclude every alternative ground. The relationship and prejudice test fails if either component is denied. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_negated_iff` |
| [Art. 33](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L53) | The decision fails for lack of authority, delay beyond three working days, or failure of both permitted forms. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_decision_negated_iff` |
| [Art. 33](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L60) | Both notice methods must be denied. A late decision alone cannot negate notice. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_notice_negated_iff` |
| [Art. 33](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L65) | A timely recorded oral decision can be established while notice remains open. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.decision_before_notice_evidence` |
| [Art. 34](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L70) | Excluding removal requires denying both contact grounds and all three additional grounds. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.removal_negated_iff` |
| [Art. 34](../../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L76) | An established interest requires recusal. Where the other removal grounds fail, removal tracks the unlawful award fact alone. | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.interest_and_award_separate` |

The [case handling rules](https://hrss.sz.gov.cn/gkmlpt/content/5/5529/post_5529637.html) govern decision form and working days under Arts. 11, 37 and 80. Eligibility, authority, same-day order and elapsed working days are external facts. Formation and notification have occurred. A duty to remove does not establish actual removal.
