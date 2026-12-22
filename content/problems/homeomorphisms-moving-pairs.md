---
name: Moving pairs by homeomorphisms
origin: here
status: open
literature_search: "The monograph identifies a published example for homogeneity without bihomogeneity. We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, strongly-2-homogeneous, admits-topological-group-structure, t2, compact, connected, metrizable]
combinations:
  - [homogeneous, ~bihomogeneous, t2, compact]
  - [~torsion-homeomorphism-group, compact-open-homeo-group, strongly-2-homogeneous, ~t2, ~compact]
  - [strongly-2-homogeneous, ~admits-topological-group-structure, ~connected, metrizable]
notes: [notes/homeomorphism-groups-study/obstructions.md]
references:
  - source: kuperberg-1990-knaster
    locator: pp. 129–143
---
## Statement

Each question asks for a single space satisfying all the conditions given.

### A homogeneous compact Hausdorff space without all interchanges

Is there a $T_0$ space that is homogeneous, is not bihomogeneous, is Hausdorff, and is
compact?

Kuperberg’s homogeneous continuum supplies a mathematical answer. The task is to verify the
construction, in particular the obstruction to interchanging a specified pair. Merely
showing that the stabiliser of one point has several orbits would not suffice.

### Infinite order and a topological homeomorphism group in a noncompact doubly transitive space

Is there a $T_0$ space that has a homeomorphism of infinite order, has a homeomorphism group
that is topological in the compact-open topology, is strongly $2$-homogeneous, is not
Hausdorff, and is noncompact?

Below Hausdorff separation, double transitivity forces hyperconnectedness. A projective
incidence topology may give compact tests distinguishing the images of lines. Making the
space noncompact by allowing arbitrary countable exceptional sets can destroy those tests.

### Disconnected metric double transitivity without a group law

Is there a $T_0$ space that is strongly $2$-homogeneous, admits no compatible topological
group structure, is disconnected, and is metrizable?

Clopen exchanges offer ordered-pair transitivity in homogeneous zero-dimensional spaces.
Standard examples such as the Cantor set and the rationals admit compatible group laws. An
obstruction to every such law must survive those local exchanges.
