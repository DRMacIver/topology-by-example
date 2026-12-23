---
name: Finite homeomorphism group
aliases: [finitely many autohomeomorphisms]
role: secondary
lean: TopologyByExample.FiniteHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff
forms:
  noun: a finite homeomorphism group
  predicate: has a finite homeomorphism group
  negation: does not have a finite homeomorphism group
  plural: have a finite homeomorphism group
  plural_negation: do not have a finite homeomorphism group
---
## Definition

A space $X$ has a **finite homeomorphism group** if the group $\mathrm{Homeo}(X)$
of all autohomeomorphisms $h \colon X \to X$ is finite.

In particular, every [rigid](rigid.md) space and every [finite](finite.md) space
has a finite homeomorphism group.

## Motivation

The size of the homeomorphism group measures the degree of symmetry of a topological space, ranging from [homogeneous](homogeneous.md) spaces with abundant symmetries down to [rigid](rigid.md) spaces with none. Having a finite homeomorphism group is a strong rigidity condition that still permits a finite group of symmetries, lying strictly between [rigidity](rigid.md) and having a [countable](countable-homeomorphism-group.md) or [torsion](torsion-homeomorphism-group.md) homeomorphism group. Every [finite](finite.md) space satisfies it automatically, while infinite examples show how topological structure can severely restrict self-maps.
