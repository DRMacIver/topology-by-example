---
name: An interval factor in a closed neighbourhood of zero
kind: general
concerns: {properties: [real-tvs-topology, indiscrete]}
status: lean
lean: TopologyByExample.RealVectorTopologySpace.interval_neighbourhood
---
## Statement

In a nonindiscrete [real topological vector space](../properties/real-tvs-topology.md)
$E$, zero has a closed neighbourhood homeomorphic to $B\times[0,1]$
for some closed $B\subseteq E$.

## Proof

Translate a proper nonempty open set to obtain a neighbourhood of
zero omitting a vector $v$. Take a
[continuous coordinate](vector-local-coordinate.md) $F$ for short
translations along $v$ and put
$$
B=\{y\in E:F(y+sv)=s\text{ for every }s\in[0,1]\}.
$$
This is closed by continuity. The map $i:B\times[0,1]\to E$,
$i(y,s)=y+sv$, is an embedding since the continuous map
$j(x)=(x-F(x)v,F(x))$ recovers both coordinates. Its image is closed,
being $j^{-1}(B\times[0,1])$.

For $x$ sufficiently close to zero we have $F(x)\in[0,1]$ since
$F(0)=1/2$. We may also suppose the translation formula holds at
$x$. Then for every $s\in[0,1]$,
$$
F((x-F(x)v)+sv)=F(x)+(s-F(x))=s,
$$
as $|s-F(x)|\le1$. Thus $x-F(x)v\in B$, putting $x$ in the image. $\blacksquare$
