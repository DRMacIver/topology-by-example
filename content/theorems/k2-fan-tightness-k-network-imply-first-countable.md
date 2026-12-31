---
name: 'First countability from fan tightness and compact generation'
kind: implication
hypotheses: [k2-space, countable-fan-tightness, sigma-locally-finite-k-network]
conclusion: first-countable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.firstCountable_of_generated
---
## Statement

Every [compactly generated](../properties/k2-space.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
is [first countable](../properties/first-countable.md).

## Proof

Use the [criterion for first countability](compact-covers-k-network-first-countable.md).
Let $U$ be open and let $(D_n)$ be a sequence of sets eventually
containing each compact subset of $U$. Fix $x\in U$. Open subspaces
are [compactly coherent](k2-open-subspace-compact-test.md), so
the [finite selection lemma](compact-covers-finite-selections.md)
gives an index $m$.

If no $D_n$ is a neighbourhood of $x$, then $x$ belongs to the
closure of each $X\setminus D_{n+m}$. Countable fan tightness gives
finite sets $A_n\subseteq X\setminus D_{n+m}$ with $x$ in the
closure of their union, contradicting the lemma. $\blacksquare$
