---
name: Sequence porcupine over the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Porcupine.Sequences
  module: TopologyByExample.Spaces.PorcupineExamples
forms:
  subject: the sequence porcupine over the real line
---
## Definition

Take the [real line](../real-line/index.md) as the spine $X$ and the space
of [eventually-zero sequences](../finite-support-sequences/index.md) as the arm $Y$.
At each $x\in X$ attach a copy of $Y$ by identifying its zero with $x$.

Away from the spine use the topology of the punctured arm. A basic
neighbourhood of $(x,0)$ in $X\times Y$ is
$$
(\{x\}\times V)\cup((U\setminus\{x\})\times Y),
$$
where $U$ and $V$ are open neighbourhoods of $x$ and $0$ respectively.
