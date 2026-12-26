---
name: 'Noncontractible inclusions of open sets'
status: lean
lean: TopologyByExample.DirectionalInterval.not_null
order: 13
---
## Statement

No open embedding of a nonempty space into the three-labelled real
line is nullhomotopic.

## Proof

Identify the domain with its open image. It contains all three
labels at some level $t$, since any basic neighbourhood contains
every label over an interval on an allowed side.

Suppose $H$ is a homotopy starting at the inclusion. At each time
the images of $L(t)$ and $R(t)$ have the same level. Indeed the
continuous real function obtained by taking levels has to agree at
$O(t)$ and $L(t)$, since every pair of neighbourhoods of these
points meets. The same holds for $O(t)$ and $R(t)$.

The times at which both $L(t)$ and $R(t)$ are fixed form a closed
set because singletons are closed. They also form an open set.
It suffices for the images to belong to their respective sectors,
since the only pair there with equal levels is $L(t),R(t)$ itself.
Thus the set of times contains zero and is clopen, so both labels
remain fixed throughout. The homotopy cannot end at a constant. $\blacksquare$
