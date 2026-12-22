---
name: 'Weak Hausdorff'
aliases: []
role: secondary
cross_ids:
  pi-base: P000143
lean: TopologyByExample.WeakHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.weakHausdorff_iff
forms:
  adjective: 'weak Hausdorff'
  predicate: 'is weak Hausdorff'
  negation: 'is not weak Hausdorff'
  plural: 'are weak Hausdorff'
  plural_negation: 'are not weak Hausdorff'
---
## Definition

A space $X$ is **weak Hausdorff** if every continuous map $f : K \to X$
from a [compact](compact.md) [Hausdorff](t2.md) space $K$ has closed
image in $X$.

## Motivation

The weak Hausdorff condition is a mild weakening of [Hausdorffness](t2.md) that
is preserved by many colimits and quotients where the full Hausdorff axiom
fails. Together with compact generation, it defines the convenient category of
[CGWH](cgwh.md) spaces widely used in algebraic topology and homotopy theory,
and it sits naturally between [T₁](t1.md) and [KC](kc-space.md).
