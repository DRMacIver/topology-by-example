---
value: false
status: lean
lean: TopologyByExample.SigmaConnectedMillerSet.not_hasDispersionPoint
lean_proof: TopologyByExample.SigmaConnectedMillerSet.not_hasDispersionPoint required_pos_ch
---
## Proof

We show that $M \setminus \{p\}$ is connected for every $p \in M$. Since the points $p_\alpha$,
$\alpha < \omega_1$, are pairwise distinct (each lies outside the composants of the earlier ones),
$M \setminus \{p\}$ then has at least two points, so it is not
[totally disconnected](../../properties/totally-disconnected.md), and $p$ is not a dispersion point.

Suppose that $M \setminus \{p\} = P_1 \cup P_2$ with $P_1$, $P_2$ nonempty, disjoint and closed in
$M \setminus \{p\}$. Then $P_1 \cup \{p\}$ and $P_2 \cup \{p\}$ are closed in $M$, cover $M$ and meet
only in $p$. The set $P_1 \cup \{p\}$ is connected. Indeed, $M$ is [biconnected](biconnected.md),
hence connected; if $P_1 \cup \{p\}$ were the union of two disjoint nonempty sets closed in it, the
one not containing $p$ would be closed in $M$, and also open in $M$, because its complement is the
union of the other one and $P_2 \cup \{p\}$, which is closed. So $P_1 \cup \{p\}$ is a connected
subset of $M$ with at least two points, and it is closed. Since
[every connected subset of $M$ with at least two points is dense in $M$](biconnected.md),
$P_1 \cup \{p\} = M$, which contradicts $P_2 \ne \emptyset$. $\blacksquare$
