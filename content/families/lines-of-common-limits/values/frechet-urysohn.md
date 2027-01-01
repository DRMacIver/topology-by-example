---
property: frechet-urysohn
value: true
status: lean
lean: TopologyByExample.Alpha.LimitLine.frechet
---
Let $r\in\mathbb R$ lie in the closure of $S$. If it belongs to the
usual closure of the real trace, use a sequence from that trace.
Otherwise choose an open interval $J$ about $r$ missing $S$.
Some $A\in\mathcal I_x$ meets $S\cap X$ infinitely. Indeed,
if all such intersections were finite,
$J\cup(X\setminus S)$ would be an open neighbourhood missing $S$.
Take a sequence of distinct points in $A\cap S$ to obtain
convergence to $r$. At isolated points use constant sequences. $\blacksquare$
