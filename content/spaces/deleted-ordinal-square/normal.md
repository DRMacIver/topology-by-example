---
value: false
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.not_normalSpace
---
## Proof

The diagonal $\{(\alpha, \alpha) : \alpha < \omega_1\}$ and the top edge
$[0, \omega_1) \times \{\omega_1\}$ are disjoint subsets of $\Omega$, and both are closed in
$\Omega$: the diagonal is the intersection of $\Omega$ with the diagonal of $W \times W$ (which is
closed since $W$ is Hausdorff), and the top edge is $\Omega \cap (W \times \{\omega_1\})$ (which
is closed since $\{\omega_1\}$ is closed in $W$).

If $\Omega$ were normal, Urysohn's lemma would give a continuous function $f : \Omega \to I$ equal
to $0$ on the diagonal and $1$ on the top edge. However, every continuous real-valued function on
$\Omega$ is [constant on $\{ (x, y) \in \Omega : x, y \ge \alpha \}$](results/tail-constancy.md)
for some $\alpha < \omega_1$. Because this set contains both $(\alpha, \alpha)$ and
$(\alpha, \omega_1)$, $f$ cannot take different values on the diagonal and the top edge, a
contradiction. $\blacksquare$
