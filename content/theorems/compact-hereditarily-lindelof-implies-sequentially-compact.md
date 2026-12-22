---
name: 'Sequential compactness of compact hereditarily Lindelöf spaces'
kind: implication
hypotheses: [compact, hereditarily-lindelof]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.SequenceLimits.compactHL
cross_ids:
  pi-base: [T000806]
---
## Statement

Every compact hereditarily Lindelöf space is sequentially compact.

## Proof

Fix a sequence $(x_n)$. For each infinite $S\subseteq\mathbb N$ let
$U(S)$ be the open set of points with a neighbourhood meeting only
finitely many terms indexed by $S$, counting repetitions. By compactness
$U(S)$ is proper, since otherwise finitely many such neighbourhoods
would cover all the terms.

Write $T\subseteq^* S$ when $T\setminus S$ is finite. Then
$U(S)\subseteq U(T)$. We seek an infinite $S$ for which no such
thinning enlarges $U(S)$. Order the infinite index sets by putting $T$
strictly above $S$ when $T\subseteq^* S$ and $U(S)\subsetneq U(T)$.

Every nonempty chain has an upper bound. This is clear if it has a
greatest member. Otherwise the union of its open sets $U(S)$ is
Lindelöf, so countably many $U(S_n)$ suffice to cover it. The $S_n$ are
cofinal in the chain, since for each $S$ some point of the union lies
outside $U(S)$ and the $S_n$ covering that point must be above $S$.
Each finite intersection of the $S_n$ is infinite, as it contains all
but finitely many indices of the highest member of that finite family.
Choose strictly increasing $k_n\in S_0\cap\cdots\cap S_n$. The set
$T$ of these indices satisfies $T\subseteq^* S$ for every chain member
$S$. Thus $U(T)$ contains their union, which strictly contains each
$U(S)$, giving the required upper bound.

Take a maximal $S$ by Zorn's lemma and choose $x\notin U(S)$. If some
open neighbourhood of $x$ misses infinitely many terms indexed by $S$,
their indices form a subset $T$ of $S$ with $x\in U(T)$, contradicting
maximality. Hence the subsequence indexed by $S$ converges to $x$. $\blacksquare$
