---
name: Shrinking inverse images of principal opens in a finite poset
kind: general
concerns: {properties: [normal, finite, t0]}
status: lean
lean: TopologyByExample.FinitePoset.shrink_lower
---
## Statement

Let $g:K\to P$ be a continuous map from a
[normal](../properties/normal.md) space into a finite partially ordered
set with the lower set topology. Write $G_i=\{z:g(z)\le i\}$. There
are open sets $O_i$ with $\overline{O_i}\subseteq G_i$ such that for
every $z\in K$ the set $\{i:z\in O_i\}$ has a least element.

## Proof

Start with an open shrinking $O_i^0$ of the finite cover by the $G_i$,
still covering $K$ and with $\overline{O_i^0}\subseteq G_i$. For a
finite open cover of a closed set, such a shrinking follows by treating
the members in turn. At each step, the part of the closed set uncovered
by the other members is closed and lies in the current member. Normality
gives an open neighbourhood of that part with closure inside the member.

At stage $n$ each closed intersection
$\overline{O_i^n}\cap\overline{O_j^n}$ lies in $G_i\cap G_j$, so is
covered by the $G_k$ with $k\le i,j$. Shrink this finite cover of
the intersection as above. For each $k$, adjoin to $O_k^n$ all the
sets with index $k$ from these shrinkings to form $O_k^{n+1}$.
Finiteness ensures its closure is still contained in $G_k$.

Put $r(i)=|\{j:j\ge i\}|$ and $O_i=O_i^{r(i)}$. If $z$ belongs to
$O_i$ and $O_j$ for incomparable indices, take $n=\max(r(i),r(j))$.
Then $z$ belongs to some $O_k^{n+1}$ with $k<i,j$. Thus $r(k)\ge n+1$,
so $z\in O_k$. The nonempty finite set of indices at $z$ has a lower
bound within the set for each pair, hence has a least element.
$\blacksquare$
