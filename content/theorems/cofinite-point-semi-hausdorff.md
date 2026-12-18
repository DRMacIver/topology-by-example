---
name: A cofinite-point extension is semi-Hausdorff iff its base is discrete
kind: transfer
operator: cofinite-point
clauses:
  - [~result.semi-hausdorff, arg1.discrete]
  - [~arg1.discrete, result.semi-hausdorff]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.semiHausdorff_iff.mp,
  TopologyByExample.CofinitePoint.semiHausdorff_iff.mpr⟩
status: lean
lean: TopologyByExample.CofinitePoint.semiHausdorff_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[semi-Hausdorff](../properties/semi-hausdorff.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

Suppose $E(X)$ is semi-Hausdorff, so in particular it is T₁. For
$x\in X$ take a regular open neighbourhood $U$ of the new point $p$
missing $x$. The complement of $\overline U$ is finite, being contained
in the finite complement of $U$. Thus it is closed, so $\overline U$
is open. Regular openness now gives
$U=\operatorname{int}\overline U=\overline U$.

Consequently $x$ has a finite open neighbourhood, the complement of
$U$. Deleting its other points leaves an open singleton. This proves
that $X$ is discrete.

Conversely, if $X$ is discrete, $E(X)$ is
[Hausdorff](cofinite-point-t2.md), hence semi-Hausdorff.
$\blacksquare$
