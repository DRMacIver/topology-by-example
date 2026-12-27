---
property: regular
value: false
when: [thin]
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_regular
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_regular h_thin'
---
Assume every small set has empty ordinary interior. Every closed
neighbourhood $C$ of $x$ in the refinement contains a whole ordinary
interval about $x$. Indeed, take $(a,b)\setminus F\subseteq C$ basic
at $x$. If some $y\in(a,b)$ lay outside $C$, its open complement
would [contain a right interval](../results/neighbourhoods.md) $[y,d)$ for some $d>y$.
Then $F$ would contain $(y,\min\{b,d\})$, a contradiction.

A [neighbourhood missing points arbitrarily close below $x$](../results/barriers.md)
therefore contains no closed neighbourhood of $x$. $\blacksquare$
