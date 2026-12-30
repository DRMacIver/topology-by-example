---
name: A sequence converging to every point of a prescribed countable set
kind: general
concerns: {properties: [hyperconnected, countable-pi-character]}
status: lean
lean: TopologyByExample.CountablePiCharacter.exists_common_limit_sequence
---
## Statement

Let $X$ be [hyperconnected](../properties/hyperconnected.md) with
[countable $\pi$-character](../properties/countable-pi-character.md).
For every nonempty countable subset $S$ of $X$, there is one sequence
in $X$ converging to every point of $S$.

## Proof

For each $x\in S$, take a countable local $\pi$-base at $x$.
List the union of these families as $B_1,B_2,\ldots$, allowing
repetitions. Hyperconnectedness makes each finite intersection
$B_1\cap\cdots\cap B_n$ nonempty, so choose a point $u_n$ in it.

Every neighbourhood of any $x\in S$ contains some $B_i$. It therefore
contains $u_n$ for every $n\ge i$, giving the required convergence. $\blacksquare$
