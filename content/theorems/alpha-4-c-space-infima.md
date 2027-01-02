---
name: 'Countable infima in a $C$-space turn $\alpha_4$ into $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, alpha-4, c-space]
status: lean
lean: TopologyByExample.Alpha.one_of_cSpace_infs
---
## Statement

Let $X$ be a [$C$-space](../properties/c-space.md) in which every
nonempty countable set with a lower bound in the
[specialisation preorder](../glossary/specialisation-preorder.md)
has a greatest lower bound.
If $X$ has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Let the countably infinite sets $S_i$ converge to $x$.
We use $\alpha_4$ to select whole tails of the sets by representing
each tail by its infimum.

*The tails.* Choose a principal upper neighbourhood $W=\uparrow b$
of $x$ and an injection $f:\bigcup_i S_i\to\mathbb N$. Put
$$
A_n=\bigcup_{i\le n} S_i,\qquad
D_{nm}=\{y\in A_n\cap W:f(y)\ge m\}.
$$
Every neighbourhood of $x$ misses only finitely many points of $A_n$.
Thus $D_{nm}$ omits only finitely many points of $A_n$ and is nonempty.
It is countable and bounded below by $b$, so choose a greatest lower
bound $d_{nm}$.

*Convergence of the infima.* For any open neighbourhood $U$ of $x$
choose $u\in U$ with $\uparrow u$ a neighbourhood of $x$.
For fixed $n$, taking $m$ larger than all the codes
$f(y)$ for $y\in A_n\setminus\uparrow u$ gives
$D_{nm}\subseteq\uparrow u$. Hence $u\le d_{nm}$ and $d_{nm}\in U$.
Thus $d_{nm}\to x$ as $m\to\infty$ for every $n$.

*Selecting whole tails.* By the
[diagonal subsequence theorem](alpha-4-subsequence-diagonal.md),
there are strictly increasing $n_k$ and indices $m_k$ with
$d_{n_km_k}\to x$. Put $C=\bigcup_k D_{n_km_k}$.
Each $S_k$ is contained in $A_{n_k}$, so $C$ contains all but
finitely many members of $S_k$. It is countably infinite.

If $U$ is an open neighbourhood of $x$, then eventually
$d_{n_km_k}\in U$. By upward closure $D_{n_km_k}\subseteq U$
for all these $k$. Each earlier $D_{n_km_k}$ contributes only
finitely many points outside $U$, since it is contained in $A_{n_k}$.
Thus $C$ converges to $x$. $\blacksquare$
