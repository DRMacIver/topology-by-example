---
name: Hemicompactness from $k$-Menger selections and a $\sigma$-locally finite $k$-network
kind: implication
hypotheses: [sigma-locally-finite-k-network, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_sigmaLocallyFiniteKNetwork
---
## Statement

A [$k$-Menger](../properties/k-menger.md) space with a
[$\sigma$-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

The space is [Menger](k-menger-implies-menger.md), hence Lindelöf.
Thus it has a [countable $k$-network](sigma-locally-finite-k-network-lindelof-implies-countable-k-network.md).
Close the network under finite unions and finite intersections,
obtaining a countable family $\mathcal B$.

For each compact $K$ list the members of $\mathcal B$ containing $K$,
allowing repetitions, and let $A_n$ be the intersection of the first
$n+1$ of them. Every open superset of $K$ contains some listed member
by the $k$-network property, so it contains all sufficiently late $A_n$.
By the [compact bound lemma](compact-bound-eventual-k-menger.md) some
$A_n$ lies in a compact set.

Now choose a compact superset of each member of $\mathcal B$ that
has one. These countably many compact sets are cofinal, since the
$A_n$ found for each $K$ belongs to $\mathcal B$ and contains $K$. $\blacksquare$
