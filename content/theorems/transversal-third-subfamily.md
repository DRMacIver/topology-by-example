---
name: 'A P-point bound for the columns of infinitely many rows'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.subfamily
---
## Statement

Let $q$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ which is a [$P$-point](../glossary/p-point.md).
Call $L\subseteq\mathbb N$ *small* if $L\notin q$.

Write $\pi(i,j)=i$ and $R_i=\{i\}\times\mathbb N$ on
$D=\mathbb N^2$. For any sequence of sets $S_n\subseteq D$ put
$$
 H_n=\{i:S_n\cap R_i\text{ is infinite}\},\qquad
 R=\{i:i\in H_n\text{ for infinitely many }n\}.
$$
If every $\pi[S_n]$ is small and $R$ is small, then there is a
small $K$ with $S_n\setminus\pi^{-1}[K]$ finite for infinitely
many $n$.

## Proof

Apply the $P$-point property to the complements of the projections.
Taking the complement of the resulting member of $q$ gives a small
set $L$ with $\pi[S_n]\setminus L$ finite for every $n$.

Put $F_n=H_n\setminus(L\cup R)$. These sets are finite and each
integer belongs to only finitely many of them, by the definition
of $R$. They are small since $q$ is free. By the
[selection theorem for point-finite families](alpha-incidence-p-points.md)
some infinite $E\subseteq\mathbb N$ has $\bigcup_{n\in E}F_n$
small. Thus
$$
 K=L\cup R\cup\bigcup_{n\in E}F_n
$$
is small, since its complement is a finite intersection of
members of $q$.

For $n\in E$ only finitely many columns outside $K$ meet $S_n$,
as $L\subseteq K$. Each of them meets $S_n$ in a finite set,
as $H_n\subseteq K$. This gives the required finite difference.
$\blacksquare$
