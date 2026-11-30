---
name: A lower set topology in which every sequence is bounded above is sequentially compact
kind: general
status: lean
lean: Topology.IsLowerSet.seqCompactSpace_of_bddAbove
concerns:
  properties: [sequentially-compact]
---
## Statement

Let $P$ be a set with a *preorder* $\le$ (a reflexive and transitive relation),
with the topology whose open sets are exactly the *lower sets*: the sets $L$ such
that $a \in L$ and $b \le a$ imply $b \in L$.
Suppose that for every sequence $(x_n)$ in $P$ there is an $a \in P$ with $x_n \le a$ for every $n$. Then $P$ is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence and $a$ an upper bound of its terms. Every open set
containing $a$ is a lower set, so it contains every $x_n$. So $(x_n)$ converges to
$a$. $\blacksquare$
