---
name: Ordinal chain with countable suprema and an endpoint
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CountableSuprema.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CountableSuprema.nontrivial}
lean:
  type: TopologyByExample.CountableSuprema.Space
  module: TopologyByExample.Spaces.CountableSuprema
forms:
  subject: the ordinal chain with countable suprema and an endpoint
---
## Definition

Let $\kappa$ be the initial ordinal of the successor of the continuum.
On $X=[0,\kappa]$ take as closed sets the initial segments closed under
suprema of sequences, except for $[0,\kappa)$. Here an initial segment
is any lower set, including $\varnothing$ and $X$.

These sets are linearly ordered by inclusion, so finite unions are
closed. Intersections preserve closure under suprema of sequences.
An intersection equal to $[0,\kappa)$ would require one of its terms
to equal $[0,\kappa)$, since the only larger initial segment is $X$.

## Description

The well ordering makes this space [Noetherian](noetherian.md), and
countable suprema make it [completely Baire](completely-baire.md).
Although $\{\kappa\}$ is not open, its inverse image under every continuous
map from a compact Hausdorff space is [open](k2-space.md).
