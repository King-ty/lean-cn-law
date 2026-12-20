## 公务员定期考核通知、处分程序与自动解除的证据边界

[《中华人民共和国公务员法》](https://www.stats.gov.cn/gk/tjfg/xgfxfg/202503/t20250310_1958920.html)（2019-06-01 起施行的版本，`cn_04_045`）

模块与命名空间均为 `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence`。

定期考核结果已定，书面通知却未送达本人，能否抹去既有等次？处分已经期满，但有无再次违纪违法还待查，能否确认自动解除？

分别核对通知是否合规、等次及用途是否可知、处分程序是否符合要求、自动解除条件是否齐备。只要查实因申辩加重处分，其他环节即使尚待核实，也足以否定本次程序合规。

| 条文 | 场景 | 核验边界 | Lean 定理 |
| --- | --- | --- | --- |
| [第38条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L14) | 结果已定 | 未用书面形式或未通知本人，任一项查实就能否定合规。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.notice_defect_iff` |
| [第38条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L19) | 通知证据不全 | 一项待查且另一项没有查明不合规时，通知结论待定。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.notice_pending_iff` |
| [第39条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L24) | 区分等次与手续 | 只在等次未知时缺少用途输出。书面形式或通知对象的缺陷不删除已知等次。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.uses_missing_iff` |
| [第39条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L28) | 更正通知 | 固定等次，改变两项通知证据，不改变用途输出。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.uses_stable_under_notice_change` |
| [第63条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L32) | 程序缺陷 | 范围已明时，九项中缺任一必要步骤或因申辩加重处分，就能否定合规。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.discipline_defect_iff` |
| [第63条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L44) | 未确认适用 | 即使部分材料显示缺陷，未确认适用时仍不作本项程序判断。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.discipline_unconfirmed_scope` |
| [第63条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L49) | 因申辩加重 | 一旦查明因申辩加重，就无须等其他证据齐备才否定合规。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.defence_aggravation_decisive` |
| [第65条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L55) | 不能自动解除 | 开除、未期满、没有悔改表现、再次违纪违法，任一项查实即排除本次自动解除。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.release_barred_iff` |
| [第65条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L64) | 期满且已悔改 | 开除以外的处分，期满且有悔改表现时，自动解除判断随再次违纪违法的认定反向变化。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.repeat_controls_release` |
| [第65条](../../../CnLaw/Semantics/Administrative/CivilServant/DisciplineEvidence.lean#L68) | 解除后果 | 不能确认自动解除时，把该结果传入解除后果模型，两项效果都保留待定。 | `CnLaw.Semantics.Administrative.CivilServant.DisciplineEvidence.unconfirmed_release_effects` |

只核已有模型的第38、39、63、65条。处分程序限第63条第2、3款的既定适用范围。期满由外部核定。解除条件未满足不表示永远不能解除，解除也不直接决定晋升。
