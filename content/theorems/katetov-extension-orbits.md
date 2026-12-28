---
name: Orbits in the Katětov extension of a first countable space
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~arg1.first-countable, ~result.open-orbits, arg1.quasi-h-closed]
  - [~arg1.t1, ~arg1.first-countable, ~arg1.separable, ~result.countable-dense-homogeneous, arg1.quasi-h-closed]
status: lean
lean: TopologyByExample.KatetovExtension.of_openOrbits
lean_proof: >-
  ⟨fun ht hf h ↦ @TopologyByExample.KatetovExtension.of_openOrbits _ _ ht hf h,
  fun ht hf hs h ↦ @TopologyByExample.KatetovExtension.of_cdh _ _ ht hf hs h⟩
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[$T_1$ space](../properties/t1.md). Either of the following
conditions on the [Katětov extension](../operators/katetov-extension.md)
$\kappa(X)$ implies that $X$ is [quasi-H-closed](../properties/quasi-h-closed.md).

* The extension has [open orbits](../properties/open-orbits.md).
* $X$ is [separable](../properties/separable.md) and its extension
  is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

In each case every orbit meets $X$. For open orbits this follows
from [density](katetov-extension-dense.md). In the second case let
$D$ be a countable dense subset of $X$. Given $z\in\kappa(X)$, an
autohomeomorphism carries $D$ onto $D\cup\{z\}$ since both sets
are countable and dense in the extension. Thus $z$ belongs to the
orbit of a point of $X$.

Each point of $X$ has a countable neighbourhood base in $\kappa(X)$
by [openness](katetov-extension-embedding.md). Transporting these
bases by homeomorphisms shows the extension is first countable,
hence sequential. The [sequential closedness of $X$](katetov-extension-sequential-t1.md)
then gives the conclusion. $\blacksquare$
