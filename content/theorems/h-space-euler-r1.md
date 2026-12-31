---
name: Vanishing Euler characteristic in finite-dimensional R₁ H-spaces
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, r1]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.closures
lean_proof: "TopologyByExample.HSpaceEuler.closures h1 h4 .r1"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is
[$R_1$](../properties/r1.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Let $K$ be the compact image of a singular simplex. Any point
distinguishable from every point of $K$ has a neighbourhood missing
$K$, by separating it from each point and taking a finite subcover.
Thus each point of $\overline K$ is indistinguishable from some point
of $K$. Every open cover of $\overline K$ has a finite subfamily
covering $K$, and that subfamily covers $\overline K$ too.

For finitely many singular simplices, the union $K$ of the
closures of their images is therefore compact and closed.
Choose finitely many members of the assigned open cover covering
$K$ and add $X\setminus K$. If $d$ bounds the covering dimension,
shrink this finite cover to multiplicity at most $d+1$. Discard
the set corresponding to $X\setminus K$. The remaining sets still
cover $K$, giving the bound in the
[criterion for H-spaces](h-space-euler-bounded-refinements.md). $\blacksquare$
