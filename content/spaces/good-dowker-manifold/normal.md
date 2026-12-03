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

Let $A$ and $B$ be disjoint closed subsets of $X$.

*One of $A$ and $B$ meets only boundedly many attached intervals.* Suppose a closed set $F \subseteq X$ meets uncountably many attached intervals $I_\alpha$. Covering $[0, 1)$ by countably many compact intervals $[0, 1 - 1/(k + 2)]$, there exist a compact interval $K \subseteq [0, 1)$ and a level $n \in \mathbb{N}$ such that uncountably many indices $\alpha \in S_n$ satisfy $F \cap (\{\alpha\} \times K) \ne \emptyset$.

Club guessing produces a club of nonzero limit ordinals whose ladders meet this set of indices cofinally. At each limit ordinal $\beta \in S_{n+1}$ in this club, every neighbourhood of $o_\beta$ contains $\{\gamma\} \times K$ for all sufficiently late active ladder indices $\gamma \in R_\beta \cap S_n$, and therefore meets $F$. Since $F$ is closed, $o_\beta \in F$. Hence $F \cap O$ is uncountable, where $O = \{o_\alpha : 0 < \alpha < \omega_1\}$ is the origin subspace.

The proof of [failure of countable metacompactness](countably-metacompact.md) shows that any two uncountable closed subsets of $O$ intersect. Thus $A$ and $B$ cannot both meet uncountably many attached intervals. Exchanging the roles of $A$ and $B$ if necessary, assume that every attached interval met by $A$ has index below some $\gamma < \omega_1$.

*$A$ has a uniform height bound outside a bounded part of the strip.* For every $\alpha > \gamma$, the origin $o_\alpha$ lies outside $A$. Since the central vertical segment $\{(c_\alpha, t) : t \in (0, 1)\}$ converges to $o_\alpha$ as $t \to 1$, a final portion of that segment misses $A$.

Suppose, for contradiction, that for every rational $q \in (0, 1)$ the projection of $A \cap (L \times (q, 1))$ onto $L$ were unbounded. Covering $(q, 1)$ by countably many compact subintervals, some compact horizontal slab $L \times [a, b] \subseteq L \times (q, 1)$ has intersection with $A$ whose projection onto $L$ is unbounded, since countably many bounded subsets of $L$ have bounded union. Because $[a, b]$ is compact, this projection is closed in $L$. Any closed unbounded subset of $L$ contains $c_\alpha$ for a club of ordinals $\alpha < \omega_1$: alternately choose points of the set and later ordinal cuts $c_\beta$, then take their common supremum.

Intersecting these clubs over all rational $q \in (0, 1)$ yields a club; pick an ordinal $\alpha > \gamma$ in the intersection. Then the vertical segment $\{c_\alpha\} \times (0, 1)$ meets $A$ above every rational height below $1$, contradicting that its final portion misses $A$. Hence there exist $\delta < \omega_1$ (taken above $\gamma$) and $q \in (0, 1)$ such that
$$
A \subseteq \{p \in X : \pi_1(p) \le c_\delta\} \cup \{p \in X : \pi_2(p) \le q\},
$$
where $\pi = (\pi_1, \pi_2) : X \to \overline{L} \times (0, 1]$ is the continuous projection from the definition.

*$A$ lies inside the interior of a closed normal subset.* Choose $\delta' > \delta$ and $q < e < 1$, and put
$$
N_1 = \{p \in X : \pi_1(p) \le c_{\delta'}\}, \qquad N_2 = \{p \in X : \pi_2(p) \le e\}, \qquad N = N_1 \cup N_2.
$$
By continuity of $\pi$, both $N_1$ and $N_2$ are closed in $X$, and the strict inequalities give $A \subseteq \operatorname{int}_X(N)$. The set $N_1$ is a closed subspace of the open stage $X_{\delta'} \cong \mathbb{R}^2$, so $N_1$ is normal. The set $N_2 = L \times (0, e]$ is a closed subset of the open long strip $L \times (0, 1)$, which is homeomorphic to $L \times \mathbb{R}$. Since $L$ is normal (as a linearly ordered space) and [countably paracompact](../open-long-ray/countably-paracompact.md), $L \times \mathbb{R}$ is normal because [the product of a normal countably paracompact space with $\mathbb{R}$ is normal](../../theorems/normal-countably-paracompact-real-product.md), so $N_2$ is normal. By the theorem that [a space with a locally finite closed cover by normal subspaces is normal](../../theorems/normal-locally-finite-closed-cover.md), $N = N_1 \cup N_2$ is normal.

In the normal space $N$, the closed sets $A$ and $N \setminus (\operatorname{int}_X(N) \setminus B)$ are disjoint, so there is an open subset $V$ of $N$ containing $A$ whose closure $\overline{V}^N$ in $N$ lies in $\operatorname{int}_X(N) \setminus B$. Since $V \subseteq \operatorname{int}_X(N)$, $V$ is open in $X$; since $N$ is closed in $X$, $\overline{V}^X = \overline{V}^N$ is disjoint from $B$. Therefore $V$ and $X \setminus \overline{V}^X$ are disjoint open neighbourhoods of $A$ and $B$ in $X$. $\blacksquare$
