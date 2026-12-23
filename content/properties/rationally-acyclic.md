---
name: Rationally acyclic
aliases: ['$\mathbb{Q}$-acyclic']
role: secondary
lean: TopologyByExample.RationallyAcyclicSpace X
lean_invariant: TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff
forms:
  adjective: rationally acyclic
  predicate: is rationally acyclic
  negation: is not rationally acyclic
  plural: are rationally acyclic
  plural_negation: are not rationally acyclic
---
## Definition

A space $X$ is **rationally acyclic** if its reduced rational singular homology
vanishes in every degree: equivalently, $X$ is nonempty and
[path connected](path-connected.md) (so $H_0(X; \mathbb{Q}) \cong \mathbb{Q}$)
and $H_n(X; \mathbb{Q}) = 0$ for all $n \ge 1$.

Every [acyclic](acyclic.md) space is rationally acyclic, and every rationally
acyclic space has Euler characteristic $1$, so it does not have
[vanishing Euler characteristic](euler-characteristic-zero.md).

## Motivation

A rationally acyclic space has the rational homology of a point. The condition is weaker than [acyclicity](../theorems/acyclic-implies-rationally-acyclic.md), because it does not see torsion in integral homology: the [real projective plane](../spaces/real-projective-plane/index.md) is rationally acyclic but not acyclic. When the homology is [torsion-free](../theorems/rationally-acyclic-torsion-free-homology-implies-acyclic.md) the two conditions agree. The Euler characteristic of a rationally acyclic space is 1, so it [does not vanish](../theorems/rationally-acyclic-implies-not-euler-characteristic-zero.md).
