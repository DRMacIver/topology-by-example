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

If the space is empty, the empty refinement suffices. Otherwise fix
an open cover. The [closed class argument](pseudonormal-small-closed-classes-compact-closures.md)
gives each point an open neighbourhood whose closure lies in a member
of the cover. Take a countable subcover of these neighbourhoods and
list them as $W_n$, repeating members if necessary. Choose members
$U_n$ of the original cover with $\overline{W_n}\subseteq U_n$.
The sets $U_n\setminus\bigcup_{i<n}\overline{W_i}$ form a locally
finite open refinement. Each point is covered at the first index
whose closed neighbourhood $\overline{W_n}$ contains it, and $W_n$
misses all later sets. $\blacksquare$
