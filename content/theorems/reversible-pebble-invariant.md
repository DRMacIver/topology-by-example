---
name: A finite invariant for reversible pebble moves
kind: general
status: lean
lean: TopologyByExample.Gate.PebbleFamily.detector
---
## Statement

Let $\mathcal K$ be a family of finite subsets of $\mathbb N$, closed
under taking subsets and with no infinite strictly increasing chain.
Fix a function $B:\mathbb N\to\mathbb N$. Think of a set $A\in\mathcal K$
as the positions of pebbles. A *move* adds or removes a pebble at $q$
when there is a pebble at some $r$ with $q<r\le B(q)$, keeping both
positions in $\mathcal K$.

For each $i$ there is a function $g$ from finite subsets of $\mathbb N$
to $\{0,1\}$ with the following properties.

* $g(\varnothing)=0$, and $g(A)=1$ whenever $A\in\mathcal K$ contains $i$.
* Every move preserves $g$.
* There is an $N$ such that $g(A)$ depends only on $A\cap[0,N)$.

## Proof

Call a function satisfying the last two conditions and
$g(\varnothing)=0$ an *invariant*. Say that it *detects* $S$ if it is
one on every position containing $S$. The maximum of a finite family
of invariants is an invariant, taking the empty maximum to be zero.

For $P\in\mathcal K$ let $\mathcal K_P$ consist of the finite sets $A$
whose elements are strictly larger than every element of $P$ and
for which $P\cup A\in\mathcal K$. Each $\mathcal K_P$ is hereditary,
meaning that it is closed under taking subsets. If the assertion
fails, choose $P$ maximal such that some singleton has no detector in
$\mathcal K_P$. This is possible since $\mathcal K_\varnothing=\mathcal K$
and there are no infinite strictly increasing chains. The empty family
satisfies the assertion with the constant zero function.

In $\mathcal K_P$ choose a maximal nonempty set $S$ having no detector.
Any set absent from the family is detected by the constant zero function,
so $S\in\mathcal K_P$. Write $m=\max S$.

*An invariant taking value one at $S$.* In $\mathcal K_{P\cup\{m\}}$
every singleton has a detector by the choice of $P$. Take the maximum
$u$ of detectors of the singletons $\{r\}$ with $m<r\le B(m)$.
Define $h(A)=1$ exactly when
$$
m\in A\quad\text{and}\quad u(A\cap(m,\infty))=0.
$$
This depends on finitely many indices, vanishes at the empty set and
takes value one at $S$. A move below $m$ leaves both tests unchanged.
For a move above $m$ with $m$ occupied, the tails are related by the
same move in $\mathcal K_{P\cup\{m\}}$. When $m$ is unoccupied the
value is zero throughout such a move. Finally, a move at $m$ requires
a witness $r$ detected by $u$ on the tail, so $h$ is zero on both sides.

*A detector for $S$.* Choose $N$ such that $h$ depends only on indices
below $N$. By maximality of $S$ each $S\cup\{q\}$ with $q<N$ and
$q\notin S$ has a detector in $\mathcal K_P$. Take the maximum of these
detectors and $h$. Every position containing $S$ either contains one of
these larger sets or agrees with $S$ below $N$. The maximum therefore
detects $S$, a contradiction. $\blacksquare$
