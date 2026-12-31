---
name: 'The character of the root, the character of the space and its weight are all $\mathfrak c$'
status: lean
lean: TopologyByExample.BranchHedgehog.root_character
---
## Statement

The local character of the root, the character of the space
and its weight all equal $\mathfrak c$.

## Proof

Apply the [compact set calculation](compact-character.md)
to the singleton consisting of the root. Its outer bases
are exactly its open neighbourhood bases. Hence the character
of the space is at least $\mathfrak c$, and so is its weight.
There are at most $\mathfrak c$ open sets by the
[countable network](../cosmic.md), giving the upper bound.
$\blacksquare$
