---
property: locally-path-connected
when: [path-connected-factor, locally-path-connected-factor]
value: true
status: lean
lean: TopologyByExample.SigmaPowers.locallyPathConnected
---
The neighbourhoods of $x$ of the form $\{y:y(i)\in U_i\text{ for }i\in F\}$, with $F\subseteq I$ finite and each $U_i$ a path connected
neighbourhood of $x(i)$, form a base of neighbourhoods of $x$. For two points $y,z$ of such a neighbourhood join $y(i)$ to $z(i)$ by a path, inside $U_i$ if $i\in F$, and constant if
$i\notin F$ and $y(i)=z(i)=e$. As in the proof that the space is [path connected](path-connected.md),
these paths combine to a path from $y$ to $z$ in the neighbourhood. $\blacksquare$
