---
name: Recognizing an endpoint from two branches
kind: general
concerns:
  properties: [arc-connected, open-orbits]
status: lean
lean: TopologyByExample.Dendroids.end_iff_no_branches
---
## Statement

In a [dendroid](dendroid-endpoints-exist.md) a point is an endpoint
if and only if it does not admit [two branches](two-branches-fixed-point.md).

## Proof

A point strictly inside an arc admits two branches by following the
arc in opposite directions.

Conversely, let branches from $x$ terminate at $a,b$. Their images
are subcontinua and so contain $[x,a]$ and $[x,b]$ respectively.
The two arcs meet only at $x$. Their union is an arc from $a$ to $b$
with $x$ in its interior. $\blacksquare$
