---
name: Countable weakly first countable Hausdorff spaces have a countable k-network
kind: implication
hypotheses: [countable, t2, weakly-first-countable]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.countableKNetwork_of_countable_weak
---
## Statement

Every [countable](../properties/countable.md)
[weakly first countable](../properties/weakly-first-countable.md)
[Hausdorff](../properties/t2.md) space has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Let $B_n(x)$ be the weak base sets. Each $B_n(x)$ eventually contains
every sequence converging to $x$. Otherwise pass to a subsequence
lying entirely outside $B_n(x)$, with range $A$. Then $A\cup\{x\}$
is compact and hence closed. Its complement is an open neighbourhood
of every point outside $A$ other than $x$, and $B_n(x)$ misses $A$.
So the weak base criterion makes $X\setminus A$ open, contradicting
convergence to $x$.

A compact subspace $K$ is countable and Hausdorff, hence second
countable. For $x\in K$ the trace of $B_n(x)$ on $K$ must be a
neighbourhood of $x$ in $K$, since otherwise a sequence in $K$ outside
this trace would converge to $x$.

Given an open set $U$ containing $K$, choose for each $x\in K$ a weak
base set inside $U$. The interiors of their traces in $K$ have a
finite subcover. The corresponding weak base sets cover $K$ inside
$U$, so this countable family is a $k$-network. $\blacksquare$
