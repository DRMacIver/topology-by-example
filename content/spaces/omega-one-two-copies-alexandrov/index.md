---
name: Two parallel copies of upper $\omega_1$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOneTwoCopiesAlexSpace
  module: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
forms:
  subject: the two parallel copies of upper $\omega_1$
---
## Definition

The Alexandrov space on $\omega_1 \times \{0, 1\}$ ordered by
$(\alpha, b_1) \le (\beta, b_2) \iff (\alpha, b_1) = (\beta, b_2) \text{ or } \alpha < \beta$,
with upward-closed subsets as opens.

## Description

This space is [T₀](t0.md), [Alexandrov](alexandrov.md), a [Scott topology](scott.md),
[Noetherian](noetherian.md) and [Baire](baire.md), while being [not countable](countable.md),
[not finite](finite.md), [not a d-space](d-space.md) and [not $T_1$](t1.md).
