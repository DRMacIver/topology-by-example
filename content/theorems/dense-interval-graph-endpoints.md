---
name: Recognizing the endpoint fibres of an interval-coloured graph
kind: general
concerns: {properties: [open-orbits, second-countable, baire, p-space]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.endpoint_iff
---
## Statement

Let $D$ be a [Baire](../properties/baire.md)
[P-space](../properties/p-space.md) and $X\subseteq D\times[0,1]$ a
subspace on which the first projection is
injective. We call the second coordinate of a point its *colour*.
Suppose every colour in $[0,1]$
occurs above every nonempty open subset of $D$. A point has colour $0$ or $1$
if and only if every continuous open map $X\to[0,1]$ sends it
to an endpoint.

## Proof

First, every continuous open $F:[0,1]\to[0,1]$ takes $0$ to an
endpoint. Otherwise choose $b>0$ with $F([0,b])\subseteq(0,1)$.
Neither the minimum nor the maximum on this compact interval
can be attained in $[0,b)$, since $F([0,b))$ is open. Both
would have to occur at $b$. This would make $F$ constant on
$[0,b]$, again impossible by openness. Reflection gives the
claim at $1$ too.

The closed set $\{0,1\}$ is therefore preserved by all continuous
open self-maps of the interval. The [local factorization
argument](dense-colour-graph-invariant-open.md) shows that each
continuous open map from $X$ to the interval carries the two
endpoint fibres into that set. The converse follows by using the
open continuous colour projection. $\blacksquare$
