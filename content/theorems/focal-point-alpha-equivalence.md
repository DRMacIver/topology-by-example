---
name: 'Adding a focal point preserves and reflects the five $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, has-focal-point]
status: lean
lean: TopologyByExample.Alpha.focal_iff
---
## Statement

Adjoin to $X$ a [focal point](../properties/has-focal-point.md) $p$,
keeping $X$ open and taking the entire extension as the only
neighbourhood of $p$. The extension and $X$ agree on all five
properties from [$\alpha_1$](../properties/alpha-1.md) to
[$\alpha_4$](../properties/alpha-4.md).

## Proof

At each $x\in X$, a set converges to $x$ exactly when its trace on
$X$ does, since the trace omits at most one point. The
[injection test](alpha-injection-test.md) applies to the inclusion
of $X$. At $p$ the union of the rows is always a converging set and
gives the strongest selection. $\blacksquare$
