---
value: true
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.torsion
---
Let $f$ be a homeomorphism of $X$. We show that $f$ agrees with a translation except at
finitely many points $\hat x$, and that $f$ has finite order.

*Claim 1: $f$ preserves the ordered set.* Let $U$ be an open and closed set containing $(x,a)$.
Condition 1 gives $(x,3)\in U$, and $U$ contains the closure of this point, which includes
$(x,0),\dots,(x,3)$. So $\{(x,a)\}$ is not both open and closed, whereas each $\{\hat y\}$ is.
Thus $f$ maps no point of the ordered set to some $\hat y$, and neither does $f^{-1}$.

By the [description of closures](index.md), $f$ restricts to an automorphism of the order.
This is [translation by some $g\in G$](../finite-subset-order/results/translations.md).

*Claim 2: a homeomorphism $h$ fixing every point of the ordered set moves finitely many points.*
Write $h(\hat x)=\widehat{\delta(x)}$, where $\delta$ is a permutation of $G$, and let
$E=\{x:\delta(x)\ne x\}$. Suppose that $E$ is infinite. By Zorn's lemma there is a
maximal $M\subseteq E$ with $M\cap\delta[M]=\varnothing$. Every $e\in E$ lies in
$M\cup\delta[M]\cup\delta^{-1}[M]$, since otherwise $M\cup\{e\}$ would be larger. So $M$ is
infinite. Replace it by a countably infinite subset. Let $T$ be the set of $j\in I$ such that
$j^-$ belongs to a member of $\delta[M]$. It is countable. Choose $i\in I$ with $A_i=M$, with
$i\notin T$, and such that $i^-$ belongs to no member of $M$ or of $A_j$ for $j\in T$. This
excludes only countably many $i$. Put $g=\{i^-\}$ and let $e\in M$.

* We have $g+e=\{i^-\}\cup e\in S$, since $e\in A_i$.
* We have $g+\delta(e)=\{i^-\}\cup\delta(e)\notin S$. Otherwise there is $j^-$ in this set whose
  removal leaves a member of $A_j$. If $j=i$, then $\delta(e)\in M$, contrary to the choice of
  $M$. If $j\ne i$, then $j\in T$ and a member of $A_j$ contains $i^-$, contrary to the choice
  of $i$.

The set $W$ consisting of the points $q\ge(g,2)$ and the points $\widehat{g+s}$ for $s\in S$ is
open. So is $h^{-1}(W)$, which contains $(g,2)$. By condition 3 it contains $\hat e$ for all but
finitely many $e\in M$. But $h(\hat e)=\widehat{\delta(e)}\notin W$ for every $e\in M$, a
contradiction.

[Translation by $g$](finitely-many-orbits.md) is a homeomorphism of $X$ and its own inverse. Applying
Claim 2 to $f$ followed by this translation shows that $f$ is translation by $g$ except at finitely
many points $\hat x$. The homeomorphism $f\circ f$ also fixes every point of the ordered set, so it
moves finitely many points. A permutation moving finitely many points has finite order $n$. So
$f^{2n}$ is the identity. $\blacksquare$
