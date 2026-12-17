---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.not_linearlyOrderable
---
Suppose a linear order induces the weak topology. Because the space is
[injectively path connected](injectively-path-connected.md) (and hence connected), this order has no
adjacent pair: such a pair $a < b$ would give a separation by the open
rays $\{x : x < b\}$ and $\{x : x > a\}$. Because $H$ is
[separable](separable.md), choose a countable dense subset. Every nonempty
open interval meets this dense set, so the open intervals and open rays
with endpoints in the dense set, together with $H$ itself, form a countable
base. The space would then be first countable and hence sequential,
contradicting that it is [not sequential](sequential.md). $\blacksquare$
