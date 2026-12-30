---
name: Vanishing Euler characteristic in finite-dimensional countably paracompact H-spaces with the D-space property
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, countably-paracompact, van-douwen-d-space]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.paracompact_kernel
lean_proof: "TopologyByExample.HSpaceEuler.paracompact_kernel h1 h4 h7"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is
[countably paracompact](../properties/countably-paracompact.md) and
a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

In a countably paracompact space every compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
Every countably compact closed subspace $F$ is compact here.
Choose for each of its points an ambient open set inducing a member of
a given open cover, and assign $X\setminus F$ elsewhere. The closed
discrete kernel meets $F$ in a closed discrete subspace of a countably
compact space, hence in a finite set. The assigned sets at these
finitely many points cover $F$.
In particular every singular simplex has image with compact closure.

For finitely many singular simplices, the union $K$ of the
closures of their images is therefore compact and closed.
Choose finitely many members of the assigned open cover covering
$K$ and add $X\setminus K$. If $d$ bounds the covering dimension,
shrink this finite cover to multiplicity at most $d+1$. Discard
the set corresponding to $X\setminus K$. The remaining sets still
cover $K$, giving the bound in the
[criterion for H-spaces](h-space-euler-bounded-refinements.md). $\blacksquare$
