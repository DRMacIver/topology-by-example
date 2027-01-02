---
name: Homeomorphisms with local support
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, homeomorphism-fixed-point-property, strongly-locally-homogeneous, compact, connected, metrizable]
combinations:
  - [homeomorphism-fixed-point-property, strongly-locally-homogeneous, ~compact, connected, metrizable]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Is there a $T_0$ space that has the homeomorphism fixed-point property, is strongly locally
homogeneous, is noncompact, is connected, and is metrizable?

The [projective plane](../spaces/real-projective-plane/index.md) illustrates the compact case. Removing a point destroys the usual
compact fixed-point argument. Large linear spaces supply local motions but admit
fixed-point-free translations. One needs a global obstruction that survives loss of
compactness.

## Related questions with examples

Each of the following questions has a positive answer.

### Local motions and fixed points with discontinuous compact-open group operations

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, has the homeomorphism fixed-point property, is strongly locally
homogeneous, is countable dense homogeneous, is $T_1$, and is connected?

Yes. Take
[the co-countable ultrafilter topology on the reals](../spaces/reals-cocountable-ultrafilter/index.md).
It is
[strongly locally homogeneous](../spaces/reals-cocountable-ultrafilter/strongly-locally-homogeneous.md)
and has the
[homeomorphism fixed-point property](../spaces/reals-cocountable-ultrafilter/homeomorphism-fixed-point-property.md).
The
[group operations are not continuous](../spaces/reals-cocountable-ultrafilter/compact-open-homeo-group.md).
It is [not separable](../spaces/reals-cocountable-ultrafilter/separable.md), so the matching of
countable dense sets holds vacuously.

### A homogeneous space failing the first separation axiom with fixed points and continuous operations but no local motions

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is homogeneous, has the homeomorphism fixed-point property, is not
strongly locally homogeneous, and fails $T_1$?

Yes. An example is
[the space of intervals of the open long ray](../spaces/intervals-open-long-ray/index.md). It is
[homogeneous](../spaces/intervals-open-long-ray/homogeneous.md) but
[not $T_1$](../spaces/intervals-open-long-ray/t1.md). It has the
[homeomorphism fixed-point property](../spaces/intervals-open-long-ray/homeomorphism-fixed-point-property.md)
and [continuous group operations](../spaces/intervals-open-long-ray/compact-open-homeo-group.md),
and it is
[not strongly locally homogeneous](../spaces/intervals-open-long-ray/strongly-locally-homogeneous.md).

### Local motions and a derangement without double transitivity on a connected space

Is there a $T_0$ space that is not strongly $2$-homogeneous, has a fixed-point-free
homeomorphism, is strongly locally homogeneous, is $T_1$, and is connected?

Yes. An example is [the coherent ordered line](../spaces/coherent-ordered-line/index.md). It is
[connected](../spaces/coherent-ordered-line/connected.md) and
[strongly locally homogeneous](../spaces/coherent-ordered-line/strongly-locally-homogeneous.md)
and has
[a homeomorphism without fixed points](../spaces/coherent-ordered-line/homeomorphism-fixed-point-property.md).
It is [not bihomogeneous](../spaces/coherent-ordered-line/bihomogeneous.md), so it is not strongly
$2$-homogeneous.
