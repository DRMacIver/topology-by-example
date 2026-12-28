---
value: false
status: lean
lean: TopologyByExample.OrdinalCorner.not_pseudo
---
Every neighbourhood of the corner contains a product of final rays
intersected with $X$, so the rectangle is not closed.

Suppose a well-ordered net $(a_i,b_i)$ in the rectangle converges to
the corner. For each $\alpha<\omega_1$ take an index $i_\alpha$ such
that $a_j>\alpha$ whenever $j\ge i_\alpha$. The indices $i_\alpha$
are cofinal. In fact, for each $j$ we must have $i_{a_j}>j$.

But $\{b_{i_\alpha}:\alpha<\omega_1\}$ has cardinality at most
$\aleph_1<\kappa$, so is bounded below $\kappa$ by regularity of
$\kappa$. This contradicts convergence in the second coordinate.
Hence the rectangle is radially closed. $\blacksquare$
