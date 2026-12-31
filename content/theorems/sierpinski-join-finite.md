---
name: A Sierpiński join is finite iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: finite
status: lean
lean: TopologyByExample.SierpinskiJoin.finite_iff
---
## Statement

$X \triangleleft Y$ is [finite](../properties/finite.md) if and only if both $X$ and $Y$ are finite.

## Proof

The underlying set of $X \triangleleft Y$ is the disjoint union $X \sqcup Y$, which is finite if and only if both $X$ and $Y$ are finite. $\blacksquare$
