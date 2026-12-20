## Evidence for civil service assessment notices, disciplinary procedure and automatic release

[Statutory text](https://www.stats.gov.cn/gk/tjfg/xgfxfg/202503/t20250310_1958920.html) (edition effective 2019-06-01, `cn_04_045`)

Module and namespace: `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence`.

A known rating still has its statutory uses if the notice failed. The procedure check treats a proven increase in punishment because of a defence as a defect even if other steps remain unresolved. The release check separately tracks expiry, repentance and a repeat violation.

| Article | Boundary tested | Lean theorem |
| --- | --- | --- |
| [Art. 38](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L14) | For a known rating, lack of writing or failure to notify the employee defeats compliance. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.notice_defect_iff` |
| [Art. 38](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L19) | A missing finding leaves notice unresolved unless a defect is already known. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.notice_pending_iff` |
| [Art. 39](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L24) | The rating and uses are absent exactly when the rating itself is missing. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.uses_missing_iff` |
| [Art. 39](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L28) | Varying either notice fact never changes the rating and uses component. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.uses_stable_under_notice_change` |
| [Art. 63](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L32) | Within scope, any one missing safeguard or an increase due to a defence defeats compliance. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.discipline_defect_iff` |
| [Art. 63](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L44) | A procedure outside the confirmed scope yields no finding even with adverse evidence. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.discipline_unconfirmed_scope` |
| [Art. 63](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L49) | An increase because of a defence suffices even if the remaining findings are incomplete. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.defence_aggravation_decisive` |
| [Art. 65](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L55) | Expulsion, an unexpired term, lack of repentance or a repeat violation rules out automatic release. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.release_barred_iff` |
| [Art. 65](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L64) | After expiry with repentance, release for a non-expulsion sanction depends on the repeat violation finding in all three states. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.repeat_controls_release` |
| [Art. 65](../../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L68) | Feeding an unconfirmed automatic release into the effects test leaves both effects unresolved. | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.unconfirmed_release_effects` |

The procedural test covers Article 63 paragraphs 2 and 3 within their stated scope. Expiry is an input. Failure of this release test does not preclude later release, and release does not establish eligibility for promotion.
