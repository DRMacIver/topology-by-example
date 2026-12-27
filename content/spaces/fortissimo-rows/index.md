---
name: 'Fortissimo space with row deletions'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FortissimoRows.Space
  module: TopologyByExample.Spaces.FortissimoRows
forms:
  subject: 'the Fortissimo space with row deletions'
---
## Definition

Adjoin a point $p$ to a discrete set $\mathbb N\times\mathbb R$. Write
$R_i=\{i\}\times\mathbb R$ for its rows. Take as basic neighbourhoods of $p$
the sets
$$
\{p\}\cup\bigcup_{i\ge n}\{i\}\times(\mathbb R\setminus E),
$$
for $n\in\mathbb N$ and countable $E\subseteq\mathbb R$. Two such sets
intersect in one of the same form by taking the larger bound and combining
the exceptional sets. Equivalently, a neighbourhood may omit finitely many
rows and countably many other points.

## Description

The space is [almost discrete](almost-discrete.md) and has
[$G_\delta$ points](gdelta-points.md) and a
[σ-locally finite $\pi$-base](sigma-locally-finite-pi-base.md).
All [countable sets are closed](countable-sets-closed.md), so
[countable $\pi$-character would force discreteness](../../theorems/countable-pi-character-countable-sets-closed-implies-discrete.md).
Thus the space also fails the
[local countable chain condition](../../theorems/locally-ccc-sigma-locally-finite-pi-base-imply-countable-pi-character.md).
