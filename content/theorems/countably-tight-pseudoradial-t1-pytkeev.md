---
name: The Pytkeev property in countably tight pseudoradial T₁ spaces
kind: implication
hypotheses: [t1, pseudoradial, countable-tightness]
conclusion: pytkeev
status: lean
lean: TopologyByExample.pytkeevSpace_of_pseudoradial
---
## Statement

Every [countably tight](../properties/countable-tightness.md)
[pseudoradial](../properties/pseudoradial.md) [T₁](../properties/t1.md)
space has the [Pytkeev property](../properties/pytkeev.md).

## Proof

Let $A\subseteq X$ and $x\in\overline A\setminus A$. By countable tightness choose a
countable $B\subseteq A$ with $x\in\overline B$. Every neighbourhood
of $x$ meets $B$ in infinitely many points, since deleting finitely
many points of $B$ from the neighbourhood leaves a neighbourhood of
$x$ by the T₁ axiom. Thus $B$ admits an enumeration $(u_n)$ without
repetitions, and $x$ is a cluster point of this sequence.

Let $S$ be the set of all limits of subsequences of $(u_n)$. By the
[subsequence theorem for pseudoradial spaces](pseudoradial-cluster-subsequence.md),
every open neighbourhood of $x$ meets $S$. Apply countable tightness
again to find a countable $C\subseteq S$ with $x\in\overline C$.

For each $y\in C$ choose a subsequence converging to $y$. List the
ranges of all tails of these subsequences in a sequence, allowing
repetitions. This is possible since $C$ is countable and nonempty.
Each range is an infinite subset of $A$. Every open neighbourhood of
$x$ contains some $y\in C$ and hence contains the range of a tail
of the subsequence chosen for $y$. $\blacksquare$
