---
name: 'Dense unions of open subfamilies'
order: 18
status: lean
lean: TopologyByExample.OrdinalTail.select_open
---
## Statement

Every family of open sets in $G$ has a subfamily of size at
most $\aleph_1$ whose union is dense in the original union.

## Proof

Write $A$ for the union. For each $x\in A$ choose a test
$K_x$ with $[x,K_x]$ inside some family member $U_x$.
Construct increasing coordinate sets $M_\alpha$ for
$\alpha<\omega_1$, starting with $\{\infty\}$ and taking
unions at limits. At stage $\alpha$ choose a representative
$y\in A$ of each pattern on $M_\alpha$ realised in $A$.
Keep $U_y$ and add all the $K_y$ to form $M_{\alpha+1}$.

Each stage uses at most $\aleph_1$ coordinates and representatives.
Indeed, on at most $\aleph_1$ coordinates there are at most
$\aleph_1$ tail traces by the [first member argument](tests.md),
and the same holds for their finite sums. Thus at most $\aleph_1$
members are kept altogether.

Let $M=\bigcup_\alpha M_\alpha$ and let $c(t)$ be the least
member of $M$ at or above $t$. For a tail $t_a$ its preimage
under $c$ is a final segment containing $a$, hence another
tail with ordinary starting point. Thus $w\circ c\in G$ for
all $w\in G$.

Given $x\in A$ and a countable test $K$, take a stage containing
$c[K]$. Its representative $y$ for $x$ agrees with $x$ on $c[K]$.
The point
$$
z=x+(x+y)\circ c
$$
agrees with $x$ on $K$ and with $y$ on $M$, since $c$ fixes
$M$. Hence $z\in[x,K]\cap U_y$, proving density. $\blacksquare$
