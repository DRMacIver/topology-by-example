---
name: 'Vanishing of higher integral homology when first homology occupies the positive degree'
kind: general
concerns:
  properties: [compact-point-closures, dim-at-most-one, path-connected, h-space, semilocally-contractible, finitely-generated-fundamental-group, trivial-first-homology]
status: lean
lean: TopologyByExample.CompactPointClosures.higher_hSpace
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Suppose that its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and its [first integral homology](../properties/trivial-first-homology.md) is nonzero.
Then $H_n(X;\mathbb Z)=0$ for every $n\ge 2$.

## Proof

Semilocal contractibility gives [local path homotopy](semilocally-contractible-local-path-homotopy.md).
Together with the dimension bound and compact point closures this
gives [partial lifts](order-two-partial-lifts-compact-point-closures.md).
Hence first homology is [nonzero over every prime field](partial-lifts-prime-first-homology.md).

The [refinements of multiplicity at most two](compact-point-closures-simplex-refinement.md)
allow only [one positive degree](h-space-one-positive-degree.md)
over each field. In particular, $H_2(X;\mathbb F_p)=0$ for each
prime $p$. If $H_1(X;\mathbb Q)$ vanished, the
[integral vanishing test](integral-homology-vanishing-field-test.md)
would give $H_1(X;\mathbb Z)=0$.

So degree one is occupied over $\mathbb Q$ as well. For every $n\ge 2$
we now have $H_n(X;\mathbb Q)=0$ and $H_{n+1}(X;\mathbb F_p)=0$
for every prime $p$. The same test proves the assertion. $\blacksquare$
