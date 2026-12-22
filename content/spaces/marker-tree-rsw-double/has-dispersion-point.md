---
value: true
status: lean
lean: TopologyByExample.MarkerRSW.MarkerDoubleRSW.hasDispersionPoint
---
## Proof

We show that $p$ is a dispersion point. In the [proof for the rigid tree](../marker-tree-rsw-rigid/has-dispersion-point.md) it is shown that $W$ is totally disconnected and that every nonempty clopen subset of $W$ is unbounded.

*$X \setminus \{p\}$ is totally disconnected.* It is homeomorphic to $W \times \{0, 1\}$, and a product of totally disconnected spaces is totally disconnected, since both projections of a connected set are connected.

*$X$ is connected.* Let $C \subseteq X$ be clopen with $p \notin C$. If $F(x, i) \in C$, then $\{x' \in W : F(x', i) \in C\}$ is a nonempty clopen subset of $W$, hence unbounded. So $C$ has points arbitrarily close to $p$, although $X \setminus C$ is a neighbourhood of $p$. Therefore $C$ is empty. $\blacksquare$
