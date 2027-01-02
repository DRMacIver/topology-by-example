---
name: 'Localising small families of old functions in a ccc extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.localizes_of_ccc
---
## Statement

Let $M$ be a countable transitive model of ZFC satisfying
[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
for partial orders of size at most $\aleph_1$. Let $N=M[G]$ be a
[generic extension](../glossary/forcing.md) by a forcing poset
satisfying the countable chain condition in $M$.

Suppose $A\in N$ is a family of at most $\aleph_1$ functions
$\mathbb N\to\mathbb N$ in the sense of $N$, and every member of
$A$ belongs to $M$. Then there is a *slalom* $T$ in $M$,
a sequence of sets $T(n)\subseteq\mathbb N$ of size at most $n+1$,
such that for every $f\in A$,
$$
 f(n)\in T(n)\qquad\text{for all sufficiently large }n.
$$

## Proof

*Covering the family.* If $A$ is empty, take $T(n)=\emptyset$
for every $n$. Otherwise, since the countable chain condition
preserves $\omega_1$, in $N$ we can enumerate $A$ with
repetitions in length $\omega_1$. Take a name for this enumeration
and a condition in $G$ forcing that its values belong to the ground
set of functions $\mathbb N\to\mathbb N$.

In $M$, for each index take a maximal antichain below that condition
deciding the value there. It is countable, so the set $C$ of all
values decided by these antichains has size at most $\aleph_1$ in
$M$. Since $G$ meets each antichain, $A\subseteq C$.

*Constructing the slalom.* Work in $M$. Use conditions $(s,F)$,
where $s$ is a finite sequence of length $\ell$ with
$s(n)\subseteq\mathbb N$ and $|s(n)|\le n+1$, and $F\subseteq C$
is finite with $2|F|\le\ell$. An extension lengthens $s$ and
enlarges $F$, allowing equality, and must include the values of
all functions in the old $F$ at every new position of the sequence.

There are at most $\aleph_1$ conditions. Two conditions with the
same sequence $s$ are compatible. The union $H$ of their finite
sets has size at most $\ell$, so we may extend $s$ to length
$\max(\ell,2|H|)$, using $\{f(n)\mid f\in H\}$ at new positions,
and take $H$ as the finite set. There are only countably many
possible $s$, proving the countable chain condition.

Reaching any prescribed length is dense by filling new positions
with the values of the current $F$. Putting any given $f\in C$
into $F$ is also dense, since we can first increase the length to
at least $2(|F|+1)$. Apply Martin’s axiom to these at most $\aleph_1$
dense sets. The sequences in the resulting filter agree on overlaps
and their union gives a slalom $T$. Once a condition in the filter
includes $f$ in its finite set, common extensions with arbitrarily
long conditions put $f(n)$ in $T(n)$ at every subsequent position.

The width bounds and the eventual containment of each old function
in $C$ persist in $N$, since the two models have the same natural
numbers. Thus $T$ works for $A$.
$\blacksquare$
