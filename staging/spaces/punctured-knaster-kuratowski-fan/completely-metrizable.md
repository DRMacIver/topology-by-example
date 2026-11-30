---
value: false
status: lean
lean: TopologyByExample.PuncturedKnasterKuratowskiFan.not_isCompletelyMetrizableSpace
---
Suppose that $K^*$ is completely metrizable. The set $E$ is nonempty, since
[every point of $C$ is a limit of points of $E$](../knaster-kuratowski-fan/results/endpoints.md);
fix $e \in E$. The set $L = K^* \cap L(e) = \{\ell(e, y) : 0 \le y < \tfrac12,\ y \in \mathbb{Q}\}$
is closed in $K^*$, since the segment $L(e)$ is compact and so closed in the plane. (A point
$\ell(c, y)$ with $y < \tfrac12$ lies on $L(e)$ only if $c = e$, since distinct segments through $p$
meet only at $p$.) A closed subset of a complete metric space is
complete, so $L$ is completely metrizable, and hence a
[Baire space](../../theorems/completely-metrizable-implies-baire.md). The set $L$ is countable and
nonempty, and none of its points is isolated: $\ell(e, y)$ is the limit of the points
$\ell(e, y_n)$ of $L$ for rationals $y_n \downarrow y$ in $(y, \tfrac12)$. So $L$ is the union of
the countably many closed sets $\{x\}$, $x \in L$, each with empty interior, and a nonempty Baire
space is not such a union. This contradiction shows that $K^*$ is not completely metrizable.
$\blacksquare$
