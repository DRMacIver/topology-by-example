---
name: A topological group which is a Dowker space
origin: here
status: solved-elsewhere
literature_search: 'Hart, Junnila and van Mill give a ZFC construction in A Dowker group.'
settled_by: 'Hart, Junnila and van Mill constructed a normal Hausdorff Boolean topological group with a closed Dowker subspace.'
properties: [admits-topological-group-structure, dowker]
combinations: [[admits-topological-group-structure, dowker]]
references:
  - {source: hart-junnila-van-mill-1985, locator: "Construction 3.0 and Theorem 4.2, pp. 803–804 and 807–809"}
---
## Statement

Does any [Dowker space](../properties/dowker.md) admit a
[compatible topological group structure](../properties/admits-topological-group-structure.md)?

## Answer

Yes. Start with a variation $X$ of Rudin's space in which the cardinal
sequence starts at the continuum. Form the Boolean group of finite
subsets of $X$ with symmetric difference as addition. Its topology is
determined by the maps from finite powers of $X$ that add the
corresponding generators.

The singletons form a closed copy of $X$, which rules out countable
paracompactness. The construction uses normality of the finite powers
to obtain normality of the group. The separate issue of joint
continuity of addition is settled by embedding the group in the
corresponding group over the larger ordinal space without the uniform
bound on the coordinate cofinalities.
