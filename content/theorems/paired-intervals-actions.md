---
name: Automorphisms of two sheets of intervals
kind: general
concerns:
  properties: [artinian, t0, rigid, finite-homeomorphism-group, abelian-homeomorphism-group,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.PairedInterval.dichotomy
---
## Statement

Let $A$ be a nonempty well-order. Every homeomorphism of the
[paired interval space](artinian-paired-intervals.md) $I(A)$ onto
itself is either the identity or the simultaneous exchange of the
two sheets.

## Proof

Write $0$ for the least point of $A$. The minimal points of $I(A)$
are $[0,0]_0$ and $[0,0]_1$. A homeomorphism is an order
automorphism, so it permutes these points. The sheet exchange
preserves the order and is its own inverse. Composing with this
exchange if necessary, we may assume both minimal points are fixed.

The intervals lying above $[0,0]_b$ and not above the other minimal
point are exactly $[0,r]_b$ for $r\in A$. These form a well-ordered
chain on each sheet, so its order automorphism fixes every point.
Indeed, the first moved point would have the same strict initial
segment as its image.

For $x=[s,t]_b$ the members of these two chains below $x$ are
precisely $[0,r]_b$ for $r\le t$ and $[0,r]_{1-b}$ for $r<s$.
The former set of indices strictly contains the latter since
$s\le t$. Thus these two traces determine the sheet, the greatest
index $t$ of the larger trace and the least missing index $s$ of
the smaller one. It follows that $x$ is fixed as well.
