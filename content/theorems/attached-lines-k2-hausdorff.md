---
name: 'Attaching lines preserves the $k_2$-Hausdorff property'
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.k2-hausdorff, result.k2-hausdorff]
status: lean
lean: TopologyByExample.AttachedLines.kTwoHausdorff
---
## Statement

If $X$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md), then the
space with [attached lines](../operators/attached-lines.md) $L(X)$
is $k_2$-Hausdorff.

## Proof

Let $f,g\colon K\to L(X)$ be continuous maps from a compact Hausdorff
space. The [projection and height](attached-lines-zero-section.md)
are continuous. The projections of $f$ and $g$ agree on a closed set
by the hypothesis on $X$, and their heights agree on a closed set
since $\mathbb R$ is Hausdorff. The coincidence set of $f$ and $g$
is the intersection of these two closed sets. $\blacksquare$
