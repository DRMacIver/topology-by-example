---
name: A disjoint sum is an F-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: f-space
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.fSpace_sum_iff
---
## Statement

$X \sqcup Y$ is an [F-space](../properties/f-space.md) if and only if $X$ and $Y$ are both
F-spaces.

## Proof

Because $X$ and $Y$ are clopen in $X \sqcup Y$, a function $X \sqcup Y \to \mathbb{R}$ is
continuous if and only if its restrictions to $X$ and $Y$ are continuous, and closures in
$X \sqcup Y$ decompose summand by summand. Thus disjoint cozero sets in $X \sqcup Y$ have disjoint
closures if and only if the same holds in both $X$ and $Y$. $\blacksquare$
