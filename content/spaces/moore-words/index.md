---
name: Finite words in the layered Moore space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MooreWords.Words
  module: TopologyByExample.Spaces.RealAndMetric.Bundle09
forms:
  subject: the space of words in the layered Moore space
---
## Definition

Apply the [word construction](../../theorems/block-words.md) to the
[layered Moore space](../layered-moore/index.md) with $p=+\infty$,
$q=-\infty$ and tails $P_n=U_{2n+1}(p)$, $N_n=U_{2n+1}(q)$.
The letters are the vertices and edge points. In addition to their
finite words, include the isolated sequence converging to the empty word.

The tails are disjoint across ends and the
[closed tail neighbourhoods](../layered-moore/moore-space.md) show
that each contains the closure of the next. The vertices and edge points
have clopen neighbourhood bases avoiding the ends. Continuous real
functions [agree at the ends](../layered-moore/results/equal-ends.md).

## Description

This [Moore space](moore-space.md) has a
[$\sigma$-locally finite network](sigma-locally-finite-network.md)
but is [not cozero complemented](cozero-complemented.md).
