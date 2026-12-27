---
name: "The γ property for a countable topology"
kind: implication
hypotheses: [countably-many-open-sets]
conclusion: gamma-space
status: lean
lean: TopologyByExample.CountablyManyOpenSets.gamma
---
## Statement

Every space with [countably many open sets](../properties/countably-many-open-sets.md)
has [the γ property](../properties/gamma-space.md).

## Proof

Partition the space into classes of points having exactly the same
open neighbourhoods. Distinct classes have distinct closures of their
representative singletons. There are only countably many closed sets,
so there are at most countably many classes.

Enumerate the classes. If there are infinitely many, choose from
an open $\omega$-cover a member containing representatives of the first
$n$ classes, for each $n$. It contains those classes in full. Every
point belongs to all but finitely many of the chosen sets. Each chosen
set is proper, so none can occur infinitely often, giving a $\gamma$-subcover.
If there are only finitely many classes, a member containing one
representative of each would be the whole space, so there is no
$\omega$-cover by proper open sets. $\blacksquare$
