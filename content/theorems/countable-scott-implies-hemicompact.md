---
name: Countable Scott spaces are hemicompact
kind: implication
hypotheses: [countable, scott]
conclusion: hemicompact
status: lean
lean: TopologyByExample.hemicompact_of_countable_scott
---
## Statement

Every [countable](../properties/countable.md) space with the
[Scott topology](../properties/scott.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

The principal upper sets for the specialisation preorder form a
[$k$-network](countable-scott-implies-countable-k-network.md).
Each $\uparrow x$ is compact since any open set containing $x$
contains all of $\uparrow x$. The finite unions of principal upper
sets therefore form a countable family of compact sets. Applying
the network property with the entire space as the open set shows
that each compact set lies in one of these finite unions.
$\blacksquare$
