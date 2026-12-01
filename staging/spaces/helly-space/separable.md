---
value: true
status: lean
lean: instance
---
Fix a finite tuple of rational cut points $q_1,\ldots,q_n\in\mathbb Q$.
For heights $h_i\in I$ form the nondecreasing staircase whose value at
$t\in I$ is the maximum of zero and the heights $h_i$ with $q_i\le t$.
At each $t$ this is a continuous function of the heights. The
staircases with these cuts form a continuous image of $I^n$, hence a
separable subspace. There are countably many tuples of cuts.

Their union is dense. Given $f$ and finitely many sample points
$t_1<\cdots<t_n$, choose a rational $q_1\le t_1$ and rational
$q_i\in(t_{i-1},t_i]$ for $2\le i\le n$. Set $h_i=f(t_i)$.
Since the heights are nondecreasing, the resulting staircase agrees
with $f$ at every sample point. Thus every nonempty basic open set
meets this countable union of separable subspaces. $\blacksquare$
