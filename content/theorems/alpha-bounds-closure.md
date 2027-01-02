---
name: 'A repeated list can be chosen closed under countable sections'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.ExactIn.robust
---
## Statement

Let $M$ be a transitive model of ZFC and put $\kappa=\omega_2^M$.
For an array of values $e_i(j)$ indexed by $i<\kappa$ and $j<\omega$
write $L_i=\{e_i(j):j<\omega\}$. Assume that every sequence
$u:\omega\to\kappa$ in $M$ occurs as $e_i$ at
[arbitrarily large indices](alpha-bounds-lists.md) below $\kappa$.

Then $e$ has the following *closure property in $M$*. Consider any
relation $R$ between
$$
 X=\omega\times[\kappa]^{<\omega}\quad\text{and}\quad\kappa
$$
definable in $M$ with parameters, where $[\kappa]^{<\omega}$ denotes
the finite subsets of $\kappa$. Write $R(n,A)$ for the section
$\{s<\kappa:((n,A),s)\in R\}$. If each section is countable in
$M$, there is an $i<\kappa$ such that
$$
 L_i\in M,\qquad \omega\subseteq L_i\subseteq\kappa,\qquad i\notin L_i,
$$
and $R(n,A)\subseteq L_i$ whenever $n<\omega$ and $A$ is a finite
subset of $L_i$.

## Proof

The restriction of the defining formula to $X\times\kappa$ gives
a set in $M$. Work in $M$ and close the natural numbers under
its sections. Put $B_0=\omega$ and
$$
 B_{r+1}=B_r\cup
 \bigcup_{n<\omega,\ A\in[B_r]^{<\omega}} R(n,A).
$$
If $B_r$ is countable, it has only countably many finite subsets.
Thus $B_{r+1}$ is countable, and so is $B=\bigcup_{r<\omega}B_r$.
Each finite $A\subseteq B$ is contained in some $B_r$ by
monotonicity. Hence $R(n,A)\subseteq B_{r+1}\subseteq B$.

Take an enumeration $u:\omega\to B$ onto $B$ in $M$. The set $B$
is bounded below $\kappa$ since a countable union of ordinals of
size at most $\aleph_1$ still has size at most $\aleph_1$ in $M$.
Choose an occurrence $i$ of $u$ above this bound. Then $L_i=B$ and
$i\notin L_i$, as required. $\blacksquare$
