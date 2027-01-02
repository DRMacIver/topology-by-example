---
name: Fixed points for every homeomorphism
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, homogeneous, homeomorphism-fixed-point-property, connected, metrizable]
combinations:
  - [homogeneous, homeomorphism-fixed-point-property, ~connected, metrizable]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Is there a $T_0$ space that is homogeneous, has the homeomorphism fixed-point property, is
disconnected, and is metrizable?

Permuting open components rules out locally connected models. The [long rational ray](../spaces/long-rational-ray/index.md) offers a
fixed-point argument by bounded initial segments. Its uncountable cofinality is helpful
there, but it does not give a metrizable example.

## Related questions with examples

Each of the following questions has a positive answer.

### Disconnected homogeneous spaces with fixed points and continuous group operations

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is homogeneous, has the homeomorphism fixed-point property, and is
disconnected?

Yes. Place
[copies of a doubled Cantor group along the countable ordinals](../spaces/ladder-of-doubled-cantor-groups/index.md).
This space is
[strongly $2$-homogeneous](../spaces/ladder-of-doubled-cantor-groups/strongly-2-homogeneous.md)
and [disconnected](../spaces/ladder-of-doubled-cantor-groups/connected.md). Every homeomorphism
has
[a fixed point](../spaces/ladder-of-doubled-cantor-groups/homeomorphism-fixed-point-property.md),
and the
[group operations are continuous](../spaces/ladder-of-doubled-cantor-groups/compact-open-homeo-group.md).

### Fixed points without interchanges or dense set matching

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, is homogeneous, is not bihomogeneous, has the homeomorphism
fixed-point property, and is not countable dense homogeneous?

Yes. For certain transitive permutation groups of a countable set there is a
[contact topology](../families/escaping-contact-topologies/index.md) having exactly the given
permutations as homeomorphisms. A suitable group gives
[an example that does not interchange some two points](../spaces/escaping-contact-projective-words/index.md).
