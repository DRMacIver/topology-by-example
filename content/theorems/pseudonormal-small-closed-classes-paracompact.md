---
name: 'Paracompactness from pseudonormality and countable closed classes'
kind: general
concerns:
  properties: [pseudonormal, lindelof, paracompact]
status: lean
lean: TopologyByExample.MinimalCompact.para
---
## Statement

Suppose each singleton closure in a [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) space contains a nonempty countable
closed set of topologically indistinguishable points. Then the space
is [paracompact](../properties/paracompact.md).

## Proof

Given an open cover, the [closed class argument](pseudonormal-small-closed-classes-compact-closures.md)
gives each point an open neighbourhood whose closure lies in a member
of the cover. Choose countably many such neighbourhoods $W_n$ covering
the space, and cover members $U_n$ with $\overline{W_n}\subseteq U_n$.
The sets $U_n\setminus\bigcup_{i<n}\overline{W_i}$ form a locally
finite open refinement. Each point is covered at the first index
whose closed neighbourhood $\overline{W_n}$ contains it, and $W_n$
misses all later sets. $\blacksquare$
