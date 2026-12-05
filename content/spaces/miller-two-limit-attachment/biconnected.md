---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.biconnectedSpace
lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), the punctured set $M^{\circ} = M \setminus \{p_0\}$ is connected. Every nonempty collar meets $M^{\circ}$, so $M^{\circ}$ is dense in $X$ and $X$ is connected.

The canonical projection $\pi : X \to M$ sending $M^{\circ}$ identically to itself and collapsing $D$ to $p_0$ is continuous and injective over the seed $\Delta_0$ (since $p_0 \notin \Delta_0$), and its only nontrivial fibre is $D$, which is totally disconnected. If $A$ and $B$ were disjoint connected subsets of $X$ each having at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each having at least two points whose intersection lies in $\{p_0\}$, hence misses $\Delta_0$, contradicting the biconnectedness construction of $M$. Therefore $X$ is biconnected. $\blacksquare$
