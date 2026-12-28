---
name: 'A Bernstein set with a controlling group'
order: 21
status: lean
lean: TopologyByExample.VerticalBernstein.complete_exists
axioms: [ch]
---
## Statement

Assume [CH](../../../axioms/ch.md). There is a *complete triple*
$(P,Q,G)$ as follows. The group $G$ is [admissible](../index.md)
and $P,Q$ are disjoint $G$-invariant sets satisfying these requirements.

1. Both sets meet every uncountable closed subset of $V$.
2. For countable dense subsets $D,E$ of $V$ disjoint from $Q$,
   some $g\in G$ sends $D$ onto $E$.
3. For $x,y\in H\setminus Q$, some vertical $g\in G$ sends $x$ to $y$.
4. For each closed relation $R\subseteq V^2$, consider pairs $(x,y)\in R$
   with $x,y\in H$ for which both the vertical section at $x$ and
   the horizontal section at $y$ are singletons. Either one such
   pair has $x\in P$ and $y\in Q$, or there are a countable subgroup
   $G_0\le G$ and a countable $K\subseteq V$ such that every such
   pair satisfies
   $$
     x\in Q\quad\text{or}\quad y\in K\quad\text{or}\quad y\in G_0x.
   $$

In particular $P$ is Bernstein.

## Proof

There are at most continuum many requirements since the spaces are
second countable and countable sequences of points have at most
continuum many codes. Process them over $\omega_1$, starting with
empty sets and the trivial group. Enlarge all three entries
monotonically, keeping them countable before the final union.

For an uncountable closed set take two points outside $P\cup Q$
with disjoint orbits. This is possible since each orbit is countable.
Put one orbit in each set.

For a dense pair or a point pair, skip it if it meets $Q$. Otherwise
add the points and their orbits to $P$ and adjoin a motion for the
[dense sets](matches.md) or the [two points](pair.md).
Enlarge each set to its union of orbits under the new group. These
unions are disjoint since the enlarged group sends no point of the
first set into the second.

For the fourth requirement look for a pair as specified with
$x\notin Q$ and $y\notin P\cup Gx$. If one exists, add the orbit
of $x$ to $P$ and that of $y$ to $Q$. Otherwise use the present
$G$ and $P$ for $G_0$ and $K$.

At limits take unions. Each individual requirement persists under
enlargement, and membership of a motion and a point is witnessed
together at some stage. Hence the unions are invariant under the
union group, which remains admissible. The first requirement gives
the Bernstein property for $P$ since $Q$ misses $P$. $\blacksquare$
