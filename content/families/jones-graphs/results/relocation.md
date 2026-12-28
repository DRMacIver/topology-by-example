---
name: 'Closing a cycle on fresh orbits'
order: 31
status: lean
lean: TopologyByExample.JonesGraph.Room.relocate
---
## Statement

Let $G,S$ be as in the [orbit construction](orbits.md), both
countable, and let $D,E\subseteq S$ be dense in the plane. Mark a
finite set of inputs in $\pi[S]$ for an [approximation](interpolation.md).
At each marked input require the
graph point there to have image in $S$, with source in $D$ if and
only if the image is in $E$.

Suppose a [cycle](cycles.md) has distinct inputs outside a finite set
$Q$ containing the marks. One can enlarge $S$ and the set of marks,
and change the approximation arbitrarily little while freezing $Q$,
so that a cycle of the same pattern is entirely marked with its first
input arbitrarily close to the original one. No new input in $Q$
is marked. No interval constraints are imposed on the new cycle.

## Proof

*Horizontal coordinates.* Let $z_i$ denote the exit of edge $i$.
Choose new exits $z_i^*$ near the original exits. They determine
entries $g_i(z_{i-1}^*)$, with cyclic indices. Take the exits in
distinct horizontal $G$-orbits avoiding $\pi[S]$ and all orbits
through $Q$. This excludes at most countably many reals at each step.
The two ends of each edge specify the input and desired output of
$h$ according to its sign. The inputs remain distinct for sufficiently
close choices.

Choose disjoint neighbourhoods of the original inputs missing $Q$.
In each, fix a smooth bump equal to one near that input. Add to $h$
each bump times the difference between the desired and actual output
at the corresponding new input. These differences tend to zero with
the changes in exits. This gives the new horizontal cycle.

*Heights.* Above its first input the vertical component of the new
map is increasing affine. The rest of the itinerary gives another
increasing affine map from that same vertical to the output vertical,
using the inverse itinerary for a forward first edge. A small change
of $c$ by a bump at the first input, avoiding $Q$ and the other new
inputs, makes the two slopes different without changing the second
affine map. There is now a height where the maps agree. Transport
it around the cycle to assign heights to all exits.

Adjoin the [orbits of these exit points](orbits.md). The incoming
connectors put every entry point in the enlarged graph too. Since
the new endpoints were outside the old domain, neither end represents
a member of $D$ or $E$. Thus every new input can be marked. $\blacksquare$
