---
name: Covering dimension of a closed subspace
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.PolishSpaces.coveringDimLe_of_isClosedEmbedding
---
## Statement

If $X$ has [covering dimension](../properties/finite-dimensional.md)
at most $n$, then so does every closed subspace $Y$ of $X$.

## Proof

Given a finite open cover of $Y$, write each member as the trace
of an open subset of $X$. Add $X\setminus Y$ to each of these open
sets. If there is at least one member, this gives a cover of $X$.
Take an open shrinking of multiplicity at most $n+1$ and restrict
it to $Y$. For the empty family, $Y$ is empty and the family itself
is a shrinking. $\blacksquare$
