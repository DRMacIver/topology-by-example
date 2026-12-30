---
name: 'A countable dispersion set for the two-circle construction'
kind: general
concerns:
  properties: [has-countable-dispersion-set, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.dispersion
---
## Statement

For any $T_1$ centre space, the [two-circle construction](two-circle-real-charts.md)
with the [numbered intervals](two-circle-regular-points.md) has
[a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Take a countable dense set $D$ in the union of the two circles.
It is dense in the full space. Delete $D$ together with the countable
set of [exceptional noncentres](two-circle-regular-points.md).

Any surviving noncentre $y$ can now be separated from any other
surviving point $z$ by a relatively clopen neighbourhood. Indeed,
choose a closed neighbourhood $K$ of $y$ inside one open circle
missing $z$. Take a small open interval about $y$ inside $K$
with its endpoints in $D$. Its closure stays inside $K$ and in
the circle adds at most those two endpoints. Thus after the
deletions the interval is clopen.

Consequently every connected subset with two or more points would
lie entirely in the centre space. But the centre space is scattered.
Given a nonempty subset, start with a basic set meeting it and descend
to a child piece meeting it whenever possible. The relation is
well-founded, so this stops with a basic neighbourhood whose centre
is the only point of the subset that it contains. In a $T_1$ space
such a point separates the subset whenever it has more than one point.
$\blacksquare$
