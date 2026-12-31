---
name: '$k$-Rothberger spaces with countable compact subsets are $\omega$-Rothberger'
kind: implication
hypotheses: [compact-sets-countable, k-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_countable_compacts
---
## Statement

If every [compact subset is countable](../properties/compact-sets-countable.md)
in a [$k$-Rothberger](../properties/k-rothberger.md) space, then the
space is [$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Each compact subspace is countable and hence Rothberger. Given a
sequence of open covers of it, assign a different cover index to
each of its points and choose a member of that cover containing the
point. Make arbitrary choices at the remaining indices.

Thus the [whole space is Rothberger](rothberger-on-compact-subspaces.md).
Together with the $k$-Rothberger property this gives the
[$\omega$-Rothberger property](rothberger-k-rothberger-implies-omega-rothberger.md).
$\blacksquare$
