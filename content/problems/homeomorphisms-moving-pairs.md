---
name: Moving pairs by homeomorphisms
origin: here
status: open
literature_search: "The monograph identifies a published example for homogeneity without bihomogeneity. We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, countable-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, strongly-2-homogeneous, uniquely-homogeneous, open-orbits, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, admits-topological-group-structure, t2, compact, connected, metrizable]
combinations:
  - [~countable-homeomorphism-group, strongly-2-homogeneous, ~strongly-locally-homogeneous, ~countable-dense-homogeneous]
  - [torsion-homeomorphism-group, strongly-2-homogeneous, ~strongly-locally-homogeneous, t2]
  - [strongly-2-homogeneous, ~homeomorphism-fixed-point-property, ~strongly-locally-homogeneous, countable-dense-homogeneous, connected]
  - [homogeneous, ~bihomogeneous, t2, compact]
  - [compact-open-homeo-group, ~strongly-2-homogeneous, ~uniquely-homogeneous, open-orbits, ~compact, connected, metrizable]
  - [strongly-2-homogeneous, ~countable-dense-homogeneous, ~admits-topological-group-structure, ~connected]
  - [~torsion-homeomorphism-group, compact-open-homeo-group, strongly-2-homogeneous, ~t2, ~compact]
  - [countable-homeomorphism-group, ~torsion-homeomorphism-group, strongly-2-homogeneous, ~compact]
  - [strongly-2-homogeneous, ~admits-topological-group-structure, ~connected, metrizable]
  - [countable-homeomorphism-group, ~bihomogeneous, ~uniquely-homogeneous, open-orbits, compact, connected]
  - [strongly-2-homogeneous, homeomorphism-fixed-point-property, ~strongly-locally-homogeneous, ~connected]
  - [~torsion-homeomorphism-group, compact-open-homeo-group, ~strongly-2-homogeneous, admits-topological-group-structure, ~compact, connected]
  - [strongly-2-homogeneous, ~countable-dense-homogeneous, compact, ~connected]
notes: [notes/homeomorphism-groups-study/obstructions.md]
references:
  - source: kuperberg-1990-knaster
    locator: pp. 129–143
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### Uncountably many maps and double transitivity without either local motions or dense set matching

Is there a $T_0$ space that has uncountably many homeomorphisms, is strongly
$2$-homogeneous, is not strongly locally homogeneous, and is not countable dense
homogeneous?

The real affine plane with lines declared closed suggests a doubly transitive group. If the
topology determines those lines, a homeomorphism fixing a frame must be trivial. Failure of
dense set matching would require countable dense sets whose incidence patterns cannot be
matched.

### Periodic doubly transitive Hausdorff spaces without local motions

Is there a $T_0$ space that has only homeomorphisms of finite order, is strongly
$2$-homogeneous, is not strongly locally homogeneous, and is Hausdorff?

A sharply transitive Boolean action cannot move a second point after fixing the first.
Enlarging it by all linear automorphisms introduces elements of infinite order. One needs
periodic point stabilisers that are still transitive on the complement.

### Connected double transitivity with a derangement and dense set matching but no local motions

Is there a $T_0$ space that is strongly $2$-homogeneous, has a fixed-point-free
homeomorphism, is not strongly locally homogeneous, is countable dense homogeneous, and is
connected?

Allowing countable exceptional sets as well as finitely many lines in the proper closed sets
of an affine plane may rule out countable dense sets. One must verify that the lines are
still intrinsically recognisable. This would obstruct supported motions while leaving
translations available.

### A homogeneous compact Hausdorff space without all interchanges

Is there a $T_0$ space that is homogeneous, is not bihomogeneous, is Hausdorff, and is
compact?

Kuperberg’s homogeneous continuum supplies a mathematical answer. The task is to verify the
construction, in particular the obstruction to interchanging a specified pair. Merely
showing that the stabiliser of one point has several orbits would not suffice.

### Transitivity with stabilisers but without double transitivity in a noncompact metric space

Is there a $T_0$ space that has a homeomorphism group that is topological in the
compact-open topology, is not strongly $2$-homogeneous, is not uniquely homogeneous, has all
homeomorphism orbits open, is noncompact, is connected, and is metrizable?

An incidence structure preserved by every homeomorphism could distinguish pairs. Taking
lines as closed sets in an affine plane usually gives a non-Hausdorff topology. Supported
motions would give double transitivity if every puncture were connected.

### Double transitivity without dense set matching or a group law in a disconnected space

Is there a $T_0$ space that is strongly $2$-homogeneous, is not countable dense homogeneous,
admits no compatible topological group structure, and is disconnected?

The rationals admit a group law. The long rational ray avoids a compatible group law but
lacks a countable dense subset. One must distinguish two countable dense sets while
retaining enough symmetry to carry any ordered pair of distinct points to any other.

### Infinite order and a topological homeomorphism group in a noncompact doubly transitive space

Is there a $T_0$ space that has a homeomorphism of infinite order, has a homeomorphism group
that is topological in the compact-open topology, is strongly $2$-homogeneous, is not
Hausdorff, and is noncompact?

Below Hausdorff separation, double transitivity forces hyperconnectedness. A projective
incidence topology may give compact tests distinguishing the images of lines. Making the
space noncompact by allowing arbitrary countable exceptional sets can destroy those tests.

### Countable double transitivity on a noncompact space

Is there a $T_0$ space that has at most countably many homeomorphisms, has a homeomorphism
of infinite order, is strongly $2$-homogeneous, and is noncompact?

The countable affine examples recover their maps from a small system of lines. Closed sets
generated by finite unions of lines can force compactness. Introducing infinite exceptional
sets risks losing the intrinsic description of a line.

### Disconnected metric double transitivity without a group law

Is there a $T_0$ space that is strongly $2$-homogeneous, admits no compatible topological
group structure, is disconnected, and is metrizable?

Clopen exchanges offer ordered-pair transitivity in homogeneous zero-dimensional spaces.
Standard examples such as the Cantor set and the rationals admit compatible group laws. An
obstruction to every such law must survive those local exchanges.

### Countable transitive actions with stabilisers and missing interchanges on compact connected spaces

Is there a $T_0$ space that has at most countably many homeomorphisms, is not bihomogeneous,
is not uniquely homogeneous, has all homeomorphism orbits open, is compact, and is
connected?

Connectedness and open orbits force homogeneity. A countably infinite compact Hausdorff
space would have an isolated point by the Baire theorem and homogeneity would force
discreteness. Coarser incidence topologies can constrain permutations but may allow every
interchange.

### Double transitivity with fixed points but without supported local motions

Is there a $T_0$ space that is strongly $2$-homogeneous, has the homeomorphism fixed-point
property, is not strongly locally homogeneous, and is disconnected?

Pairwise clopen separation follows from disconnectedness. A clopen base would permit
supported exchanges. The long rational ray has the fixed-point behaviour, but its clopen
base makes it too locally homogeneous.

### A connected noncompact group without double transitivity and with continuous compact-open operations

Is there a $T_0$ space that has a homeomorphism of infinite order, has a homeomorphism group
that is topological in the compact-open topology, is not strongly $2$-homogeneous, admits a
compatible topological group structure, is noncompact, and is connected?

A product of a line with a compact connected group whose path components are proper could
distinguish ordered pairs. The issue is controlling inversion in the absence of local
connectedness. Local compactness alone gives continuity of composition.

### Double transitivity without dense set matching on a disconnected compact space

Is there a $T_0$ space that is strongly $2$-homogeneous, is not countable dense homogeneous,
is compact, and is disconnected?

Double transitivity separates pairs by clopen sets. A compact Hausdorff model then has a
clopen base, so the metrizable case has supported motions and matches countable dense sets.
A larger example must still be separable to fail dense set matching.
