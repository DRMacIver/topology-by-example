---
name: Small diagonals in Lindelöf linearly ordered spaces
kind: implication
hypotheses: [lindelof, linearly-orderable, small-diagonal]
conclusion: second-countable
status: lean
lean: TopologyByExample.SmallDiagonal.secondCountable_of_orderable
---
## Statement

Every [Lindelöf](../properties/lindelof.md),
[linearly orderable](../properties/linearly-orderable.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[second countable](../properties/second-countable.md).

## Proof

Fix a compatible order on $X$. Every uncountable family of points has
a point $x$ each of whose neighbourhoods contains uncountably many
terms. Otherwise a countable subcover by neighbourhoods containing
only countably many terms would account for the whole family.

In particular, $X$ admits no strictly increasing family indexed by an
uncountable subset of $\omega_1$. Indeed, for such a family every convex
neighbourhood of $x$ containing uncountably many terms contains a tail,
since its indices are unbounded. The family would then
[converge along the cocountable filter](small-diagonal-cocountable-limits.md),
forcing its range to be countable.

We claim that some countable set $D$ meets every interval $[a,b)$ with
$a<b$. Otherwise, for each $\alpha<\omega_1$ in turn, choose
$a_\alpha<b_\alpha$ with $[a_\alpha,b_\alpha)$ avoiding all the earlier
$a_\beta$. The pairs are distinct. By the small diagonal property choose
an uncountable subfamily whose closure misses the diagonal.

Choose $x$ as above for the left endpoints in this subfamily. A convex
neighbourhood $V$ of $x$ can be taken so small that $V\times V$ contains
none of the selected pairs. Retain the uncountably many pairs with
$a_\alpha\in V$. Each $b_\alpha$ lies above every point of $V$, by
convexity. For two retained indices $\beta<\alpha$ we have
$a_\beta<b_\alpha$ and $a_\beta\notin[a_\alpha,b_\alpha)$, so
$a_\beta<a_\alpha$. This contradicts the preceding paragraph.

By reversing the order we also obtain a countable $E$ meeting every
nonempty $(a,b]$. Now $(a,\infty)$ is the union of the rays
$(d,\infty)$ for $d\in D$ with $d\geq a$. Likewise the left rays are
unions of left rays with endpoints in $E$. This gives a countable
subbase. $\blacksquare$
