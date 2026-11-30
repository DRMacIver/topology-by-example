---
name: Fortissimo spaces
aliases: [fortissimo topology, 'one-point Lindelöfication of a discrete space']
parameters: "a set $X$"
conditions:
  - {id: uncountable, statement: "$X$ is uncountable", lean: Uncountable X, property: "~countable"}
lean:
  binders: "(X : Type u)"
  space: TopologyByExample.Fortissimo X
  module: TopologyByExample.Theorems.FortissimoSpaces
references:
  - {source: steen-seebach-2e, locator: "Example 25, p. 53", note: "on an uncountable set, as a topology on $X$ with a particular point"}
forms:
  subject: a fortissimo space
---
## Definition

Let $X$ be a set and let $p$ be a point not in $X$. The **fortissimo space** on $X \cup \{p\}$
has as open sets every subset of $X$ and every set $U \ni p$ whose complement is countable. These
sets form a topology: a union of open sets either lies in $X$ or contains a member $U \ni p$, and
then its complement lies in the countable complement of $U$; an intersection of two open sets
either lies in $X$ or contains $p$, and then its complement is the union of two countable sets.

So the points of $X$ are isolated, and the open neighbourhoods of $p$ are the sets containing $p$
with countable complement. The construction is that of the
[Fort spaces](../fort-spaces/index.md), with "countable" in place of "finite": the Fort space
adjoins to the discrete space $X$ a point whose neighbourhoods omit finitely many points, the
fortissimo space one whose neighbourhoods omit countably many.

## Description

Every set containing $p$ is closed, since its complement lies in $X$ and is open. So an open set
containing $p$ is clopen, and with the singletons of points of $X$ these clopen sets form a base:
the space is [zero-dimensional](values/zero-dimensional.md). A set not containing $p$ is closed
exactly when it is countable. A member of an open cover containing $p$ leaves out only countably
many points, so the space is [Lindelöf](values/lindelof.md). By contrast, an infinite set of
points of $X$ contains a countably infinite one, which is
[closed and discrete](results/countable-closed-discrete.md); so the space is
[anticompact](values/anticompact.md): its [compact sets are its finite sets](results/compact-iff-finite.md),
and a [sequence converges only if it is eventually constant](results/convergent-sequences.md).

If $X$ is countable, every subset of the space is countable, and the space is
[discrete](results/countable-discrete.md). The interest lies in uncountable sets. Then $p$ is not
isolated, since the complement of $\{p\}$ is $X$, and the space is
[almost discrete](values/almost-discrete.md), with $p$ its only point that is not isolated. Every
neighbourhood of $p$ is uncountable, yet no sequence of other points converges to $p$, so $p$
lies in the closure of $X$ without being the limit of a sequence in $X$. The space is
[not extremally disconnected](values/not-extremally-disconnected.md): splitting $X$ into two
uncountable sets, the closure of one of them is that set together with $p$, which is not open.

The fortissimo space on an uncountable set and the [uncountable Fort space](../fort-spaces/index.md)
are both almost discrete and zero-dimensional, with uncountably many isolated points. The Fort space
is [compact](../fort-spaces/values/compact.md), and
[every injective sequence converges to its point at infinity](../fort-spaces/results/injective-sequences-converge.md);
the fortissimo space is only Lindelöf, and no sequence converges to $p$ unless it is eventually
equal to $p$.
