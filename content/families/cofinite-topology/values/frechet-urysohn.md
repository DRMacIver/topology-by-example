---
property: frechet-urysohn
value: true
status: lean
lean: TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
---
Let $A \subseteq X$ and $x \in \overline{A}$. If $x \in A$, the constant sequence at $x$ lies in
$A$ and converges to $x$. Otherwise $A$ cannot be finite (as finite sets are closed), so $A$
contains an injective sequence $(a_n)$. Every open neighbourhood of $x$ omits only finitely many
points of $X$, so $(a_n)$ converges to $x$. $\blacksquare$
