---
name: 'Analytic tests for the full transversal dichotomy on countable subsets'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.fullAt_of_analytic_supports
---
## Statement

Let $x$ be a point of a space $X$. For every injection
$f\colon\mathbb N\to X$ with $x\in f[\mathbb N]$, suppose at
least one of the following two families is
[analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md).
$$
\begin{aligned}
 \mathcal C_{x,f}&=\{I\subseteq\mathbb N\mid f[I]\text{ converges to }x\},\\
 \mathcal N_{x,f}&=\{I\subseteq\mathbb N\mid f[I]\text{ misses a neighbourhood of }x\}.
\end{aligned}
$$
Here sets of indices are coded by their characteristic functions.
A set converges to $x$ if every neighbourhood of $x$ misses only
finitely many of its points. The choice of family may depend on $f$.

Then the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$.

## Proof

Let $(S_i)_{i\in\mathbb N}$ be disjoint countably infinite sets converging to $x$
such that every thinning admits a full transversal converging to
$x$. It suffices to prove the first alternative of the dichotomy
for these rows.

The set
$$
 D=\{x\}\cup\bigcup_i S_i
$$
is countable and contains the infinite set $S_0$. Choose a
bijection from $\mathbb N$ onto $D$ and view it as an injection
$f$ into $X$. By hypothesis one of the two families for this $f$
is analytic. The [analytic criterion for these rows](transversal-analytic-rows.md)
gives a set converging to $x$ that contains all but finitely many
points of each row, proving the first alternative. $\blacksquare$

On a countable Fréchet–Urysohn space, analyticity of both families
for a surjective enumeration gives a
[countable $cs^*$-network at the point](transversal-generated-convergence.md).
