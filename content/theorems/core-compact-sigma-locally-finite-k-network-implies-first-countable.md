---
name: A σ-locally finite k-network in a core-compact space
kind: implication
hypotheses:
- core-compact
- sigma-locally-finite-k-network
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_coreCompact_sigmaLocallyFiniteKNetwork
---
## Statement

Every [core-compact](../properties/core-compact.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [first countable](../properties/first-countable.md).

## Proof

Fix $x\in X$ and choose an open neighbourhood $U$ of $x$ way below
$X$. For each locally finite layer of the $k$-network, cover $X$ by
open sets each meeting just finitely many members of the layer. Finitely
many of these open sets cover $U$. Thus $U$ meets only finitely many
members of each layer.

The nonempty traces on $U$ give a countable $k$-network there. Indeed
each compact subset of $U$ is compact in $X$ and every relatively open
set in $U$ is open in $X$. The open subspace $U$ is core-compact, so
the [countable $k$-network theorem](core-compact-countable-k-network-implies-second-countable.md) makes it second countable. A countable base on
$U$ gives a countable neighbourhood base at $x$ in $X$.
$\blacksquare$
