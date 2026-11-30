---
name: "Compactness and its variants"
properties: [compact, sigma-compact, lindelof, countably-compact, sequentially-compact, weakly-locally-compact, t2]
base_spaces: [one-point-space, sierpinski-space, sorgenfrey-line, rationals, omega-one-power, discrete-naturals, stone-cech-naturals, omega-one]
top_space: one-point-space
order: 2
lean_name: S2
lean:
  module: TopologyByExample.Slices.S2.Complete
  correctness: TopologyByExample.Slices.S2.solve_correct_library
  completeness: TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent
  count: TopologyByExample.Slices.S2.ncard_setOf_realisable
---
This study considers seven properties together: [compact](../properties/compact.md),
[σ-compact](../properties/sigma-compact.md), [Lindelöf](../properties/lindelof.md),
[countably compact](../properties/countably-compact.md),
[sequentially compact](../properties/sequentially-compact.md),
[weakly locally compact](../properties/weakly-locally-compact.md) and
[Hausdorff](../properties/t2.md). It determines which of the $2^7 = 128$
combinations of these properties occur in a topological space.

## The implications

The following seven implications hold among the seven properties, and every
other implication among them follows from these. A compact space is
[σ-compact](../theorems/compact-implies-sigma-compact.md),
[countably compact](../theorems/compact-implies-countably-compact.md) and
[weakly locally compact](../theorems/compact-implies-weakly-locally-compact.md).
Further, [σ-compact spaces are Lindelöf](../theorems/sigma-compact-implies-lindelof.md),
and [sequentially compact spaces are countably compact](../theorems/sequentially-compact-implies-countably-compact.md).
The last two concern Lindelöf spaces:
[countably compact Lindelöf spaces are compact](../theorems/lindelof-countably-compact-implies-compact.md),
and [weakly locally compact Lindelöf spaces are σ-compact](../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md).
None of the seven involves the Hausdorff property.

Exactly 22 of the 128 combinations occur: precisely those that violate none of
the seven implications. Every other combination is ruled out by one of the
implications, and each of the 22 is realised by a space built from the examples
below. Nothing beyond ZFC is needed, for the implications or for the examples.

## The examples

Each of the seven properties holds of a disjoint sum exactly when it holds of
both summands (see the [sum](../operators/sum.md) construction). Hence if two
combinations occur, so does the combination in which a property holds exactly
when it holds in both, and every combination that occurs is obtained in this
way from the combinations of the following eight spaces:

- the [one-point space](../spaces/one-point-space/index.md), which has all
  seven properties;
- [Sierpiński space](../spaces/sierpinski-space/index.md): compact, σ-compact,
  Lindelöf, countably compact, sequentially compact and weakly locally compact,
  but not Hausdorff;
- the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md): Lindelöf and
  Hausdorff, but not compact, not σ-compact, not countably compact, not
  sequentially compact and not weakly locally compact;
- the [rational numbers](../spaces/rationals/index.md): σ-compact, Lindelöf and
  Hausdorff, but not compact, not countably compact, not sequentially compact
  and not weakly locally compact;
- the [countable power of the first uncountable ordinal](../spaces/omega-one-power/index.md):
  countably compact, sequentially compact and Hausdorff, but not compact, not
  σ-compact, not Lindelöf and not weakly locally compact;
- the [countably infinite discrete space](../spaces/discrete-naturals/index.md):
  σ-compact, Lindelöf, weakly locally compact and Hausdorff, but not compact,
  not countably compact and not sequentially compact;
- the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md):
  compact, σ-compact, Lindelöf, countably compact, weakly locally compact and
  Hausdorff, but not sequentially compact;
- the [first uncountable ordinal](../spaces/omega-one/index.md): countably
  compact, sequentially compact, weakly locally compact and Hausdorff, but not
  compact, not σ-compact and not Lindelöf.

Each space page proves the values stated for it. None of the eight can be
omitted: the one-point space is the only one with all seven properties, and
none of the other seven is obtained from the combinations of the remaining
spaces in this way.
