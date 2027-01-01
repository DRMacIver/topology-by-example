---
name: 'The generic upper bounds work for every function in the extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.bounds
---
## Statement

Let $M$ be a countable transitive model of ZFC, $\kappa=\omega_2^M$
and $e:\kappa\times\omega\to\kappa$ a map in $M$ with the
[closure property](alpha-bounds-closure.md) there.
Let $G$ be [generic](../glossary/forcing.md) over $M$ for the
[comparison forcing](alpha-bounds-forcing.md) $P(e)$.

In $M[G]$ there is a map $g:\kappa\times\omega\to\omega$
satisfying the [bound condition](alpha-scheduled-bounds.md) for
$b(j)=j$ and $e$. That is, for every
$H:\omega\times[\kappa]^{<\omega}\to\omega$ in $M[G]$ there is
$d:\kappa\to\omega$ in $M[G]$ such that for arbitrarily large
$n<\omega$ there is a finite $A\subseteq\kappa$ with the following
property. Every $s\in\kappa\setminus A$ with $d(s)\le n$ lies
outside $\omega$ and satisfies
$$
 g(s,k)\ge H(n,A)
 \qquad\text{if }k=n\ \text{or}\ n<d(e_s(k)).
$$

## Proof

Take $g=U$ from the [generic tables](alpha-bounds-tables.md)
$T,U,D$. For each $H$ we will take $d$ to be a single row of $D$.

*Represent the graph.* The set $X=\omega\times[\kappa]^{<\omega}$
is unchanged, since every finite set of ground labels is in $M$.
Take a [forcing name](alpha-bounds-sections.md) for $H$.
In $M$, for each $(t,a)\in X\times\omega$ choose $F(t,a)$ maximal
among antichains of conditions forcing the pair $(t,a)$ into
that name. Thus
$$
 H(t)=a\quad\Longleftrightarrow\quad G\cap F(t,a)\ne\varnothing .
$$
If $G$ meets the antichain, then $(t,a)$ belongs to the graph.
Conversely, membership gives a condition in $G$ forcing it.
Below that condition the extensions of antichain members are
dense by maximality, so $G$ meets the antichain.

*Fix the row.* Choose $i$ [closed for $F$](alpha-bounds-antichains.md)
and set $d(s)=D(i,s)$. This map belongs to $M[G]$. For
[arbitrarily large $n$](alpha-bounds-matches.md) we have
$T(i,n)=H(n,A)$ with $A=\{e_i(j):j<n\}$.

*Use the delays.* Fix such $n,A$ and $s\notin A$ with $d(s)\le n$.
If $s$ belonged to $L_i=e_i[\omega]$, the condition supplying
$D(i,s)$ would give $s=e_i(j)$ for some $j<d(s)\le n$.
This would put $s$ in $A$. Hence $s\notin L_i$ and in particular
$s\notin\omega$, since $\omega\subseteq L_i$.

If $U(s,k)<T(i,n)$, take a common extension in $G$ of the
conditions supplying those entries. Its comparison rule gives
either $n<D(i,s)$ or both $k\ne n$ and $D(i,e_s(k))\le n$,
since all its delays agree with $D$. The first is impossible,
and the second is excluded whenever $k=n$ or $n<d(e_s(k))$.
Thus the required inequalities hold for this $n,A$ simultaneously
at all eligible labels and arguments. $\blacksquare$
