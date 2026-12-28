---
name: Countably pracompact submetacompact spaces are weakly Lindelöf
kind: implication
hypotheses: [countably-pracompact, submetacompact]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.CountablyPracompactSpace.weaklyLindelof
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
[submetacompact](../properties/submetacompact.md) space is
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Let $D$ be dense with every sequence in $D$ having a cluster point
in the space. Given an open cover, take open refinements
$\mathcal V_n$ witnessing submetacompactness. Let $D_n$ consist of
points of $D$ belonging to only finitely many members of
$\mathcal V_n$. Then $D=\bigcup_n D_n$.

Finitely many members of $\mathcal V_n$ cover $D_n$. Otherwise one
could recursively choose points of $D_n$ outside every member
containing a previous choice. A member containing a cluster point
would contain infinitely many terms, contrary to the construction.
Replacing the selected sets at each stage by original cover members
containing them gives a countable family covering $D$. $\blacksquare$
