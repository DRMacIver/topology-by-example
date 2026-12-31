---
name: Convergent sequences at the limit ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OrdinalSequenceFringe.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.OrdinalSequenceFringe.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OrdinalSequenceFringe.nontrivial}
lean:
  type: TopologyByExample.OrdinalSequenceFringe.Space
  module: TopologyByExample.Spaces.OrdinalSequenceFringe
forms:
  subject: the ordinal space with sequences at the limit ordinals
---
## Definition

Let $F$ be the set of nonisolated points of the
[countable ordinals](../omega-one/index.md) $\omega_1$, that is,
the nonzero limit ordinals. Let $\alpha\mathbb N=\mathbb N\cup\{\infty\}$
be a convergent sequence with its limit. Use the subspace
$$
(\omega_1\times\{\infty\})\ \cup\ (F\times\alpha\mathbb N)
\quad\subseteq\quad \omega_1\times\alpha\mathbb N.
$$

## Description

At each nonzero limit ordinal a sequence converges vertically to
the base. Each isolated ordinal has only its base point. This
distinction obstructs [cozero complementation](cozero-complemented.md)
in a [countably compact](countably-compact.md),
[locally countable](locally-countable.md) space.
