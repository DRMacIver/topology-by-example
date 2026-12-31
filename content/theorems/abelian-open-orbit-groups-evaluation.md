---
name: 'Evaluation is jointly continuous when open orbits admit group structures'
kind: general
concerns:
  properties: [open-orbits, abelian-homeomorphism-group, admits-topological-group-structure, compact-open-homeo-group]
status: lean
lean: TopologyByExample.Alpha.Feathered.continuous_eval_orbits
---
## Statement

Let $X$ have [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
$H$. If every orbit [admits a topological group structure](../properties/admits-topological-group-structure.md),
evaluation $H\times X\to X$ is continuous for the
[compact-open topology](../properties/compact-open-homeo-group.md)
on $H$.

## Proof

Fix an orbit $O$. Its complement is a union of open orbits, so $O$
is clopen. It is homogeneous by restriction, and all homeomorphisms
of $O$ extend by the identity outside $O$. Hence they commute and
$O$ is [uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).

Choose a compatible group structure on $O$, with identity $e$.
For $f\in H$, both $f|_O$ and left translation by $f(e)$ send $e$
to $f(e)$. By uniqueness they agree. The map $f\mapsto f(e)$ is
continuous into $O$, since $\{e\}$ is compact. Thus evaluation on
$H\times O$ is the continuous map $(f,x)\mapsto f(e)x$, and these
open sets cover $H\times X$.
$\blacksquare$
