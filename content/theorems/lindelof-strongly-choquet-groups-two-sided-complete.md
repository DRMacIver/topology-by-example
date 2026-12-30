---
name: Two-sided completeness of Lindelöf strongly Choquet groups
kind: general
concerns: {properties: [admits-topological-group-structure, lindelof, strongly-choquet]}
status: lean
lean: TopologyByExample.ChoquetGroup.complete
references:
  - source: banakh-hryniv-2018-baire-category-groups
    locator: Theorem 3
    note: 'A topological group is Choquet if and only if its Raikov completion is Choquet and contains it as a $G_\delta$-dense subgroup. For Lindelöf T₀ groups this gives completeness.'
---
## Statement

Let $G$ be a [Lindelöf](../properties/lindelof.md)
[strongly Choquet](../properties/strongly-choquet.md)
[topological group](../properties/admits-topological-group-structure.md).
Every filter on $G$ that is Cauchy for both the left and right
uniformities converges. No separation axiom is needed.

## Proof

We first work at countably many scales. A scale is a symmetric open
neighbourhood $U$ of $1$. Fix a scale $U'$ with $(U')^2\subseteq U$
for each $U$. Call $Ux$ a right ball. Fix a winning strategy, taking
the interiors of its replies.

### Countable families of scales

Given countably many scales, enlarge them to a countable family
$\mathcal A$ containing $G$ and closed under finite intersections and
$U\mapsto U'$. Impose two further requirements.

* For every $U\in\mathcal A$ and $g\in G$, some $V\in\mathcal A$
  satisfies $gVg^{-1}\subseteq U$. Indeed, by continuity the same
  $V$ works on a neighbourhood of $g$. Lindelöfness reduces this to
  countably many choices for each $U$.
* For each scale $U$ fix a countable cover by balls $U'x$, marking
  each centre $x$. Given any finite history of these marked balls
  from scales in $\mathcal A$, the reply to a further such move
  with centre $x$ contains $Vx$ for some $V\in\mathcal A$. Fix one
  such choice for each history.

Iterate these operations countably many times. Each uses only finitely
many input scales, so increasing countable unions preserve the
requirements. A marked move can be made inside any $Ua$ with
$U\in\mathcal A$ by choosing $U'x$ containing $a$.

Write $S^*$ for the set of $x$ such that every $Ux$, $U\in\mathcal A$,
meets $S$. If $S$ is nonempty and open, $S^*$ contains a ball $Ua$
at one of these scales. Otherwise cover $G$ by countably many right
translates of $S$. Inside any available ball, first halve its scale,
then choose a point outside the corresponding translate of $S^*$.
A sufficiently small ball from $\mathcal A$ about that point misses
the translate of $S$ and stays inside the available ball. Play a
marked move there. Repeating this for the successive translates
contradicts the winning strategy.

### Two simultaneous plays

Let $\mathcal F$ be Cauchy on both sides at the scales in
$\mathcal A$. Start two plays inside open sets $S,T$ whenever some
ball $Da\subseteq S^*$ at a chosen scale satisfies
$r^{-1}Da\subseteq T^*$ for $\mathcal F$-almost all $r$.
Initially $S=T=G$ works.

For a target $U\in\mathcal A$, put $V=D\cap U$ and play in
$S\cap V''a$, marking a point of this nonempty open set. Write $P$
for the reply. Take $Ww\subseteq P^*$ as above. Then
$Ww\subseteq V'a$, by testing each point with its $V''$-ball.
Choose a filter member on which $rr_0^{-1}\in W'$ for any two
points $r,r_0$ of the member. Fix such an $r_0$ also satisfying
$r_0^{-1}Da\subseteq T^*$.

The conjugation requirement gives a ball $Eb$ about $b=r_0^{-1}w$
with $r_0Eb\subseteq W'w$. Thus $Eb\subseteq T^*$ and
$rEb\subseteq Ww\subseteq P^*$ eventually. This is the starting
condition with the sides interchanged and the filter inverted.
Moreover, for every $x$ in the first move and $y\in Eb$, both $x$
and $ry$ lie in $V'a$ eventually, uniformly in $x,y$. Hence
$xy^{-1}r^{-1}\in U$. Make the reverse move in $T$ by the same
argument, using the other Cauchy condition.

Enumerate the scales and repeat. Winning the two plays supplies
$x\in S$ and $y\in T$ in all the respective moves. The filter
converges to $xy^{-1}$ at every scale in $\mathcal A$.

### All neighbourhoods

If a two-sided Cauchy filter had no limit, for every $x$ some
$U_x x$ would be absent from the filter. Choose a countable subcover
from the $U'_x x$ and include its scales in $\mathcal A$.
A limit at these scales lies in some $U'_x x$ from the subcover,
so $U_x x$ belongs to the filter after all. $\blacksquare$
