---
value: true
status: lean
lean: TopologyByExample.TamePieces.stronglyLocallyHomogeneousSpace
---
Let $U$ be a set that is open in $W$ with the subspace topology, and let $a,b\in U$. We construct a homeomorphism of $W$ that
exchanges $a$ and $b$ and fixes all points outside $U$. Every open set of the
space is open in the subspace topology, so this proves more than is required.

If $a=b$, take the identity. Otherwise choose $n$ with $[a]_n\cup[b]_n\subseteq U$, and let $d=a+b$. Addition of $d$ maps
$[a]_n$ onto $[b]_n$ and $[b]_n$ onto $[a]_n$. Define $g(x)=x+d$ for $x\in[a]_n\cup[b]_n$ and $g(x)=x$ for all other
$x\in C$. Both parts of the domain are open and closed, so $g$ is continuous, and $g(g(x))=x$. Since $0\notin U$, we
have $g(0)=0$. Only the elements $0$ and $d$ occur as $x+g(x)$. By the description of
[the homeomorphisms](results/homeomorphisms.md) $g$ restricts to a homeomorphism of $W$. $\blacksquare$
