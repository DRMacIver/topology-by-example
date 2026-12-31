---
name: Vanishing Euler characteristic in finite-dimensional countably paracompact H-spaces with submetacompactness
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, countably-paracompact, submetacompact]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.paracompact_submeta
lean_proof: "TopologyByExample.HSpaceEuler.paracompact_submeta h1 h4"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is
[countably paracompact](../properties/countably-paracompact.md) and
[submetacompact](../properties/submetacompact.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
The closure inherits submetacompactness as a closed subspace,
so it is [compact](countably-compact-submetacompact-implies-compact.md).
In particular every singular simplex has image with compact closure.

For finitely many singular simplices, the union $K$ of the
closures of their images is therefore compact and closed.
Choose finitely many members of the assigned open cover covering
$K$ and add $X\setminus K$. If $d$ bounds the covering dimension,
shrink this finite cover to multiplicity at most $d+1$. Discard
the set corresponding to $X\setminus K$. The remaining sets still
cover $K$, giving the bound in the
[criterion for H-spaces](h-space-euler-bounded-refinements.md). $\blacksquare$
