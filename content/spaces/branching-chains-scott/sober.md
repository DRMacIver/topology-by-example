---
value: true
status: lean
lean: instance
---
Let $A$ be a nonempty irreducible closed set. It contains at most
one tip because [distinct tips have disjoint open neighbourhoods](results/separating-tips.md).
If every point of $A$ lies below a tip in $A$, then $A$ is the
closure of that tip.

Otherwise some $x_{s,n}\in A$ lies below no tip of $A$. Since
$t_s\notin A$, the open complement of $A$ contains a tail of chain
$s$. Let $x_{s,m}$ be its greatest ordinary point in $A$. This point
is maximal in $A$, since any tip above it would also lie above
$x_{s,n}$. Removing $x_{s,m}$ from $A$ leaves a lower set, still
containing the tip of every chain in which it is unbounded. The
remainder is therefore closed. Irreducibility applied to the union
of this remainder and $\overline{\{x_{s,m}\}}$ gives
$A=\overline{\{x_{s,m}\}}$. The generic point is unique by
antisymmetry of the [specialisation order](scott.md). $\blacksquare$
