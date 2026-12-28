---
name: Convergent selections using countable closed pseudocharacter
kind: implication
hypotheses: [weakly-compact-bounded, countable-closed-pseudocharacter]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_closed_pseudocharacter
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
space of [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Every compact subspace [inherits countable closed pseudocharacter](continuous-injections-countable-closed-pseudocharacter.md)
and is therefore [first countable](countably-compact-countable-closed-pseudocharacter-imply-first-countable.md).
Hence it is sequentially compact, since a decreasing countable local base
at a cluster point gives a convergent subsequence.
Apply the [selection criterion](weakly-compact-bounded-sequentially-compact-witnesses.md).
$\blacksquare$
