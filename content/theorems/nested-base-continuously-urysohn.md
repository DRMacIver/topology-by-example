---
name: 'Continuous Urysohn separation from a nested base'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.UrysohnSeparators.Nested.strong
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 4.2(4), author copy p. 7'
    note: 'The nonarchimedean case.'
---
## Statement

Let a Hausdorff space $X$ have a base in which any two members
that meet are comparable by inclusion. Then $X$ is
[continuously Urysohn](continuously-urysohn-weakly.md).

## Proof

For $x\ne y$, let $V(x,y)$ be the union of the basic neighbourhoods
of $x$ missing $y$. It contains $x$ and misses $y$.

*Clopenness.* At any point outside the union, take a basic
neighbourhood missing $x$. If it met any constituent of the union,
one of the two sets would contain the other. The neighbourhood
would then contain $x$ or the point would lie in the union.
Thus the complement is open.

*Local constancy.* Choose disjoint basic sets $B,C$ about $x,y$.
For $u\in B$ and $v\in C$ consider a basic neighbourhood $U$ of
$x$ missing $y$. It misses $C$, since neither $U\subseteq C$ nor
$C\subseteq U$ is possible. If $U\subseteq B$, then $B$ witnesses
$U\subseteq V(u,v)$. Otherwise $B\subseteq U$, so $U$ itself does.
Thus $V(x,y)\subseteq V(u,v)$. Exchanging the two pairs gives the
reverse inclusion. Apply the
[clopen choice criterion](clopen-choices-continuously-urysohn.md). $\blacksquare$
