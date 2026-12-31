---
name: 'Coding a discrete set of sequential limits by a $Q$-set'
kind: general
concerns:
  properties: [completely-normal, t1, countable-spread]
status: lean
lean: TopologyByExample.Alpha.codes_of_discrete_limits
---
## Statement

Let $C$ be a countable subset of a
[completely normal](../properties/completely-normal.md)
[$T_1$](../properties/t1.md) space. Suppose each point of
$\overline C$ is the limit of a sequence from $C$. For every discrete
subspace $D$ of $\overline C$ there is an injection of $D$ into Cantor
space whose image is a [$Q$-set](../axioms/uncountable-q-set.md).

## Proof

For each $d\in D$ choose a sequence $(u_d(n))_n$ in $C$ converging to
$d$. Fix an injection $f:C\to\mathbb N$. Identify
$2^{\mathbb N\times\mathbb N}$ with Cantor space by enumerating the
pairs of natural numbers. Encode $d$ by the characteristic function
$r_d$ of the graph of $n\mapsto f(u_d(n))$. These codes are distinct
because limits are unique. Put $T=\{r_d:d\in D\}$.

Take any $A\subseteq D$. Neither $A$ nor $D\setminus A$ meets the
closure of the other, by discreteness. Complete normality gives
disjoint open sets $U,V$ containing $A,D\setminus A$ respectively.
For $n\in\mathbb N$ put
$$
G_n=\bigcup_{z\in C\cap U}\{r\in T:r(n,f(z))=1\}.
$$
This is relatively open in $T$. If $d\in A$ then $r_d$ belongs to
all sufficiently late $G_n$. If $d\notin A$ then $u_d(n)$ eventually
lies in $V$, so $r_d$ belongs to only finitely many $G_n$. Thus
$$
\{r_d:d\in A\}=\bigcap_k\bigcup_{n\ge k}G_n
$$
is a relative $G_\delta$. $\blacksquare$
