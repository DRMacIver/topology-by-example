---
name: A σ-compact cover from an ordinary network and $k$-Menger selections
kind: implication
hypotheses: [sigma-locally-finite-network, k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaCompact_of_sigmaLocallyFiniteNetwork
---
## Statement

Every [$k$-Menger](../properties/k-menger.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

The space is [Menger](k-menger-implies-menger.md), hence Lindelöf.
It therefore has a [countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md)
$\mathcal N$. For each finite intersection of members of $\mathcal N$
that lies in a compact set, choose one such compact set.

To see that these countably many choices cover $X$, fix $x$. List
the network members containing $x$ as $N_0,N_1,\ldots$, repeating
if necessary. Every open neighbourhood of $x$ contains some $N_i$
and hence contains $A_n=\bigcap_{i\le n}N_i$ for all sufficiently
large $n$. By the [compact bound lemma](compact-bound-eventual-k-menger.md)
applied to $\{x\}$, some $A_n$ lies in a compact set. The compact
set chosen for this intersection contains $x$. $\blacksquare$
