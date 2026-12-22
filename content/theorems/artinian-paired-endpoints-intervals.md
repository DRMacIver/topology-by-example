---
name: A free involution on a compact Artinian space of dimension one
kind: general
concerns:
  properties: [artinian, t0, compact, coherent, dim-at-most-one, has-cut-point,
    pointed-contractions, fixed-point-property, homeomorphism-fixed-point-property,
    finite-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.TipPair.intervals
---
## Statement

Take the [paired interval space](artinian-paired-intervals.md)
$I(\alpha)$ of a nonzero limit ordinal $\alpha$. For every $k\ge0$
the [compact extension](artinian-paired-endpoints.md) $E_k(I(\alpha))$
has cardinality $|\alpha|$ and dimension one. Its homeomorphism group
has order two and its nonidentity element fixes no point.

In particular this is a compact incoherent Artinian T₀ space with
pointed contractions at every point, initial chains of length $k+2$
and no cut point.

## Proof

The least interval $[0,0]_b$ on each sheet $b$ lies below every
interval on that sheet. These two origins are the only minimal points,
hence the only isolated points. Thus the dimension in the compact
extension is one. The group on $I(\alpha)$ consists of the identity
and the sheet exchange, which fixes no point. The
[paired action](paired-isolated-closed-actions.md) moves each new
point with its origin, and each
[initial chain](artinian-minimal-chains.md) moves with its mark.
Therefore the involution still acts freely. $\blacksquare$
