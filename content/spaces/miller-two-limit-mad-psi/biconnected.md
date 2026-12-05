---
value: true
status: lean
lean: TopologyByExample.MillerTwoLimitMadPsi.biconnectedSpace
lean_proof: TopologyByExample.MillerTwoLimitMadPsi.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), the punctured space $M^{\circ} = M \setminus \{p_0\}$ is connected. Every nonempty collar meets $M^{\circ}$, so $M^{\circ}$ is dense in $X$ and $X$ is connected.

The projection $\pi : X \to M$ acting as the identity on $M^{\circ}$ and collapsing $D$ to $p_0$ is continuous and injective over $\Delta_0$, and its only nontrivial fibre $D$ is totally disconnected. If $A$ and $B$ were disjoint connected subsets of $X$ each having at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each having at least two points whose intersection is contained in $\{p_0\}$, contradicting the biconnectedness of $M$. Therefore $X$ is biconnected. $\blacksquare$
