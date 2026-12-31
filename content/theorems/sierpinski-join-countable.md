---
name: A Sierpiński join is countable iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.SierpinskiJoin.countable_iff
---
## Statement

$X \triangleleft Y$ is [countable](../properties/countable.md) if and only if both $X$ and $Y$ are countable.

## Proof

The underlying set of $X \triangleleft Y$ is the disjoint union $X \sqcup Y$, which is countable if and only if both $X$ and $Y$ are countable. $\blacksquare$
