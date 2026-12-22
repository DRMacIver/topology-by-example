---
name: Bernstein extension of a Menger filter by the Cantor cube with limits of sequences in faces
construction:
  operator: bernstein-extension
  args: [menger-filter-set-with-isolated-points, cantor-cube-face-sequences]
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.MengerFilterFaceSequences
  module: TopologyByExample.Spaces.MengerFilterBernsteinExtensions
forms:
  subject: the Bernstein extension of a Menger filter by the Cantor cube with limits of sequences in faces
---
## Definition

Let $X$ be the [Menger filter in Cantor space with isolated points added](../menger-filter-set-with-isolated-points/index.md), and let
$N$ be the [Cantor cube with limits of sequences in faces](../cantor-cube-face-sequences/index.md). The space is the
[Bernstein extension](../../operators/bernstein-extension.md) $\mathcal B(X,N)$. It adjoins to $X$ a sequence of private copies of $N$
for each point of $X$, and copies of $N$ for all countable ordinals that are shared by all points of $X$.

## Description

The space is [ω-Menger](../../theorems/bernstein-extension-omega-selection.md) and
[semiregular](../../theorems/bernstein-extension-semiregular.md), but it is
[not σ-compact and not $k$-Menger](../../theorems/bernstein-extension-covering-failures.md). Some $k$-cover has
[no countable $k$-subcover](k-lindelof.md).
