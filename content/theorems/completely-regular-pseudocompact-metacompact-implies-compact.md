---
name: Completely regular pseudocompact metacompact spaces are compact
kind: implication
hypotheses: [completely-regular, pseudocompact, metacompact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_pseudocompact_metacompact
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md)
[metacompact](../properties/metacompact.md) space is
[compact](../properties/compact.md).

## Proof

First consider any point-finite open cover. Every nonempty open set
contains a nonempty open subset meeting only finitely many cover members.
Indeed, let $F_n$ consist of the points belonging to exactly $n$ members.
The space is [Baire](completely-regular-pseudocompact-implies-baire.md),
so some $F_n$ is dense in a nonempty open part of the given open set.
Pick a point of $F_n$ there and intersect that open part with the $n$
members containing the point. No further member can meet the resulting
open set, since the intersection would contain a point of $F_n$ of
multiplicity at least $n+1$.

If no finite subfamily has dense union, choose successively nonempty
open sets $W_k$ as above, each outside the closure of the union of all
cover members meeting earlier choices. At each stage only finitely many
members have been used. Each cover member meets at most one $W_k$, so
the sequence is locally finite. This contradicts
[complete regularity and pseudocompactness](pseudocompact-locally-finite-open.md).

Now take an arbitrary open cover. By regularity cover the space by
open sets whose closures each lie in some original member. Take a
point-finite open refinement. Finitely many members of this refinement
have dense union, so their closures cover the space. The corresponding
original members give a finite subcover. $\blacksquare$
