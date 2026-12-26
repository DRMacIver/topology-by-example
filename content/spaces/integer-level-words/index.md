---
name: Finite words on the integer levels
construction:
  operator: short-words
  args: [integer-level-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ShortWord.IntervalWords.Space
  module: TopologyByExample.Spaces.ShortWordExamples
forms:
  subject: the space of finite words on the integer levels
---
## Definition

Take the [space of finite words](../../operators/short-words.md)
on the [integer levels over the interval](../integer-level-interval/index.md).

## Description

All [compact subsets are finite](anticompact.md). In the game on
compact covers the second player has a [winning strategy with finite
choices](strategically-k-menger.md). For some sequences of compact
covers even knowing the sequence in advance does not suffice for
[one choice per round](k-rothberger.md).
