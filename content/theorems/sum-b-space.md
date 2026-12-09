---
name: 'A disjoint sum is $B$-space iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: b-space
status: lean
lean: TopologyByExample.bSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [$B$-space](../properties/b-space.md) if and only if $X$ and $Y$ are both $B$-space.

## Proof

Every principal upper set $\uparrow z$ in $X \sqcup Y$ lies wholly in the clopen summand containing $z$ and coincides with the principal upper set in that summand. $\blacksquare$
