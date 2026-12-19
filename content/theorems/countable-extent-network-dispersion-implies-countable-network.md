---
name: Countable networks for spaces of countable extent with a countable dispersion set
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, has-countable-dispersion-set]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_dispersion
---
## Statement

Every space of [countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has a [countable network](../properties/countable-network.md).

## Proof

Let $D$ be a countable dispersion set. Its complement is totally
disconnected and therefore [T₁](totally-disconnected-implies-t1.md).
If $\overline{\{x\}}$ misses $D$, it coincides with the closure of
$\{x\}$ in $X\setminus D$, which is just $\{x\}$. Thus every singleton
closure contains a closed point or meets $D$, and the
[closed point criterion](countable-extent-network-closed-points.md)
applies. $\blacksquare$
