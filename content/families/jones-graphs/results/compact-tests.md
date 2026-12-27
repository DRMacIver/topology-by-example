---
name: 'Stability of a bounded obstruction test'
order: 44
status: lean
lean: TopologyByExample.JonesAdditive.Schema.stable
---
## Statement

Fix a [schema](linear-laws.md) for a system $A$ and one further
law, and let $N$ be a natural number. A motion $H$ *passes the
test* if, on taking invariance under $H$ for the further law, the
schema has no obstruction with all coordinates and coefficients
of absolute value at most $N$.

If $H$ passes the test there is $\delta>0$ such that every motion
a [step](analytic-increments.md) of size $\delta$ from $H$ passes
the test.

## Proof

Suppose $H=(h,b)$ passes but motions $(h_j,b_j)$ a step of size
$1/(j+1)$ away fail. Take corresponding tuples $z^j$ and
coefficients $\lambda^j$ witnessing failure. They belong to a
common compact box, so pass to a subsequence converging to some
$(z,\lambda)$ in the box.

The step bounds give uniform convergence of $h_j,b_j$ to $h,b$.
The Lipschitz bound on $h_j-h$ also gives uniform convergence of
$h_j'$ to $h'$. Hence the coordinate conditions pass to the
limit. For each fixed tuple of heights the residuals converge,
including those from the old laws by continuity. The limiting
linear combination is therefore identically one. This contradicts
the test for $H$. $\blacksquare$
