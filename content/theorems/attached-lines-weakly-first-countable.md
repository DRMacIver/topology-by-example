---
name: Attaching lines preserves weak first countability
kind: transfer
operator: attached-lines
rule: all-implies
property: weakly-first-countable
status: lean
lean: TopologyByExample.AttachedLines.weak
---
## Statement

If $X$ is [weakly first countable](../properties/weakly-first-countable.md),
then the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is weakly first countable.

## Proof

Let $B_n(x)$ be decreasing weak base sets in $X$. On the line through
$(x,0)$ take intervals of radius $1/(n+1)$ about each point. At $(x,0)$
adjoin $B_n(x)\times\{0\}$ to the $n$th interval.

These sets are decreasing at each point. Their tests for openness
ensure that the trace on each line is open and the trace on the zero
section satisfies the weak base tests of $X$. Conversely, if all these
traces are open, at each point of the zero section take the larger
of the two indices supplied by its line and the section. Elsewhere
only the interval test is needed. $\blacksquare$
