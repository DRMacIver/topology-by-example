---
name: 'Finite deletions for rows with countably many path labels'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [countable-power]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.thin
---
## Statement

Let $Z=2^{\mathbb N}$ be [Cantor space](../spaces/cantor-set/index.md).
Suppose $S\subseteq Z$ has the following property. For every family
$\mathcal J$ of subsets of $Z^{\mathbb N}$ containing $\varnothing$,
closed under subsets and countable unions and omitting $Z^{\mathbb N}$,
some tuple $z$ has all its [boxes $B_n(z)$](transversal-uncountable-boxes.md)
outside $\mathcal J$.

Let $\lambda:Y\to Z^{\mathbb N}$ label the points of a set $Y$.
Fix sets $T_n\subseteq Y$ and $L_{i,w}\subseteq Y$ for $n,i\in\mathbb N$
and $w\in Z$. Assume $L_{i,w}=Y$ whenever $w\in S$.
A set $A\subseteq Y$ *passes the tests* if both conditions hold.

* $A\setminus T_n$ is finite for every $n$.
* For each $i,w$ there is a depth $m$ such that every $y\in A$
  with $\lambda_i(y)\restriction m=w\restriction m$ belongs
  to $L_{i,w}$.

Let $(R_r)_{r\in\mathbb N}$ be sets passing the tests. They may be
finite and may overlap or repeat. Call a set *large* if it has
infinite intersection with $R_r$ for infinitely many indices $r$.

If no large set passes the tests, there are $R'_r\subseteq R_r$
with $R_r\setminus R'_r$ finite for each $r$ such that every set
passing the tests meets $R'_r$ for only finitely many indices $r$.

## Proof

We seek a countable family $\mathcal F$ of subsets of $Y$, none
large, with the following property. If $(y_j)$ lies in a set
passing the tests and the labels $\lambda(y_j)$ converge, then
one $F\in\mathcal F$ contains all sufficiently late $y_j$.

*Limits of labels.* Put $P\subseteq Z^{\mathbb N}$ in $\mathcal J$
if such a family exists for sequences whose labels converge to
points of $P$. The empty family works for $P=\varnothing$.
The same family works for every subset of $P$, and for a countable
union we can take the union of the corresponding families.

Suppose $Z^{\mathbb N}\notin\mathcal J$. Choose $z$ with
$B_n(z)\notin\mathcal J$ for every $n$. Put
$$
 D_n=\{y\in Y:\text{ for every }i<n,\quad
  \lambda_i(y)\restriction n=z_i\restriction n
  \text{ and }y\in L_{i,z_i}\}.
$$
Each $D_n$ is large. Indeed, take a set $A$ passing the tests
and a sequence $(y_j)$ in $A$ with $\lambda(y_j)\to w\in B_n(z)$.
For each $i<n$ the prefixes of length $n$ eventually agree with
$w_i\restriction n=z_i\restriction n$. If $z_i\in S$, membership
in $L_{i,z_i}$ is automatic. Otherwise $w_i=z_i$, and eventually
the labels agree with $z_i$ up to the depth supplied by the test
for $A$ at $i,z_i$. Hence $y_j\in D_n$ eventually, since only
finitely many coordinates occur. If $D_n$ were not large, the
one set $D_n$ would put $B_n(z)$ in $\mathcal J$.

*Constructing a large set.* For each $n$ choose $r_n>n$ with
$R_{r_n}\cap D_n$ infinite. Then
$$
 A_n=R_{r_n}\cap D_n\cap\bigcap_{m\le n}T_m
$$
is still infinite, since the last intersection discards only
finitely many points. Since the indices $r_n$ are unbounded,
$A=\bigcup_n A_n$ is large.

For each $m$ only the first $m$ sets $A_n$ can contribute points
outside $T_m$, and each contributes only finitely many. Fix $i,w$.
If $w=z_i$, then $A_n\subseteq L_{i,w}$ for $n>i$. If $w\ne z_i$,
choose a bit $b$ where they differ. For $n>\max(i,b)$ no point of
$A_n$ has its $i$th label agreeing with $w$ through bit $b$.
In either case the test at $i,w$ holds on all sufficiently late
$A_n$ at one depth. Increase that depth to cover the finitely many
earlier sets, each of which lies in a row passing the tests.
This proves that $A$ passes the tests, a contradiction.

*Making the deletions.* We have proved $Z^{\mathbb N}\in\mathcal J$.
Give the members $F$ of a witnessing family distinct numbers
$e(F)\in\mathbb N$. As in the [trimming lemma](transversal-trimming.md),
delete from $R_r$ every finite intersection $R_r\cap F$ with
$e(F)\le r$. This leaves a cofinite subset $R'_r$. For each $F$,
only finitely many $R_r\cap F$ are infinite, so all sufficiently
late $R'_r$ miss $F$.

If a set passing the tests met infinitely many $R'_r$, choose hits
at strictly increasing indices. Their labels have a convergent
subsequence since $Z^{\mathbb N}$ is
[homeomorphic to Cantor space](../spaces/cantor-set/results/homeomorphic-to-countable-power.md)
and hence compact metrizable. The corresponding hits must lie
eventually in a single $F$, contradicting the deletions.
$\blacksquare$
