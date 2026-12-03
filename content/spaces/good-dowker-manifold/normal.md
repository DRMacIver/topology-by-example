---
value: true
status: lean
lean: TopologyByExample.GoodManifold.normalSpace
lean_proof: by exact TopologyByExample.GoodManifold.normalSpace required_pos_club_2d_guessing_2d_star
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11
---
## Proof

Let $A,B$ be disjoint closed subsets of $X$.

*One of these sets meets only boundedly many added intervals.* Suppose a
closed set $F$ meets uncountably many intervals $I_\alpha$. Cover $[0,1)$
by countably many compact intervals. For some compact interval $K$ and some
level $n$, uncountably many indices $\alpha\in S_n$ satisfy
$F\cap(\{\alpha\}\times K)\ne\varnothing$.

Club guessing produces a club of limits whose ladders meet those indices
cofinally. At each such limit $\beta\in S_{n+1}$, every neighbourhood of
$o_\beta$ contains the copies of $K$ on all sufficiently late selected
ladder intervals. It therefore meets $F$, so $o_\beta\in F$.
Consequently $F\cap O$ is uncountable, where $O$ is the origin set.

The proof of [failure of countable metacompactness](countably-metacompact.md)
shows that two uncountable closed subsets of $O$ intersect. Thus $A$ and
$B$ cannot both meet uncountably many added intervals. Exchange their names
if necessary, so that all intervals met by $A$ have indices below some
$\gamma<\omega_1$.

*The set $A$ has a uniform height bound outside a bounded part of the strip.*
For every $\alpha>\gamma$, the origin $o_\alpha$ is outside $A$.
The central vertical $(c_\alpha,t)$ converges to $o_\alpha$ as $t\to1$,
so a final portion of that vertical misses $A$.

Suppose, nevertheless, that for every rational $q\in(0,1)$ the projection
of $A\cap(L\times(q,1))$ onto $L$ were unbounded. Cover $(q,1)$ by
countably many compact intervals. Some compact vertical slab still has
unbounded projection, since countably many bounded subsets of the long ray
have bounded union. Its intersection with $A$ is closed in that slab, so its
projection is closed. A closed unbounded subset of the long ray contains
$c_\alpha$ for a club of ordinals $\alpha$: alternately choose points of
the set and later ordinal cuts, then take their common supremum.

Intersect these clubs over the rational $q$, and choose an ordinal
$\alpha>\gamma$ in the intersection. The vertical at $c_\alpha$ meets
$A$ above every rational height below $1$, contradicting its final portion
missing $A$. Hence there are $\delta<\omega_1$ and $q<1$ such that
$$
A\subseteq\{p:\pi_1(p)\le c_\delta\}
\cup\{p:\pi_2(p)\le q\}.
$$
Here $\pi_1,\pi_2$ are the longitude and height coordinates of the
continuous map $\pi$ in the definition; increase $\delta$ to include all
the intervals met by $A$.

*The set $A$ lies inside a closed normal neighbourhood.* Choose
$\delta'>\delta$ and $q<e<1$. Put
$$
N_1=\{p:\pi_1(p)\le c_{\delta'}\},\qquad
N_2=\{p:\pi_2(p)\le e\},\qquad N=N_1\cup N_2.
$$
Both sets are closed, and the strict inequalities give
$A\subseteq\operatorname{int}_X N$.
The first lies as a closed subspace of a plane stage, so it is normal.
The second is a closed lower band of the original strip. That strip is
normal: it is homeomorphic to $L\times\mathbb R$, and $L$ is normal and
[countably paracompact](../open-long-ray/countably-paracompact.md), so the
[normal product theorem](../../theorems/normal-countably-paracompact-real-product.md)
applies. Thus $N_2$ is normal. The
[finite closed cover by $N_1,N_2$](../../theorems/normal-locally-finite-closed-cover.md)
makes $N$ normal.

In $N$, choose an open set $V$ containing $A$ whose closure lies in
$\operatorname{int}_X N\setminus B$. Since $V$ lies in the interior of
$N$, it is open in $X$. Since $N$ is closed, its closure in $X$ equals
its closure in $N$. Therefore $V$ and $X\setminus\overline V$ are
disjoint open neighbourhoods of $A$ and $B$. $\blacksquare$
