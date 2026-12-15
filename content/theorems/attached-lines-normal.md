---
name: Attaching lines preserves normality
kind: transfer
operator: attached-lines
rule: all-implies
property: normal
status: lean
lean: TopologyByExample.AttachedLines.normal
---
## Statement

If $X$ is [normal](../properties/normal.md), the space $L(X)$ with
[attached lines](../operators/attached-lines.md) is normal.

## Proof

Let $A$ and $B$ be disjoint closed sets in $L(X)$. On the zero section
choose disjoint open neighbourhoods $U$ and $V$ of their traces. On
the line at $x$, add the origin to the trace of $A$ if $x\in U$ and to
the trace of $B$ if $x\in V$. The enlarged traces are closed and still
disjoint, so they have disjoint open neighbourhoods on the line. Remove
the origin from either neighbourhood if the corresponding enlarged
trace omits it. The neighbourhoods remain open since the origin is closed.

The two unions of these neighbourhoods over all the lines have traces
$U$ and $V$ on the zero section. They are therefore open in $L(X)$ and
separate $A$ and $B$. $\blacksquare$
