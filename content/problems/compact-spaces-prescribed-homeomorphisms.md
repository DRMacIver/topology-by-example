---
name: Symmetries of compact Hausdorff spaces
origin: here
status: solved-here
settled_by: 'The Stone–Čech compactification of a network with exactly two homeomorphisms answers both questions.'
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, rigid, countable-homeomorphism-group, torsion-homeomorphism-group, countable-dense-homogeneous, t2, compact, connected, metrizable]
combinations:
  - [~rigid, torsion-homeomorphism-group, ~countable-dense-homogeneous, t2, compact, connected, ~metrizable]
  - [~rigid, countable-homeomorphism-group, ~countable-dense-homogeneous, t2, compact, connected, ~metrizable]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given. Every one of them
has a positive answer.

### Nontrivial periodic maps without dense set matching on a nonmetric continuum

Is there a $T_0$ space that has a nonidentity homeomorphism, has only homeomorphisms of
finite order, is not countable dense homogeneous, is Hausdorff, is compact, is connected,
and is nonmetrizable?

Yes. Take
[the Stone–Čech compactification of a network with two homeomorphisms](../spaces/stone-cech-cayley-cyclic-two-fixed/index.md).
It is [compact](../spaces/stone-cech-cayley-cyclic-two-fixed/compact.md),
[connected](../spaces/stone-cech-cayley-cyclic-two-fixed/connected.md) and
[nonmetrizable](../spaces/stone-cech-cayley-cyclic-two-fixed/metrizable.md). It is
[not countable dense homogeneous](../spaces/stone-cech-cayley-cyclic-two-fixed/countable-dense-homogeneous.md),
and its homeomorphism group is
[finite](../spaces/stone-cech-cayley-cyclic-two-fixed/finite-homeomorphism-group.md) but
[not trivial](../spaces/stone-cech-cayley-cyclic-two-fixed/rigid.md).

### A nonmetric continuum with a nontrivial countable group and different countable dense sets

Is there a $T_0$ space that has a nonidentity homeomorphism, has at most countably many
homeomorphisms, is not countable dense homogeneous, is Hausdorff, is compact, is connected,
and is nonmetrizable?

Yes. The same [compactification](../spaces/stone-cech-cayley-cyclic-two-fixed/index.md) is an
example, since its homeomorphism group is
[finite](../spaces/stone-cech-cayley-cyclic-two-fixed/finite-homeomorphism-group.md).
