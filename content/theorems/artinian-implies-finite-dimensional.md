---
name: Artinian spaces are finite-dimensional
kind: implication
hypotheses: [artinian]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ArtinianSpace.finiteDimensional
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Each open set has a bound on the number of members needed to cover it
from any finite open cover of it. Otherwise take a minimal open set $A$
without such a bound. It cannot be the union of two proper open subsets,
since their bounds would add to give a bound for $A$.

Intersecting any finite open cover of $A$ with $A$ expresses it as a
finite union of open subsets. By induction on the number of sets, one
of them must be $A$ itself, since $A$ is nonempty and admits no such
decomposition into two proper open subsets. Thus a single member suffices,
a contradiction.

Apply the bound to the whole space. In each finite open cover replace all
members outside the chosen subcover by the empty set. The multiplicity
is then at most the bound. $\blacksquare$
