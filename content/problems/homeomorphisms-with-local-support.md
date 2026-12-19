---
name: Homeomorphisms with local support
origin: here
status: open
literature_search: "We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, compact-open-homeo-group, homogeneous, strongly-2-homogeneous, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, t1, compact, connected, metrizable]
combinations:
  - [~compact-open-homeo-group, strongly-locally-homogeneous, compact]
  - [~compact-open-homeo-group, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, t1, connected]
  - [compact-open-homeo-group, strongly-locally-homogeneous, ~countable-dense-homogeneous, ~t1]
  - [compact-open-homeo-group, homogeneous, homeomorphism-fixed-point-property, ~strongly-locally-homogeneous, ~t1]
  - [homeomorphism-fixed-point-property, strongly-locally-homogeneous, ~compact, connected, metrizable]
  - [~strongly-2-homogeneous, ~homeomorphism-fixed-point-property, strongly-locally-homogeneous, t1, connected]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### Supported local motions on compact spaces with discontinuous group operations

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, is strongly locally homogeneous, and is compact?

A promising topology on the Cantor set takes the ordinary closed nowhere dense sets and the
entire space as closed sets. It retains ordinary supported motions. The delicate issue is to
control the new compact sets in compact-open tests and to establish local homogeneity for
the coarser neighbourhoods.

### Local motions and fixed points with discontinuous compact-open group operations

Is there a $T_0$ space that has a homeomorphism group that fails to be topological in the
compact-open topology, has the homeomorphism fixed-point property, is strongly locally
homogeneous, is countable dense homogeneous, is $T_1$, and is connected?

The long line has local motions, fixed points and no countable dense subset. Local
compactness and local connectedness give continuity of the group operations. A modification
which loses local compactness must still allow motions in arbitrarily small neighbourhoods.

### Local motions on a nonseparated space with continuous group operations but no dense set matching

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is strongly locally homogeneous, is not countable dense homogeneous,
and fails $T_1$?

The branching rational ray with real choices has continuous operations because tests on two
branches can force a point to stay fixed. The real choices prevent a countable dense subset.
Restricting the choices and the histories to a countable family suggests a way to retain
branching while making dense set matching fail.

### A homogeneous space failing the first separation axiom with fixed points and continuous operations but no local motions

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is homogeneous, has the homeomorphism fixed-point property, is not
strongly locally homogeneous, and fails $T_1$?

On a branching reverse long ray, order forces fixed points and branching controls the
compact-open topology. The same branches also support local motions. Restricting the
permissible symmetries would need to keep transitivity while eliminating some of these local
motions.

### Supported motions and fixed points in connected noncompact metric spaces

Is there a $T_0$ space that has the homeomorphism fixed-point property, is strongly locally
homogeneous, is noncompact, is connected, and is metrizable?

The projective plane illustrates the compact case. Removing a point destroys the usual
compact fixed-point argument. Large linear spaces supply local motions but admit
fixed-point-free translations. One needs a global obstruction that survives loss of
compactness.

### Local motions and a derangement without double transitivity on a connected space

Is there a $T_0$ space that is not strongly $2$-homogeneous, has a fixed-point-free
homeomorphism, is strongly locally homogeneous, is $T_1$, and is connected?

If the complement of each point is connected, motions supported away from that point give
open stabiliser orbits there, hence transitivity on its complement. The remaining
possibility is that every point is a cut point. A line has this feature but allows order
reversal and every ordered pair can still be moved to every other.
