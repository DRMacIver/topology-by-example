---
name: A Δ-system of countable sets at the second uncountable cardinal
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenSymmetry.countable_delta_system
---
## Statement

Let $M$ be a transitive model of ZFC satisfying the continuum hypothesis.
In $M$, let $(S_i)_{i<\omega_2}$ be a sequence of countable subsets
of $\omega_2$. There are a countable set $R\subseteq\omega_2$ and a
set $J\subseteq\omega_2$ of cardinality $\aleph_2$ such that
$$
S_i\cap S_j=R\qquad(i,j\in J,\ i\ne j).
$$
Such a family is called a *$\Delta$-system* with root $R$. Both the
witnesses and the cardinalities are taken in $M$.

## Proof

Work in $M$. First find a countable $R$ such that for every
$\beta<\omega_2$ some $i>\beta$ satisfies
$$
R\subseteq S_i,\qquad S_i\cap\beta\subseteq R.
$$
If this fails, assign to each countable $R\subseteq\omega_2$ a bound
$b(R)<\omega_2$ witnessing failure.

Construct a strictly increasing sequence $(a_\xi)_{\xi<\omega_1}$ in
$\omega_2$, making each term larger than $b(R)$ whenever $R$ is a
countable subset of an earlier term. Each earlier term has cardinality
at most $\aleph_1$, hence has at most
$\aleph_1^{\aleph_0}=(2^{\aleph_0})^{\aleph_0}=\aleph_1$
countable subsets. Regularity of $\omega_2$ therefore permits each
choice and gives $\delta=\sup_{\xi<\omega_1}a_\xi<\omega_2$.

Take $R=S_\delta\cap\delta$. Regularity of $\omega_1$ puts this
countable set inside a single $a_\xi$, so $b(R)<\delta$. Now $i=\delta$
meets both requirements for $\beta=b(R)$, a contradiction.

With $R$ fixed, choose $\omega_2$ indices recursively. At each step
choose $\beta<\omega_2$ above all previous indices and all the elements
of their sets. This is possible by regularity again. Choose $i$ for
this $\beta$. Its set contains $R$ and intersects the preceding sets
only in $R$. $\blacksquare$
