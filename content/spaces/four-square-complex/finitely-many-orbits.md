---
value: true
status: lean
lean: TopologyByExample.CWFrame.positive_orbits
---
For positive real numbers $a_p$ indexed by $P$, the map
$$
t\longmapsto \left(\frac{a_p t(p)}{\sum_{q\in P}a_qt(q)}\right)_{p\in P}
$$
preserves support and is continuous. Using $1/a_p$ in place of $a_p$
gives its inverse. To carry $t$ to $s$ with the same support, take
$a_p=s(p)/t(p)$ there and $a_p=1$ elsewhere. Hence each open simplex
lies in one orbit and there are [only finitely many simplices](cw-complex.md).
$\blacksquare$
