---
name: Hereditarily connected
aliases: []
role: secondary
cross_ids:
  pi-base: P000196
lean: TopologyByExample.HereditarilyConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding. The
    first equivalent form (the open sets form a chain) is proved by the second declaration.
  lean: [TopologyByExample.hereditarilyConnectedSpace_iff,
         TopologyByExample.hereditarilyConnectedSpace_iff_isChain_isOpen]
forms:
  adjective: hereditarily connected
  predicate: is hereditarily connected
  negation: is not hereditarily connected
  plural: are hereditarily connected
  plural_negation: are not hereditarily connected
---
## Definition

A space $X$ is **hereditarily connected** if every subset of $X$ is
[connected](connected.md): no subset $S \subseteq X$ is the union of two disjoint
nonempty sets open in $S$.

Equivalently, the open sets of $X$ form a chain: of any two open sets $U$ and $V$,
one contains the other. If neither does, pick $x \in U \setminus V$ and
$y \in V \setminus U$; then $\{x\} = \{x, y\} \cap U$ and $\{y\} = \{x, y\} \cap V$
are disjoint, nonempty and open in $\{x, y\}$, so $\{x, y\}$ is not connected.
Conversely, if the open sets form a chain and $S \subseteq U \cup V$ with $U$ and
$V$ open, $S \cap U \ne \emptyset$ and $S \cap V \ne \emptyset$, then $U \cap V$
is the smaller of $U$ and $V$, so it meets $S$; hence $S$ is not the union of two
disjoint nonempty sets open in $S$.

Equivalently, for any two points $x$ and $y$ of $X$, one lies in the closure of
the other. If the open sets form a chain and $x \notin \overline{\{y\}}$, there is
an open set $U$ containing $x$ but not $y$; every open set $V$ containing $y$ is
not contained in $U$, so contains $U$, and with it $x$; so
$y \in \overline{\{x\}}$. Conversely, if $U$ and $V$ are open with
$x \in U \setminus V$ and $y \in V \setminus U$, then $x \notin \overline{\{y\}}$
(as $U$ is a neighbourhood of $x$ missing $y$) and $y \notin \overline{\{x\}}$.

In particular every space with at most one point is hereditarily connected.

## Motivation

In a hereditarily connected space any two open sets are comparable under inclusion, so the topology is a chain. This is far stronger than [connectedness](connected.md): every hereditarily connected space is both [hyperconnected](../theorems/hereditarily-connected-implies-hyperconnected.md) and [ultraconnected](../theorems/hereditarily-connected-implies-ultraconnected.md), and none has a [cut point](../theorems/hereditarily-connected-implies-no-cut-point.md). The [Sierpiński space](../spaces/sierpinski-space/index.md) and the [right order topology on the reals](../spaces/right-order-reals/index.md) are examples. A [T₁](t1.md) example has at most one point.
