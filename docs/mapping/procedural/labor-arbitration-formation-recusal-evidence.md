## 劳动仲裁组庭、回避与解聘的证据界限

[《中华人民共和国劳动争议调解仲裁法》](https://chinajob.mohrss.gov.cn/c/2022-07-15/356212.shtml)（2008-05-01 起施行的版本，`cn_09_007`）

模块与命名空间均为 `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence`。

组庭日期未查明时，能否仅凭通知逾期判定程序不符？回避理由成立时，解聘条件也一定成立吗？

从受理时点分别检查组庭、通知的工作日数和先后顺序，分开检验回避决定与通知的形式，再核对回避和解聘各自的法定事由。

| 条文 | 场景 | 核验边界 | Lean 定理 |
| --- | --- | --- | --- |
| [第31条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L14) | 人数与资格 | 三人看首席，独任看准入，其他人数直接不符。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.composition_negated_iff` |
| [第31条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L22) | 待核分支 | 人数合规时，只有相应资格或首席未明才待核。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.composition_pending_iff` |
| [第32条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L30) | 日期缺失 | 书面、实际通知、任一五日期限或先后关系有明确反证，即可判否。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.formation_notice_negated_iff` |
| [第32条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L37) | 五日内组庭并通知 | 书面及实际通知成立，还须二者日数已知、组庭不晚于通知且通知不超过第五日。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.formation_notice_proved_iff` |
| [第33条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L45) | 排除回避 | 需排除身份、近亲属、利害和接触事由，其他关系与影响风险至少一项不成立。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_negated_iff` |
| [第33条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L53) | 回避决定 | 无权、超过三个工作日或书面及合规口头决定均被排除时，决定环节判否。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_decision_negated_iff` |
| [第33条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L60) | 决定通知 | 口头、书面通知均被否定才排除通知形式，不以决定逾期替代。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.recusal_notice_negated_iff` |
| [第33条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L65) | 决定与通知异值 | 有权且三日内作出有笔录的口头决定，通知方式未明可单独待核。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.decision_before_notice_evidence` |
| [第34条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L70) | 排除解聘触发 | 须同时排除两类不当接触、索贿受贿、徇私舞弊和枉法裁决。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.removal_negated_iff` |
| [第34条](../../../CnLaw/Semantics/Procedural/LaborArbitration/FormationRecusalEvidence.lean#L76) | 回避与解聘分流 | 利害关系成立且两类接触与另两类行为已排除时，解聘触发仍随枉法裁决事实变化。 | `CnLaw.Semantics.Procedural.LaborArbitration.FormationRecusalEvidence.interest_and_award_separate` |

沿用[《劳动人事争议仲裁办案规则》](https://hrss.sz.gov.cn/gkmlpt/content/5/5529/post_5529637.html)第11、37、80条的决定形式与工作日口径。独任资格、决定权限、同日先后和日数由外部核定。仅核对已经实施的组庭及通知，解聘事由不代表已解聘。
