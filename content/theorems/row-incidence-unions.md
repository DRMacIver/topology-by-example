---
name: Binary unions in row incidence spaces
kind: general
concerns:
  properties: [hyperconnected, coherent]
status: lean
lean: TopologyByExample.RowIncidence.Family.union_properties
---
## Statement

If the tests of a [row incidence space](row-incidence-spaces.md)
are closed under binary unions, the space is
[hyperconnected](../properties/hyperconnected.md) and
[coherent](../properties/coherent.md).

## Proof

*Joins.* Write $\rho(t)=t$ for a test and $\rho(d_i)=R_i$ for a foot.
The least upper bound of $x,y$ in the specialisation order is
$$
x\vee y=
\begin{cases}
d_i & x=y=d_i,\\
\rho(x)\cup\rho(y) & \text{otherwise}.
\end{cases}
$$
Indeed in the second case any common upper bound must be a test,
and hence must contain this union. As open sets are upper sets,
the join of points in two nonempty open sets belongs to both.
This proves hyperconnectedness.

*Continuity of the join.* For any finite $F\subseteq I\times D$,
the condition $F\subseteq\rho(x)$ is open in $x$. At tests use
$\uparrow F$. At a foot $d_i$ satisfying the condition, write
$F=\{i\}\times A$ and use $B(i,A)$.

At a pair $(d_i,d_i)$, any open neighbourhood $U$ of the join gives
a neighbourhood $U\times U$ mapped into $U$. At any other pair,
take neighbourhoods on which the two coordinates cannot be the same
foot. This is possible since the tests form an open subspace, and
$B(i,\varnothing)$ contains no foot other than $d_i$. For each
finite $F\subseteq\rho(x)\cup\rho(y)$ require that the first coordinate
still satisfy $F\cap\rho(x)$ and the second still satisfy
$F\cap\rho(y)$. These are open conditions by the preceding paragraph
and ensure that the join stays in $\uparrow F$.

*Coherence.* For compact saturated sets $K,L$ we have
$$
K\cap L=\{x\vee y:x\in K,\ y\in L\}.
$$
The inclusion from right to left holds since saturated sets are upper
sets, and the other inclusion follows from $x\vee x=x$. Thus $K\cap L$
is a continuous image of $K\times L$ and is compact. $\blacksquare$
