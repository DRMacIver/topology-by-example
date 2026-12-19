---
name: Countable tightness gives countable fan tightness in core-compact spaces
kind: implication
hypotheses: [core-compact, countable-tightness]
conclusion: countable-fan-tightness
status: lean
lean: TopologyByExample.CoreCompactSpace.fanTightness
references:
  - source: arhangelskii-bella-fan-tightness
    locator: Lemma 1
    note: The diagonal argument applies once core compactness supplies cluster points in prescribed open sets.
---
## Statement

Every [core-compact](../properties/core-compact.md) space of
[countable tightness](../properties/countable-tightness.md) has
[countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Let $x$ lie in the closure of every set $A_n$ for $n\in\mathbb N$.
Let $S$ consist of all cluster points of sequences $(a_n)$ with
$a_n\in A_n$ for every $n$.

We have $x\in\overline S$. Indeed, given an open neighbourhood $U$ of
$x$, choose an open neighbourhood $V$ of $x$ way below $U$. Choose
$a_n\in A_n\cap V$ for each $n$. If this sequence had no cluster
point in $U$, each point of $U$ would have an open neighbourhood
containing only finitely many terms. Finitely many such neighbourhoods
would cover $V$, which contains every term.

By countable tightness some countable $C\subseteq S$ satisfies
$x\in\overline C$. For each $y\in C$ choose a witnessing sequence
$(a_n^y)$, and choose an injection $e\colon C\to\mathbb N$. Put
$$B_n=\{a_n^y:y\in C,\ e(y)\le n\}.$$
Each $B_n$ is a finite subset of $A_n$. Their union contains a tail of
each chosen sequence, so its closure contains $C$ and hence $x$.
$\blacksquare$
