---
value: false
status: lean
lean: TopologyByExample.StrongParallelLine.not_semiregularSpace
---
## Proof

A set $R$ is *regular open* if it is the interior of its closure. We show that no regular open set
$R$ with $(0, 1) \in R \subseteq B$ exists; since $B$ is open and contains $(0, 1)$, the regular open
sets do not form a base.

Let $R$ be such a set. It is open, so by the
[description of the neighbourhoods](results/neighbourhoods.md) it contains
$\{s \in B : (0, 1) \le s < u\}$ for some $u > (0, 1)$ in $D$. Let
$N = \{s : (0, 1) < s < u\}$, open in $D$ and so in $X$. Every point of $N$ lies in the closure
of $R$: a point of $N \cap B$ lies in $R$, and for a point $r = (y, 0) \in N$, every neighbourhood
of $r$ contains $\{s : l < s \le r\}$ for some $l < r$; choosing $w$ with $\pi(l) < w < y$, the
point $(w, 1)$ lies in it and in $R$, since $(0, 1) \le (w, 1) < r < u$. So $N$ lies in the interior
of the closure of $R$, which is $R$. But $N$ contains points of $A$: as $\pi(u) > 0$, any $z$ with
$0 < z < \pi(u)$ gives $(z, 0) \in N$. This contradicts $R \subseteq B$. $\blacksquare$
