---
name: Wilansky ultrafilter space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨Sum.inl 0⟩"}
lean:
  type: TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
forms:
  subject: the Wilansky ultrafilter space
---
## Definition

The set $\mathbb{N} \cup \{\omega_0\} \cup (\mathcal{U}_\infty \times \mathbb{N})$, where $\mathcal{U}_\infty$ is the set of free ultrafilters on $\mathbb{N}$, topologized so that every $n \in \mathbb{N}$ is isolated, basic neighbourhoods of $\omega_0$ consist of $\omega_0$ together with a cofinite subset of $\mathbb{N}$, and basic neighbourhoods of $(u, k)$ consist of $(u, k)$ together with a member of the ultrafilter $u$.

## Description

No sequence can converge along a free ultrafilter on $\mathbb{N}$, so the space has unique sequential limits (with $\mathbb{N}$ converging only to $\omega_0$). However, every closed compact subset meets $\mathbb{N}$ only finitely, so in its [one-point compactification](../opc-wilansky-ultrafilter-space/index.md) the sequence of natural numbers also converges to $\infty$.
