---
value: false
status: lean
lean: TopologyByExample.FortissimoProduct.not_twoMarkov
---
Fix a proposed [2-Markov Menger strategy](../../properties/2-markov-menger.md).
We construct a play alternating between two kinds of covers and a point
$(x,y)\in\omega_1\times\omega_2$ missed on every turn.

*The covers.* On turn $2n$ present the cover of all rows indexed by
ordinals, together with
$$
(X\setminus[0,\alpha])\times Y
$$
for some $\alpha<\omega_1$. On turn $2n+1$ present the cover of all
columns indexed by ordinals, together with
$$
X\times(Y\setminus B)
$$
for some countable $B\subseteq\omega_2$. These covers are open because
each $[0,\alpha]$ and each $B$ is countable.

Write $E_n(B,\alpha)$ for the finite set of row indices selected on
turn $2n$ when the preceding column cover was indexed by $B$.
At $n=0$ use $B=\varnothing$. Write $H_n(\alpha,B)$ for the finite set
of column indices selected on turn $2n+1$ after the row cover indexed
by $\alpha$. The memory restriction makes these sets independent of
all earlier choices.

*Unavoidable row indices.* For fixed $n,B$, put
$$
S_n(B)=\{x<\omega_1 : x\in E_n(B,\alpha)
                       \text{ for every }\alpha\ge x\}.
$$
Here and below $\alpha$ ranges over $\omega_1$. The set $S_n(B)$ is
finite. Otherwise countably infinitely many of its members would
[have a common bound](../omega-one/results/countable-sets-bounded.md)
$\alpha$, putting them all in $E_n(B,\alpha)$.

*Choosing the row.* Given $n,x,\alpha$, let $D_n(x,\alpha)$ consist
of the $y<\omega_2$ such that
$$
y\in H_n(\alpha,B)
\quad\text{for every countable }B\ni y
\text{ with }x\notin S_{n+1}(B).
$$
For fixed $n$, only finitely many $x$ admit any $\alpha$ with
$D_n(x,\alpha)$ infinite. Otherwise choose distinct such $x_i$
for $i\in\mathbb N$, corresponding $\alpha_i$, and countably
infinite sets $B_i\subseteq D_n(x_i,\alpha_i)$. Take
$B=\bigcup_i B_i$. If $x_i\notin S_{n+1}(B)$ then
$B_i\subseteq H_n(\alpha_i,B)$, contradicting finiteness.
Thus all the $x_i$ belong to the finite set $S_{n+1}(B)$,
again a contradiction.

Choose $x$ outside $S_0(\varnothing)$ and outside these finite sets
of exceptional rows for all $n$. This excludes only countably many
ordinals.

*Choosing the column.* Each $D_n(x,\alpha)$ is now finite. Their union
over $n\in\mathbb N$ and $\alpha<\omega_1$ has cardinality at most
$\aleph_1$. Choose $y<\omega_2$ outside this union.

*The play.* Initially put $B_{-1}=\varnothing$. Given
$x\notin S_n(B_{n-1})$, take $\alpha_n\ge x$ with
$x\notin E_n(B_{n-1},\alpha_n)$ and present that row cover.
Since $y\notin D_n(x,\alpha_n)$ there is a countable $B_n\ni y$
with $x\notin S_{n+1}(B_n)$ and $y\notin H_n(\alpha_n,B_n)$.
Present that column cover. Both replies miss $(x,y)$, including
any selected complement of rows or columns. The condition for the
next step holds, so the strategy loses. $\blacksquare$
