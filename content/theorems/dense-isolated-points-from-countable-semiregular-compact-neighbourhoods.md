---
name: 'Compact neighbourhoods in countable semiregular $T_1$ spaces'
kind: implication
hypotheses: [t1, semiregular, countable, weakly-locally-compact]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.dense_isolated_of_countable_semiregular_weaklyLocallyCompact
---
## Statement

A [countable](../properties/countable.md)
[$T_1$](../properties/t1.md) [semiregular](../properties/semiregular.md)
space with [compact neighbourhoods](../properties/weakly-locally-compact.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

If some nonempty open set has no isolated point, the
[nested open set argument](countable-t1-semiregular-weakly-locally-compact-dense-isolated.md)
inside a compact neighbourhood produces a descending sequence of
nonempty closed sets avoiding successive terms of an enumeration of
the whole space. Compactness forbids this. $\blacksquare$
