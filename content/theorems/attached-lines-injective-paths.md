---
name: Injective paths between attachment points stay on the zero section
kind: general
concerns:
  operators: [attached-lines]
status: lean
lean: TopologyByExample.AttachedLines.stays
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md). An injective path in the
space with [attached lines](../operators/attached-lines.md) $L(X)$
whose endpoints lie on the [zero section](attached-lines-zero-section.md)
lies entirely on that section.

## Proof

If a connected set $S$ meets both the zero section and the line
at $x$, it contains $(x,0)$. Indeed, the line is closed as the
inverse image of the closed singleton $\{x\}$ under the projection.
The line with its origin removed is open. If $(x,0)$ were absent,
the part of $S$ in the line would be both open and closed in $S$,
nonempty and proper.

Suppose the path passes through $(x,r)$ at time $t$. Its images
on $[0,t]$ and $[t,1]$ are connected. Each meets the zero section
and the line at $x$, so each contains $(x,0)$. By injectivity
the two visits must coincide at $t$. Thus $r=0$. $\blacksquare$
