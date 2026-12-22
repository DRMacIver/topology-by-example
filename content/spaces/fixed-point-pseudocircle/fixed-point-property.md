---
value: true
status: lean
lean: TopologyByExample.FixedPointPseudocircle.fixedPoint
---
Write $x\ge y$ if $x$ specialises to $y$, that is, every open
neighbourhood of $y$ contains $x$. On the central copy $C$ this is
the [pseudocircle order](../pseudocircle/index.md). Each isolated
$t_r$ is maximal and the only point strictly below it is $a_0$.
Indeed every neighbourhood of $a_0$ contains $t_r$, and each other
central point has a neighbourhood omitting both $a_0$ and $t_r$.

Suppose a continuous self-map $f$ has no fixed point. Since $f$
preserves specialisation, $c\ge f(c)$ for any $c\in C$ would give
a descending orbit inside the finite partially ordered set $C$,
which must stabilise. Thus for each $c\in C$ there is an open
neighbourhood of $f(c)$ missing $c$. Its inverse image contains
$c$, so it contains all but countably many $t_r$. Consequently at
most countably many $t_r$ map to $c$.

If $f(a_0)=t_s$, then $f(t_s)\ge t_s$, so $t_s$ is fixed.
Therefore $f(a_0)$ belongs to $C\setminus\{a_0\}$. Every $f(t_r)$
lies above $f(a_0)$ and hence in $C$. This contradicts the
countability of the set of isolated points mapping to each of the
four central points. $\blacksquare$
