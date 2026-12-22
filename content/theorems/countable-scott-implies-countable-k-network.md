---
name: Countable Scott spaces have a countable k-network
kind: implication
hypotheses: [countable, scott]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.countableKNetwork_of_countable_scott
---
## Statement

Every [countable](../properties/countable.md) space with the
[Scott topology](../properties/scott.md) has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Take the principal upper sets for the specialisation preorder. We prove
more generally that a countable family of principal upper sets which
refines every open set pointwise is a $k$-network.

Suppose some compact $K\subseteq U$ with $U$ open cannot be covered
inside $U$ by finitely many members of this family. List the members
contained in $U$ as $\uparrow u_0,\uparrow u_1,\ldots$. For each $n$
choose $x_n\in K$ outside the first $n+1$ members. Consequently each
$d\in U$ lies below only finitely many $x_n$, since $u_i\le d$ for
some $i$.

For each $m$, put
$$
V_m=U\setminus\bigcup_{n\ge m}\downarrow x_n.
$$
These are upper sets. Suppose a nonempty directed set $D$ has a least
upper bound in $V_m$. Since $U$ is open, choose $d\in D\cap U$.
For each of the finitely many $n\ge m$ with $d\le x_n$, some member
of $D$ lies outside $\downarrow x_n$, as $x_n$ is not an upper bound
of $D$. A common upper bound in $D$ of these members and $d$ lies in
$V_m$. This proves Scott openness.

The $V_m$ form an increasing open cover of $U$, so one of them must
contain $K$. This contradicts $x_m\in K\setminus V_m$. $\blacksquare$
