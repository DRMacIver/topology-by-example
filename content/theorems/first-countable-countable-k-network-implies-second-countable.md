---
name: First countable spaces with a countable $k$-network are second countable
kind: implication
hypotheses: [first-countable, countable-k-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.CountableKNetwork.secondCountable_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md) space with a
[countable $k$-network](../properties/countable-k-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Take the interiors of all finite unions of network members. This is a
countable family of open sets.

Let $x\in U$ with $U$ open. List all finite unions of network members
contained in $U$ as $A_0,A_1,\ldots$, allowing repetitions and including
the empty union. Choose a decreasing neighbourhood base $(V_n)$ at $x$
inside $U$. If none of the $A_n$ is a neighbourhood of $x$, we can
choose $x_n\in V_n\setminus A_n$ for each $n$.

Then $x_n\to x$, so the sequence together with its limit forms a compact
subset of $U$. By the $k$-network property, some $A_m$ contains this
compact set, contradicting $x_m\notin A_m$. Thus $x$ lies in the
interior of some $A_m$ contained in $U$. $\blacksquare$
