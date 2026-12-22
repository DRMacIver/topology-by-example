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

Rational acyclicity relaxes [acyclicity](acyclic.md) by ignoring torsion in singular homology, retaining only the vanishing of all Betti numbers in positive degrees. Every [contractible](contractible.md) space and every acyclic space is rationally acyclic, while spaces such as the real projective plane $\mathbb{R}P^2$ are rationally acyclic without being acyclic or [simply connected](simply-connected.md). It is the natural homology hypothesis in rational homotopy theory and Lefschetz fixed-point theorems.
