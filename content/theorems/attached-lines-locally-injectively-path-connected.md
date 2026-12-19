---
name: Attaching lines preserves local injective path connectedness
kind: transfer
operator: attached-lines
rule: all-implies
property: locally-injectively-path-connected
status: lean
lean: TopologyByExample.AttachedLines.locallyInjective
---
## Statement

If $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md),
then the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is locally injectively path connected.

## Proof

Away from the [zero section](attached-lines-zero-section.md), take
open intervals in a single line avoiding its origin. They form a
neighbourhood base, and segments join distinct points injectively.

Given an open neighbourhood $U$ of $(a,0)$, choose an open
[injectively path connected](../properties/injectively-path-connected.md)
neighbourhood $A$ of $a$ in $X$ with $A\times\{0\}\subseteq U$.
For each $x\in A$ choose an open interval $I_x$ about $0$ such that
$\{x\}\times I_x\subseteq U$. The union of these intervals in their
respective lines is open since its trace on the zero section is $A$.

Two distinct points of this union on the same line are joined by the
segment between them. For points on different lines, use the segment
to the first origin, an injective path in $A\times\{0\}$ to the
second origin, and the segment from there to the second point.
Omit any segment of length zero. The pieces meet only at consecutive
endpoints, so their concatenation is injective. $\blacksquare$
