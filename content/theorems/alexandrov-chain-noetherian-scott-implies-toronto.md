---
name: Noetherian linear orders with the Scott topology are Toronto spaces
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, noetherian, scott]
conclusion: toronto
status: lean
lean: TopologyByExample.ChainSpace.torontoSpace_of_noetherian
---
## Statement

A [Noetherian](../properties/noetherian.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space with the [Scott topology](../properties/scott.md) is
[Toronto](../properties/toronto.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Let $A\subseteq X$ be nonempty. It is compact, so
finitely many of the open sets $\{y:y\ge a\}$ with $a\in A$ cover it, and the least of these
$a$ is the least element of $A$. Hence $X$ is well-ordered. By the Scott topology, [every
element other than a least one has an immediate
predecessor](alexandrov-chain-scott-iff-predecessors.md).

*Initial segments are finite.* Otherwise let $x$ be least such that $\{y:y\le x\}$ is infinite.
Then $x$ is not the least element of $X$, so it has an immediate predecessor $p$. The segment
of $p$ is finite, and that of $x$ has one more element, a contradiction.

*A linear order $L$ with finite initial segments $\{y:y\le x\}$ is finite or isomorphic to
$\mathbb{N}$.* The map sending $x$ to the number of elements less than $x$ is strictly
increasing. Its image is a subset of $\mathbb{N}$, and every infinite subset of $\mathbb{N}$ is
isomorphic to $\mathbb{N}$.

If $X$ is finite, its only subset of the same cardinality is $X$. If $X$ is infinite, every
infinite subset of $X$ also has finite initial segments, so it is isomorphic to $\mathbb{N}$
and hence to $X$. The subspace topology on a subset consists of its upper sets, so the
isomorphism is a homeomorphism. $\blacksquare$
