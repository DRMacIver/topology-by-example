---
name: 'Approximating child sets and truncated ranks'
order: 17
status: lean
lean: TopologyByExample.RankedSigma.at_cutoff
---
## Statement

Let $T\subseteq\Gamma_\sigma^{\mathbb N}$ and fix an ordinal
$\theta<\mathfrak c^+$. Write $r_\theta(d)=\min(r(d),\theta)$.
There is a set $C_\theta$ of at most $\mathfrak c$ labels with
the following property.

Suppose some sequence in $T$ avoids $C_\theta$. There are
$b_i\in C_\theta\cap\Gamma_\sigma$ such that for each countable
set $H$ of labels some $u\in T$ satisfies, for every $i$,
$$
u_i\in C_\theta\setminus H,\qquad
r_\theta(u_i)=r_\theta(b_i),\qquad S(u_i)\cap H=S(b_i)\cap H.
$$

## Proof

Use the [closure lemma](hull.md) to obtain a set $M$ of at most
$\mathfrak c$ labels containing the children of each of its
members and closed under the following choices. For each
countable $K\subseteq M$, consider the sequences $v\in T$
avoiding $K$. For each possible record
$$
\big(r_\theta(v_i),S(v_i)\cap K\big)_{i\in\mathbb N}
$$
put the entries of one such sequence in $M$.
There are at most $\mathfrak c$ records since $|\theta|\le
\mathfrak c$ and $\mathfrak c^{\aleph_0}=\mathfrak c$.

If every sequence in $T$ meets $M$, take $C_\theta=M$.
Otherwise fix $t\in T$ avoiding $M$. [Restrict](pieces.md)
the children of each $t_i$ to $M$, obtaining an admitted
$b_i$ of the same rank. Take $C_\theta=M\cup\{b_i:i\in\mathbb N\}$.

Given $H$, choose the representative $u$ of the record of $t$
on $K=H\cap M$. Its entries lie in $M$ and avoid $K$, so avoid
$H$. It has the required truncated ranks. The children of
both $u_i$ and $b_i$ lie in $M$, so agreement of their child
sets on $K$ gives agreement on $H$. $\blacksquare$
