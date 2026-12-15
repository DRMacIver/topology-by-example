---
name: Hyperconnected spaces with a countable dispersion set are separable
kind: implication
hypotheses: [hyperconnected, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_preirreducible_hasCountableDispersionSet
lean_proof: "TopologyByExample.separable_of_preirreducible_hasCountableDispersionSet ‹_›"
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [separable](../properties/separable.md).

## Proof

Let $D$ be a countable dispersion set, that is, a countable set whose complement is totally disconnected. If $D$ is dense, $X$ is separable. Otherwise $U = X \setminus \overline{D}$ is a nonempty open set contained in $X \setminus D$. An open subset of a hyperconnected space is connected, and a connected subset of the totally disconnected set $X \setminus D$ is a single point, so $U = \{u\}$. A nonempty open set in a hyperconnected space is dense, so $\{u\}$ is dense and $X$ is separable. $\blacksquare$
