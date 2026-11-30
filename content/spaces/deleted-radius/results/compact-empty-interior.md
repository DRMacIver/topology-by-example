---
name: Compact sets have empty interior
status: lean
lean: TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact
order: 3
---
## Statement

Every compact subset of the deleted radius topology has empty interior.

## Proof

Suppose a compact set $K$ contains some $B_r(p)$. Let $a = p_1 - r/2$ and $c = p_2$. The segment
$S = [a, p_1] \times \{c\}$ lies in $B_r(p)$ (it is in the disc and to the left of $p$), and is
closed, being closed in the Euclidean plane, so it is compact as a closed subset of $K$. It is covered by the open sets
$B_1((a, c)) \cup \{z : z_1 > a + 1/(k+1)\}$, $k \in \mathbb{N}$, which increase with $k$, so one of
them, for some $k$, covers $S$. But for $0 < \delta \le \min(r/2, 1/(k+1))$ the point
$(a + \delta, c)$ of $S$ lies on the deleted radius of $(a, c)$, so not in $B_1((a, c))$, and has
first coordinate at most $a + 1/(k+1)$; so it is not in that set. This contradiction shows that no
compact set contains a basic neighbourhood, so every compact set has empty interior.
$\blacksquare$
