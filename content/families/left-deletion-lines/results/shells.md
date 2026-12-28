---
name: 'Testing the dyadic sum on successive intervals'
order: 12
status: lean
lean: TopologyByExample.LeftDeletion.Dyadic.shells
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, p. 867'
    note: 'The definition uses the successive closed intervals.'
---
## Statement

For $x\in\mathbb R$, $F\subseteq\mathbb R$, put
$W_n=[x-2^{-n},x)$ and $S_n=[x-2^{-n},x-2^{-(n+1)}]$.
Then
$$
\sum_{n\ge0}2^n\lambda^*(F\cap W_n)<\infty
\quad\Longleftrightarrow\quad
\sum_{n\ge0}2^n\lambda^*(F\cap S_n)<\infty.
$$

## Proof

*The successive intervals suffice.* The intervals $S_n$ with
$n\ge j$ cover $W_j$. By subadditivity and summing nonnegative
terms in the other order,
$$
\sum_j 2^j\lambda^*(F\cap W_j)
\le\sum_n\lambda^*(F\cap S_n)\sum_{j\le n}2^j
\le 2\sum_n 2^n\lambda^*(F\cap S_n).
$$

*The nested intervals suffice.* Each $S_n$ lies in $W_n$, so the
second sum is bounded by the first. $\blacksquare$
