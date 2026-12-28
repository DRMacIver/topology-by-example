---
name: Weak first countability from a finite family of open sets
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.RadialMore.weak_of_finite_family
---
## Statement

Let $\mathcal F$ be a finite family of open sets in $X$ such
that whenever $x\in U$ and $U$ is open, some $V\in\mathcal F$
contains $x$ and has $V\setminus U$ finite. Then $X$ is
[weakly first countable](../properties/weakly-first-countable.md).

## Proof

Write $W_x$ for the intersection of all members of $\mathcal F$
containing $x$. It is an open neighbourhood of $x$ with
$W_x\setminus U$ finite for every open neighbourhood $U$ of $x$.
The finitely many values of $W_x$ partition $X$ into classes $A$
of points with the same $W_x$. Each $W_x$ is a union of classes,
since $y\in W_x$ implies $W_y\subseteq W_x$.

**Tests on a class.** For each $x\in X$ construct decreasing sets
$T_A(x,n)\subseteq A$ with empty intersection. We require that
$A\setminus U$ be finite whenever

- $U$ contains $T_A(x,n)$ for some $x,n$, and
- for every $y\in U\cap A$ there is an $m$ with
  $T_A(y,m)\subseteq U$.

Use empty sets for finite $A$. Otherwise well-order $A$. Consider
the proper initial segments $\{y:y<a\}$ and $A$ itself. For each
such segment $I$ admitting a strictly increasing cofinal sequence
$(b_n)$ choose one and put $S_I(n)=\{y\in I:y>b_n\}$. For all
other segments put $S_I(n)=\varnothing$. Each sequence of sets
decreases to the empty set. Every infinite subset of $A$ meets
all $S_I(n)$ for some $I$, by taking a strictly increasing
sequence from the subset and the initial segment it generates.

Label the points $y\in A$ bijectively by pairs $(k_y,I_y)$,
with $k_y\in\mathbb N$ and $I_y$ one of these initial segments.
This is possible since there are $|A|$ such pairs. For $x\in X$
take $T_A(x,n)$ to consist of all $y\in A$ with $k_y\ge n$,
together with $S_{I_x}(n)$ if $x\in A$. The sets decrease to the
empty set. Under the first condition, $U\cap A$ contains a point
with each segment label $I$. The second condition then gives
some $S_I(m)\subseteq U$ for every $I$. Consequently $A\setminus U$
is finite.

**The weak base.** Let $K_x$ be the intersection of all open
neighbourhoods of $x$. Take
$$
B(x,n)=K_x\cup\bigcup_{A\subseteq W_x}T_A(x,n),
$$
where the union ranges over classes. These sets contain $x$ and
decrease with $n$. Each open neighbourhood $U$ of $x$ contains
$B(x,n)$ eventually, since the finitely many sequences of tests
eventually avoid the finite set $W_x\setminus U$.

Conversely suppose that for each $x\in U$ some $B(x,n)$ lies in $U$.
Fix $x\in U$. For each class $A\subseteq W_x$, both conditions
on the tests hold, since $A\subseteq W_y$ for every $y\in A$.
Thus $W_x\setminus U$ is finite. Each of its points lies outside
$K_x$, so some neighbourhood of $x$ omits it. Intersecting finitely
many such neighbourhoods with $W_x$ gives a neighbourhood of $x$
contained in $U$. This proves openness. $\blacksquare$
