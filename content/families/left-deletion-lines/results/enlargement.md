---
name: 'Open enlargement for the dyadic rule'
order: 14
status: lean
lean: TopologyByExample.LeftDeletion.Dyadic.enlarge
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.1, pp. 867–868'
    note: 'This enlargement supplies the regularity argument.'
---
## Statement

If $F\subseteq(-\infty,x)$ has finite dyadic sum at $x$, there
is an ordinary open $O$ with $F\subseteq O\subseteq(-\infty,x)$
whose dyadic sum at $x$ is finite.

## Proof

Use the [successive intervals](shells.md)
$S_n=[x-2^{-n},x-2^{-(n+1)}]$.
For each $n$ take an ordinary open set $O_n$ containing $F\cap S_n$
with measure at most $\lambda^*(F\cap S_n)+4^{-n}$, by outer
regularity. Intersect it with $(-\infty,x-2^{-(n+2)})$, which
still contains $S_n$.

Take $O=(-\infty,x-1)\cup\bigcup_n O_n$. This covers $F$. In the
dyadic sum its initial ray contributes nothing. Each $O_n$ can
contribute only for indices $j\le n+1$, so the sum is at most
$$
\sum_n\lambda(O_n)\sum_{j\le n+1}2^j
\le 4\sum_n 2^n\bigl(\lambda^*(F\cap S_n)+4^{-n}\bigr).
$$
The first contribution is finite by the criterion on successive
intervals and the second by geometric summation. $\blacksquare$
