---
name: "Excluded point topology on a countable set"
aliases: [finite excluded point topology, countable excluded point topology, excluded point topology on a three-point set]
family: excluded-point-topologies
hypothesis: [countable, nontrivial]
hypothesis_phrase: "$X$ is countable and has at least two points"
order: 1
witness: {X: "Bool"}
example: "the two-point set $\\{0, 1\\}$ as ordinary points, giving a three-point space"
cross_ids:
  steen-seebach: [13, 14]
  pi-base: [S000011, S000012]
construction: base
forms:
  subject: the excluded point topology on a countable set
---
## Definition

The excluded point topology on $X \cup \{p\}$ with $X$ countable, finite or infinite,
and with at least two points: the open sets are the whole space and the sets not
containing $p$. The smallest example has two ordinary points, $0$ and $1$, and its open
sets are $\emptyset$, $\{0\}$, $\{1\}$, $\{0, 1\}$ and $\{0, 1, p\}$. The natural
numbers with $0$ as the excluded point give a countably infinite example.

## Description

Finite or countably infinite, the space is
[countable](../../families/excluded-point-topologies/values/countable.md) and each point has a smallest open
neighbourhood, so it is
[second countable](../../theorems/countable-first-countable-implies-second-countable.md): every open set is the union of the smallest
open neighbourhoods of its points. It is
[compact](../../families/excluded-point-topologies/values/compact.md), and
[semiregular](../../families/excluded-point-topologies/values/semiregular.md) since $X$
has at least two points, but not regular. When $X$ is infinite, the compact space contains an
infinite subspace, $X$ itself, that is open and discrete.
