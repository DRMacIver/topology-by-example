---
value: false
status: lean
lean: TopologyByExample.EmbeddedArcs.compactComplement_local
---
Every embedding $f:[0,1]\to X$ is continuous into the ordinary line.
Indeed, disjoint open neighbourhoods of the endpoints in its image
are traces of nonempty open sets $U,V$ of $X$. Thus the image lies in
$K=(X\setminus U)\cup(X\setminus V)$, which is Euclidean compact.
For each Euclidean closed set $F$, the intersection $K\cap F$ is
Euclidean compact, hence closed in $X$. Its preimage under $f$ equals
$f^{-1}(F)$.

Now consider the open neighbourhood $X\setminus\{0\}$ of $1$. Any
smaller open neighbourhood of $1$ also contains a negative number,
since its complement is bounded. An embedded arc from that number
to $1$ must pass through zero by the intermediate value theorem. $\blacksquare$
