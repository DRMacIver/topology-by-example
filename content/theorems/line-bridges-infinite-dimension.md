---
name: 'A space with a dense row of bridges has infinite covering dimension'
kind: general
concerns:
  properties: [finite-dimensional, countable-pi-weight, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Rows.infinite_dimension
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md)
suppose one row of marks $\{p_{in}:n\in\mathbb N\}$ is dense in $Y$.
Then the enlarged space is not
[finite-dimensional](../properties/finite-dimensional.md): no natural
number bounds its covering dimension.

## Proof

The real charts about the marks of a dense row have dense
union. Taking a countable base of nonempty open sets in each of
these charts gives a countable $\pi$-base for the whole space.

The bridges form a closed discrete set $F$. The original space
$Y$ has no isolated points, as any such point would be a mark
with a real chart. Hence every nonempty open set meets infinitely
many marks in the dense row. Each corresponding bridge belongs
to the closure of the open set because its neighbourhoods meet
every neighbourhood of the mark.

Thus $F$ meets the closure of every nonempty open set infinitely
often. Apply the [closed discrete set obstruction](closed-discrete-open-closures-dimension.md).
$\blacksquare$

This applies even when $Y$ is the real line, as for the
[rigid bridged line](../spaces/rigid-bridged-line/index.md).
