---
name: σ-relatively compact P-spaces are Markov Rothberger
kind: implication
hypotheses: [p-space, sigma-relatively-compact]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.PSpace.markovRothberger
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
[P-space](../properties/p-space.md) is
[Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Write $X=\bigcup_n A_n$ where each open cover of $X$ has a finite
subfamily covering $A_n$ for each $n$. In particular $X$ is Lindelöf.
Its [finite powers are Lindelöf](p-space-lindelof-finite-products.md),
so $X$ is [ω-Lindelöf](omega-lindelof-finite-powers.md).

Let $S(y)$ be the intersection of all open sets containing $y$.
We claim that finitely many sets $S(y)$ cover each $A_n$. Otherwise,
for some $n$ and every finite $F\subseteq X$, choose
$x\in A_n\setminus\bigcup_{y\in F} S(y)$. Then
$X\setminus\overline{\{x\}}$ contains $F$ and misses $x$.
Consequently the open sets missing at least one point of $A_n$
form an $\omega$-cover.

Take a countable $\omega$-subcover $\mathcal U$. For each $y$ the
intersection $B_y$ of all its members containing $y$ is open by the
P-space property. Finitely many of the $B_y$ cover $A_n$. Some member
of $\mathcal U$ contains all the corresponding points $y$, so it
contains all these $B_y$ and hence $A_n$, a contradiction.

Thus if $X$ is nonempty we can choose a sequence $(y_n)$ with
$X=\bigcup_n S(y_n)$. On turn $n$ choose a member of the current
cover containing $y_n$. This covers $S(y_n)$ and gives a winning
Markov strategy. On the empty space the second player can always
select the empty set. $\blacksquare$
