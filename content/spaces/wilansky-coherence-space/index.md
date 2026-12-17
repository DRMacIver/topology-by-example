---
name: Wilansky coherence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: the Wilansky coherence space
---
## Definition

The set $\mathbb{N} \cup \{\omega_0\} \cup (\mathcal{U}_\infty \times \mathbb{N})$, where
$\mathcal{U}_\infty$ is the set of free ultrafilters on $\mathbb{N}$, topologized so that every
$n \in \mathbb{N}$ is isolated, basic neighbourhoods of $\omega_0$ consist of $\omega_0$ together
with a cofinite subset of $\mathbb{N}$, and basic neighbourhoods of $(u, k)$ consist of $(u, k)$
together with a member of $u$.

## Description

This space is [coherent](coherent.md): every compact subset contains only finitely many
non-isolated points and is finite unless it contains $\omega_0$. Yet every closed compact subset
meets $\mathbb{N}$ finitely, so its
[one-point compactification](../opc-wilansky-coherence-space/index.md) is not coherent.
