---
value: false
status: lean
lean: TopologyByExample.AttachedDispersionCantorChain.not_locallyConnectedSpace
---
## Proof

Because $r \circ \iota = \operatorname{id}_X$ with both $r$ and $\iota$ continuous, the retraction $r : A \to X$ is a quotient map. If $A$ were locally connected, then its quotient $X$ would be locally connected. However, the [dispersion Cantor chain](../dispersion-cantor-chain/index.md) is [T₁](../dispersion-cantor-chain/t1.md), [paracompact](../dispersion-cantor-chain/paracompact.md), [not compact](../dispersion-cantor-chain/compact.md), and has a [dispersion point](../dispersion-cantor-chain/has-dispersion-point.md), so it is not locally connected (by the theorem that a [T₁ locally connected biconnected space is hyperconnected](../../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md), together with the fact that every paracompact hyperconnected space is compact). Hence $A$ is not locally connected. $\blacksquare$
