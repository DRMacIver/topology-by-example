---
name: 'A continuous map from a Lindelöf space to a space with a σ-locally finite $k$-network has only countably many preimages of compact open sets'
kind: general
concerns: {properties: [sigma-locally-finite-k-network, lindelof]}
status: lean
lean: TopologyByExample.CompactOpenTraces.countable
---
## Statement

Let $f:X\to Y$ be continuous, with $X$ [Lindelöf](../properties/lindelof.md) and $Y$ admitting a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md). As $U$ ranges over the compact open subsets of $Y$, there are only countably many different inverse images $f^{-1}(U)$.

## Proof

Pull back each layer of the network along $f$. It remains locally finite. To see that it has only countably many distinct members, cover $X$ by open sets each meeting just finitely many members and take a countable subcover.

Every compact open $U$ is a finite union of network elements, by applying the $k$-network condition to $U$ inside itself. Its inverse image is therefore a finite union from a fixed countable family. $\blacksquare$
