---
name: 'A σ-locally finite $\pi$-base from $\pi$-character and compact generation'
kind: implication
hypotheses: [k2-space, countable-pi-character, sigma-locally-finite-k-network]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase_of_generated
---
## Statement

A [compactly generated](../properties/k2-space.md) space with
[countable $\pi$-character](../properties/countable-pi-character.md)
and a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Use the [$\pi$-base criterion](compact-covers-k-network-pi-base.md).
Let $U$ be nonempty and open, and suppose the sets $D_n$ eventually
contain each compact subset of $U$. Fix $x\in U$ and enumerate a
local $\pi$-base at $x$ as $(V_n)$, allowing repetitions.

Open subspaces are [compactly coherent](k2-open-subspace-compact-test.md).
Take $m$ from the [finite selection lemma](compact-covers-finite-selections.md).
If every $D_n$ has empty interior, choose $y_n\in V_n\setminus D_{n+m}$.
Every neighbourhood of $x$ contains some $V_n$, so $x$ is in the
closure of $\{y_n:n\in\mathbb N\}$. This contradicts the lemma for
the finite sets $\{y_n\}$. $\blacksquare$
