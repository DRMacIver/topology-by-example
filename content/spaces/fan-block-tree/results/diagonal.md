---
name: Closed diagonals in the fan at the identity
order: 3
status: lean
lean: TopologyByExample.FanTree.diagonal
---
## Statement

For each $d:\mathbb N\to\mathbb N$, the set
$\{q_{\langle n,d(n)\rangle}:n\in\mathbb N\}$ is closed in the
[tree with convergent fans](../index.md) and misses the identity.

## Proof

Put $r_i=p_i$ for all $i$, or $r_i=q_i$ for all $i$. The
[coordinates](translations.md) satisfy
$$
D_{p_i}(r_i)=0,\qquad D_{p_i}(r_j)=i+1\quad(j\ne i).
$$
Indeed the word from $p_i$ to $r_i$ is empty or begins with an
inverse, while the word to $r_j$ begins with $a_i$.
No star contains two different $r_i,r_j$, since both $D_{p_i}$
and $D_{p_j}$ would vary on it. Thus every subset of $\{r_i\}$
has closed trace on every star.

At a vertex $g\ne1$, take a coordinate $D_h$ distinguishing $g$
from $1$. For all but finitely many $i$ we have
$D_h(gq_i)=D_h(g)$, while $D_h(r_i)=D_h(1)$ for all but finitely many
$i$. Thus the injective sequence $gq_i$ eventually avoids the entire
set $\{r_i\}$. In particular every row there eventually misses it.

At $1$ a diagonal of the $q_i$ meets each row just once and misses
$1$ by reduced word length. Its complement is therefore open.
$\blacksquare$
