---
name: Countable-cofinality ordinals up to $\omega_1 \cdot \omega$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the space of countable-cofinality ordinals up to $\omega_1 \cdot \omega$
---
## Definition

The subspace of the ordinal space $[0, \omega_1 \cdot \omega]$ obtained by deleting the points $\omega_1 \cdot (n + 1)$ for all $n \in \mathbb{N}$; equivalently, the ordinals $\alpha \le \omega_1 \cdot \omega$ of countable cofinality (together with $0$ and successor ordinals), with the subspace order topology.

## Description

As a subspace of an ordinal space, this space is Hausdorff and completely normal. Every sequence in it has a convergent subsequence (a strictly increasing sequence converges to its supremum, which has countable cofinality), so it is sequentially compact and countably compact, yet the top point $\omega_1 \cdot \omega$ has no compact neighbourhood.
