---
name: A unique closed point in a sum
kind: general
concerns: {properties: [has-closed-point], operators: [sum]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.unique_closed_sum
---
## Statement

If $X$ has exactly one [closed point](../properties/has-closed-point.md)
and $Y$ has none, then $X\sqcup Y$ has exactly one closed point.

## Proof

Each summand is closed and has its own topology as a subspace.
Thus a point is closed in the sum exactly when it is closed in
its own summand. $\blacksquare$
