---
name: The tower compactum
aliases: ["Todorčević's nonseparable ccc compactum of size continuum"]
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TodorcevicPairs.Tower.Space
  module: TopologyByExample.Spaces.TodorcevicPairs.TowerInvariants
forms:
  subject: the tower compactum
references:
- {source: todorcevic-1989-partition, locator: "Theorem 7.3, pp. 59–60", note: "Existence of a nonseparable compact space of size continuum satisfying the countable chain condition."}
---
## Definition

Fix a tower $(T_i)_{i<\mathfrak t}$ of minimum length. These are infinite
subsets of $\mathbb N$ with $T_j\setminus T_i$ finite and
$T_i\setminus T_j$ infinite for $i<j$. No infinite subset of $\mathbb N$
is almost contained in them all.

Identify points of the Cantor cube $\{0,1\}^{\mathfrak t}$ with their
supports $S\subseteq\mathfrak t$. The **tower compactum** $X$ consists
of those supports satisfying the following condition for every
$n,k\in\mathbb N$. If at least $n+2$ different traces
$T_i\cap[0,k)$ occur for $i\in S$, then some $m\in[n,k]$ belongs to
every $T_i$ with $i\in S$. Give $X$ the subspace topology.

## Description

The condition can be tested on finite subsets of a support, making
$X$ [compact](compact.md). It also lets us [classify nonempty basic open sets](countable-chain-condition.md)
into countably many families within each of which any two sets meet.
Yet [every support is bounded](results/bounded.md) in $\mathfrak t$,
so the space is [nonseparable](separable.md).

The [cardinality](results/cardinality.md) is $\mathfrak c$.
The [density](results/density.md), [weight](results/weight.md),
[character](results/character.md) and [pseudocharacter](results/pseudocharacter.md)
are all $\mathfrak t$.
