---
name: 'Interval traces'
order: 1
status: lean
lean: TopologyByExample.GammaTowers.Chain.valid
---
## Statement

The [traces of the basic intervals](../index.md) satisfy the
conditions for an [ordinal trace extension](../../ordinal-trace-extensions/index.md)
of the ordinary ordinal space.

## Proof

Each trace is infinite by the strict increase of the chain and
the infinitude of its terms. Fix finitely many intervals and
collect their endpoints. For all sufficiently large $n$,
the assertions $n\in C_i$ on this finite set of endpoints
are monotone in $i$, since each comparison fails at only
finitely many integers. Let $x$ be the first endpoint for
which the assertion holds, or any ordinal above all the
endpoints if none exists. Then
$$
 n\in C_i\ \Longleftrightarrow\ x\le i,\qquad
 n\in A(I)\ \Longleftrightarrow\ x\in I
$$
for the chosen endpoints and intervals.

Consequently disjoint intervals have almost disjoint traces,
and whenever finitely many intervals cover another, their traces
cover its trace up to a finite set. In particular, a basic
neighbourhood at $x$ obtained from any interval containing $x$
contains one from the interval shortened to end at $x$, by
increasing the integer cutoff if necessary. $\blacksquare$
