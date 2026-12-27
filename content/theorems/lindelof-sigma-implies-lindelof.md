---
name: Lindelöf Σ-spaces are Lindelöf
kind: implication
hypotheses: [lindelof-sigma]
conclusion: lindelof
status: lean
lean: TopologyByExample.LindelofSigma.lindelof
---
## Statement

Every [Lindelöf Σ-space](../properties/lindelof-sigma.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover, consider each member of the countable family
$\mathcal N$ that is covered by finitely many members of the cover.
Choose such a finite subfamily for each of them. These countably many
choices cover the space. Indeed, for any $K$ of the compact cover
a finite union of the given open sets covers $K$, so some member of
$\mathcal N$ contains $K$ and lies inside that union. $\blacksquare$
