# Does adding a more qualified firm allow joint contracting?

The [PRC Construction Law](https://www.beijing.gov.cn/zhengce/zhengcefagui/qtwj/202307/t20230719_3165353.html) was amended for the second time with effect from 2019-04-23. Articles 24–29 apply to distinct actors. First establish nested permitted scopes in one specialty. Rank those scopes and the project's minimum requirement by increasing capacity, independently of certificate numbering. Supply a complete roster of distinct firms.

Lean · `CnLaw.Semantics.Economic.Construction.JointContracting`

| Article | Check | Theorem |
|---|---|---|
| 24 | The work requires one contractor but is divided and awarded to at least two | `division_iff` |
| 24 | A single recipient cannot satisfy this prohibition | `one_recipient` |
| 25 | For contractor procurement, specifying the goods, maker or supplier triggers the bar | `designation_iff` |
| 25 | Specifying only the supplier suffices when procurement is allocated to the contractor. An unknown allocation stays open | `supplier_alone` |
| 26 | A lawfully obtained certificate and sufficient permitted scope are both required | `qualification_iff` |
| 27 | Large or structurally complex work, at least two firms, each certified and within scope | `joint_iff` |
| 27 | The lower capacity governs for two certified firms | `lower_limit` |
| 27 | Adding firms cannot cure an existing scope failure | `no_upgrade` |
| 27 | Separate one contractor, two qualified firms and unknown certification | `two_firms_boundary` |
| 28 | Transfer all work directly or divide it all and transfer the pieces as purported subcontracts | `pass_iff` |
| 28 | An undivided award under Article 24 may still be followed by wholesale transfer | `award_and_pass_differ` |
| 29 | Partial work, qualification, a contractual provision or owner approval, and the structural-work limit | `subcontract_iff` |
| 29 | Approval can replace a missing contractual provision but cannot cure other failures | `approval_limits` |
| 29 | Unqualified recipients and further subcontracting are separate prohibitions | `independent_bars` |
| 29 | Compare Article 27. Each liability route needs its own relationship and performance scope | `shared_scope` |
| 27 | Joint contract performance and Article 29 responsibility to the owner for subcontracted work can differ | `separate_scopes` |

Determine qualification, project type, actual subcontracting and enforceable contractual relationships externally. Article 24 counts distinct award recipients, independently of contract counts or internal consortium size. Article 29(2) also sets separate contractual duties from general contractor to owner and from subcontractor to general contractor. Only joint and several liability is tested here. Unknown facts stay open unless a known failure defeats a necessary condition.

[Article 78 of the Construction Project Quality Management Regulations](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_e42ecef60e9146af83cf9846821fac6c.html) separately defines divided awards, illegal subcontracting and transfer. [Article 12 of the 2019 ministerial measures](https://gzw.sz.gov.cn/zwfw/cjwt/content/post_12631515.html) separately addresses steel structures and labor services in administrative classification. These statutory checks cannot decide administrative liability, contract validity or damages.
