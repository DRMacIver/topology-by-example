---
name: Finite words on the Fortissimo space
construction:
  operator: short-words
  args: [fortissimo-uncountable]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ShortWord.FortissimoWords.Space
  module: TopologyByExample.Spaces.ShortWordExamples
forms:
  subject: the space of finite words on the Fortissimo space
---
## Definition

Use the [space of finite words](../../operators/short-words.md) on
the [Fortissimo space](../fortissimo-uncountable/index.md) with
$\mathbb R$ as its set of isolated points.

## Description

The second player has a
[winning strategy with one choice](strategically-k-rothberger.md)
in the game on compact covers. Yet each compact subset is
[finite](anticompact.md), so no countable family of compact sets can
cover this [uncountable](countable.md) space.
