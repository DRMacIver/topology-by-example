---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.CompleteErdos.interior_eq_empty_of_isCompact
---
## Statement

Every compact subset of $E_c$ has empty interior.

## Proof

Suppose a compact set $K$ has nonempty interior. Density of the finite-support points gives $x\in\operatorname{int}K$ supported in the first $N$ coordinates. Choose $\varepsilon>0$ with $B(x,\varepsilon)\subseteq K$, and a positive reciprocal $a<\varepsilon$.

For each $n$, insert $a$ at coordinate $N+n$ of $x$, leaving all other coordinates unchanged. The resulting point $u^{(n)}$ belongs to $E_c$ and has distance $a$ from $x$, so lies in $K$. For $n\ne m$, the difference at coordinate $N+n$ is $a$, hence $\|u^{(n)}-u^{(m)}\|_2\geq a$. This is an [infinite uniformly separated sequence in a compact metric set](../../../theorems/compact-metric-no-separated-sequence.md), a contradiction. $\blacksquare$
