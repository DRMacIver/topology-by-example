---
name: The Scott topology on a linear order with its upper sets as open sets
kind: general
concerns:
  properties: [scott, alexandrov, hereditarily-connected]
status: lean
lean: TopologyByExample.ChainSpace.scottTopologySpace_iff
---
## Statement

Let $X$ be a linearly ordered set, with its upper sets as open sets. Then $X$ has the [Scott
topology](../properties/scott.md) if and only if every element of $X$ other than a least one
has an immediate predecessor.

## Proof

The specialisation order of $X$ is the given order.

*If $X$ has the Scott topology.* Suppose that $x$ is not a least element and has no immediate
predecessor. Then $D=\{y:y<x\}$ is nonempty and directed, and its least upper bound is $x$: an
upper bound $u<x$ would be an immediate predecessor of $x$. The upper set $\{y:y\ge x\}$ is
open, contains $x$ and misses $D$, so it is not Scott-open, a contradiction.

*If immediate predecessors exist.* A Scott-open set is an upper set, hence open. Conversely,
let $U$ be an upper set and let $D$ be a nonempty set with least upper bound $s\in U$. If
$s\notin D$, then every element of $D$ is less than $s$, so $s$ is not a least element. Its
immediate predecessor is then a smaller upper bound of $D$, a contradiction. Hence
$s\in D\cap U$, and $U$ is Scott-open. $\blacksquare$
