---
name: Further questions on periodicity and local motions
origin: here
status: open
literature_search: 'We checked the known examples and the catalogue of homeomorphism groups, without a systematic search of the literature.'
studies: [homeomorphism-groups]
properties: [t0, finite-homeomorphism-group, countable-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, strongly-2-homogeneous, homeomorphism-fixed-point-property, strongly-locally-homogeneous, countable-dense-homogeneous, admits-topological-group-structure, t1, t2, compact, connected]
combinations:
  - [~finite-homeomorphism-group, torsion-homeomorphism-group, compact-open-homeo-group, strongly-locally-homogeneous]
  - [~countable-homeomorphism-group, ~torsion-homeomorphism-group, strongly-2-homogeneous, ~strongly-locally-homogeneous, ~countable-dense-homogeneous]
  - [homogeneous, homeomorphism-fixed-point-property, ~countable-dense-homogeneous, t2, ~compact, connected]
  - [torsion-homeomorphism-group, strongly-locally-homogeneous, ~t2]
  - [~countable-homeomorphism-group, torsion-homeomorphism-group, homogeneous, ~strongly-2-homogeneous, homeomorphism-fixed-point-property]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, ~strongly-2-homogeneous, admits-topological-group-structure]
  - [torsion-homeomorphism-group, ~strongly-locally-homogeneous, countable-dense-homogeneous, admits-topological-group-structure]
  - [~torsion-homeomorphism-group, homogeneous, homeomorphism-fixed-point-property, ~countable-dense-homogeneous, ~connected]
  - [~finite-homeomorphism-group, countable-homeomorphism-group, strongly-2-homogeneous, t2]
  - [torsion-homeomorphism-group, homogeneous, ~strongly-2-homogeneous, strongly-locally-homogeneous]
  - [~torsion-homeomorphism-group, strongly-2-homogeneous, homeomorphism-fixed-point-property, ~strongly-locally-homogeneous]
  - [torsion-homeomorphism-group, ~compact-open-homeo-group, ~strongly-locally-homogeneous, admits-topological-group-structure]
  - [compact-open-homeo-group, ~homeomorphism-fixed-point-property, strongly-locally-homogeneous, ~countable-dense-homogeneous, ~t1]
  - [compact-open-homeo-group, homeomorphism-fixed-point-property, strongly-locally-homogeneous, ~countable-dense-homogeneous, ~t1]
notes: [notes/homeomorphism-groups-study/obstructions.md]
---
## Statement

In each question the space is assumed to be [$T_0$](../properties/t0.md).
A [periodic homeomorphism](../properties/torsion-homeomorphism-group.md)
is one of finite order. The order may depend on the homeomorphism.

### Local motions and periodicity

Suppose $X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and every homeomorphism of $X$ is periodic. Can any of the following
conditions hold, considered separately?

* The full homeomorphism group is infinite and is a
  [topological group in the compact-open topology](../properties/compact-open-homeo-group.md).
* The space is not Hausdorff.
* The space is homogeneous but not
  [strongly $2$-homogeneous](../properties/strongly-2-homogeneous.md).

### Compatible group laws

Suppose $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md)
and every homeomorphism is periodic. Can the full homeomorphism group
fail to be a topological group in the compact-open topology when $X$
is not strongly $2$-homogeneous? Can it fail when $X$ is not strongly
locally homogeneous?

Still assuming a compatible group law and periodicity, can $X$ be
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
without being strongly locally homogeneous?

### Fixed points

Suppose every homeomorphism of $X$ has a
[fixed point](../properties/homeomorphism-fixed-point-property.md).
Can any one of the following occur?

* The space is homogeneous, connected, noncompact and Hausdorff, and
  fails countable dense homogeneity.
* The space is homogeneous but not strongly $2$-homogeneous, and its
  homeomorphism group is uncountable with every element periodic.
* The space is homogeneous and disconnected, fails countable dense
  homogeneity and has a homeomorphism of infinite order.
* The space is strongly $2$-homogeneous but not strongly locally
  homogeneous and has a homeomorphism of infinite order.

### Moving pairs

Can a strongly $2$-homogeneous space have uncountably many homeomorphisms,
including one of infinite order, while failing both strong local homogeneity
and countable dense homogeneity?

Can a Hausdorff strongly $2$-homogeneous space have a countably infinite
homeomorphism group?

### Local motions and fixed points

Suppose that $X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
fails [$T_1$](../properties/t1.md) and fails
[countable dense homogeneity](../properties/countable-dense-homogeneous.md).
Assume also that its homeomorphism group is a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

Can such a space admit a fixed-point-free homeomorphism? Can such a space
instead have the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
so that every homeomorphism fixes at least one point?
