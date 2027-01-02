---
name: 'The incidence rank is the rank of the unordered nerve'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.ranked_iff_nerve
---
## Statement

For a sequence $S=(S_n)$ of subsets of a set $X$, the *nerve*
consists of the finite sets $F\subseteq\mathbb N$ for which
$\bigcap_{n\in F}S_n$ is nonempty. Include $\varnothing$ in the
nerve in any case.

A family $\mathcal R$ of finite subsets of $\mathbb N$ has *rank
at most $\beta$* if there are ordinal values $\rho(F)$ for all
finite $F\subseteq\mathbb N$, with root value
$\rho(\varnothing)\le\beta$ and $\rho(G)<\rho(F)$ whenever
$F\subsetneq G$ and $G\in\mathcal R$. Adding the empty set to a
family leaves this condition unchanged.

The array $S$ has [incidence rank](alpha-incidence-compact-rank.md)
at most $\beta$ if and only if its nerve has rank at most $\beta$.

## Proof

*The nerve gives occurrence ranks.* For $z\in S_n$ use the value
of $\{i\le n:z\in S_i\}$. These values decrease strictly through
the occurrences of $z$, are below $\rho(\varnothing)$ and have only
finitely many possibilities at a fixed $n$.

*Occurrence ranks give the nerve rank.* Fix occurrence ranks
$r(z,n)$. Give the empty set value $\beta$ and each nonempty set
outside the nerve value zero. At a nonempty face $F$ with largest
element $m$ and a point $z$ common to its rows, put
$$
v(F,z)=r(z,m)+|\{i<m:z\in S_i,\ i\notin F\}|.
$$
The addition is ordinal addition. Each missing earlier occurrence
contributes at least one step of strict decrease before the value
$r(z,m)$ is reached. Thus $v(F,z)<\beta$.

Let $\varnothing\ne F\subsetneq G$ be faces and take $z$ common
to the rows of $G$. If $\max G=m$, at least one missing occurrence
has been filled.
Otherwise put $n=\max G>m$. The rank $r(z,n)$ plus the number of
missing occurrences strictly between $m$ and $n$ is still strictly
below $r(z,m)$, by counting the strict decreases from $m$ to $n$.
The remaining missing occurrences for $G$ are among the missing
ones for $F$. Adding a fixed finite ordinal on the right preserves
strict inequalities, so in both cases $v(G,z)<v(F,z)$.

For each nonempty face $F$ there are only finitely many possible $v(F,z)$
because the first summand ranges over a finite set and the second
is at most $m$. Take their maximum as $\rho(F)$. It is below the
root value $\beta$. For faces $\varnothing\ne F\subsetneq G$,
choosing a point attaining the maximum for $G$ proves
$\rho(G)<\rho(F)$.
$\blacksquare$
