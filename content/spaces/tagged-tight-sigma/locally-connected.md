---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.locallyConnected
---
## Proof

Let $V$ be a nonempty basic open set in $K$ given by finitely
many interval restrictions. Choose $x\in V$ avoiding $D$ in every
coordinate, using zero outside the restricted coordinates.
The points of $V$ avoiding $D$ that differ from $x$ in only
finitely many coordinates are dense in $V$. Indeed, in any further
finite open restrictions with nonempty intersection one can choose
values outside the countable set $D$. Each such point can be joined
to $x$ by varying one coordinate at a time along an interval.
Only the moving coordinate can lie in $D$. Hence $V$ has a dense
connected subset and is connected.

Let $C$ be a component of an open set $U$ in $X$. Its trace on $K$
is open, since every point of the trace belongs to a connected
basic open subset of $U\cap K$. If $p\in C$ and $q$ belongs to
every neighbourhood of $p$, then $\{p,q\}$ is a connected subset
of $U$ meeting $C$, so $q\in C$. Thus $C$ satisfies the implications
defining open sets in $X$. This gives a base of connected open
neighbourhoods. $\blacksquare$
