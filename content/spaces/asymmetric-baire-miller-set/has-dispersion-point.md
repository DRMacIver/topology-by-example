---
value: false
status: lean
lean: TopologyByExample.AsymmetricBaireMillerSet.not_hasDispersionPoint
lean_proof: TopologyByExample.AsymmetricBaireMillerSet.not_hasDispersionPoint required_pos_ch
---
## Proof

We show that $M \setminus \{p\}$ is connected for every $p \in M$. Since the points $p_\alpha$,
$\alpha < \omega_1$, are pairwise distinct (each lies outside the composants of the earlier ones),
$M \setminus \{p\}$ then has at least two points, so it is not
[totally disconnected](../../properties/totally-disconnected.md), and $p$ is not a dispersion point.

Suppose that $M \setminus \{p\} = H_1 \cup H_2$ with $H_1$, $H_2$ nonempty, disjoint and closed in
$M \setminus \{p\}$. Then $H_1 \cup \{p\}$ and $H_2 \cup \{p\}$ are closed in $M$, cover $M$ and meet
only in $p$. The set $H_1 \cup \{p\}$ is connected. Indeed, $M$ is [biconnected](biconnected.md),
hence connected; if $H_1 \cup \{p\}$ were the union of two disjoint nonempty sets closed in it, the
one not containing $p$ would be closed in $M$, and also open in $M$, because its complement is the
union of the other one and $H_2 \cup \{p\}$, which is closed. So $H_1 \cup \{p\}$ is a connected
subset of $M$ with at least two points, and it is closed. Since
[every connected subset of $M$ with at least two points is dense in $M$](biconnected.md),
$H_1 \cup \{p\} = M$, which contradicts $H_2 \ne \emptyset$. $\blacksquare$
