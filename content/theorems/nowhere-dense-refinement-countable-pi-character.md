---
name: 'The α-topology reflects countable $\pi$-character'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~result.countable-pi-character, arg1.countable-pi-character]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.countablePiCharacter
lean_proof: fun _ ↦ TopologyByExample.NowhereDenseRefinement.countablePiCharacter
---
## Statement

If the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ has [countable $\pi$-character](../properties/countable-pi-character.md),
then $X$ has countable $\pi$-character.

## Proof

For each $x$, take the original interiors of the members of a
countable local $\pi$-base at $x$ in $X^\alpha$. Each of these interiors
is nonempty. Every original neighbourhood of $x$ is a refined neighbourhood,
so it contains a member of the local $\pi$-base and therefore one of
these interiors. $\blacksquare$
