---
name: 'Interleaving two arrays intersects their cofinite ideals and joins the other ideals'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.interleave_displays
---
## Statement

Suppose $(B,H,T)$ and $(C,I,J)$ are
[displayed triples of row ideals](alpha-triple-tests.md), possibly
in different spaces. Write $H\vee I$ for the ideal of subsets of
unions $U\cup V$ with $U\in H$ and $V\in I$.

The unique nonisolated point of some countable Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space displays
$$
 (B\cap C,\ H\vee I,\ T\vee J).
$$

## Proof

Use the [choice presentations](alpha-row-choices.md) of the two
triples. Put the positions of the first presentation at even
positions in each row and those of the second at odd positions.
Transport each forbidden partial function with its positions,
leaving its domain unchanged. Choices avoid the resulting family
exactly when the even and odd parts avoid their respective families.

A section is cofinite precisely when both parts are cofinite in
their own positions. Thus a set of labels works for this requirement
exactly when it belongs to $B\cap C$, since witnesses on the same
labels can be interleaved.

For infinite intersection, at least one part must be infinite in
each required row. The labels with an infinite even part belong to
$H$ and those with an infinite odd part belong to $I$. Conversely,
interleaving witnesses on $U\in H$ and $V\in I$ works on every
subset of $U\cup V$. For a single hit the same argument uses
nonempty parts and gives $T\vee J$. The choice criterion now gives
the required display. $\blacksquare$
