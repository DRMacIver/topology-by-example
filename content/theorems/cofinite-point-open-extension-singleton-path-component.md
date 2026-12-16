---
name: A singleton path component in a cofinite-point extension
kind: general
concerns:
  properties: [countable, t1, path-connected, open-path-components]
status: lean
lean: TopologyByExample.EulerComponents.singleton_component
---
## Statement

Let $D$ be a [countable](../properties/countable.md) [$T_1$](../properties/t1.md)
space. Adjoin $q$ by [open extension](../operators/open-extension.md)
and then $p$ by [cofinite-point extension](../operators/cofinite-point.md).
The path component of $p$ is $\{p\}$.

## Proof

The subspace $D\cup\{p\}$ is open, since $D$ is open in $D\cup\{q\}$
and only $q$ is omitted. This subspace is $T_1$. Indeed $D$ is open,
and for any $d\in D$ the set $(D\setminus\{d\})\cup\{p\}$ is open by
the same argument.

Under any path, the preimage of $\{p\}$ is open. At any time when
the path takes the value $p$, a relative interval about that time maps
into $D\cup\{p\}$, and
[paths in this countable $T_1$ space are constant](countable-t1-paths-constant.md).
The preimage is closed too, as $D\cup\{q\}$ is open. Thus a path
starting at $p$ stays there. $\blacksquare$
