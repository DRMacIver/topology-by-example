---
name: 'A bridge and its first mark cannot be the endpoints of an arc'
kind: general
concerns:
  properties: [arc-connected, injectively-path-connected, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Pattern.not_arc_connected
---
## Statement

No [line with translated rows of bridges](translated-line-bridge-periods.md)
is [arc connected](../properties/arc-connected.md). In fact no
embedded arc joins a bridge to its first mark.

## Proof

Orient the old line in increasing order. In a chart centred at a
bridge take negative coordinates on the left of its first mark
and positive coordinates on the right of its second mark.

An injective path has a consistent direction in these charts.
Indeed, around any parameter take a closed interval neighbourhood
mapping inside a single chart. The coordinate function there is
a continuous injection into the line, hence strictly increasing
or strictly decreasing. Two such expressions near one parameter
have the same direction. On a smaller interval avoiding the chart
centres both expressions differ from the ordinary real coordinate
by constants. The sets of parameters admitting increasing and
decreasing expressions are therefore disjoint open sets covering
the parameter interval. Connectedness gives a single direction.

Now suppose the path were an embedding with endpoints a bridge
$b$ and its first mark $a$. At one end of the parameter interval
the path approaches its endpoint from below in chart coordinates.
This holds at the final end for an increasing path and at the
initial end for a decreasing one. In both cases the approaching
points are ordinary real points tending to $a$ from the left,
so they converge to both $a$ and $b$. This is impossible in the
Hausdorff image of an embedded arc. $\blacksquare$
