---
name: Menger games on an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [result.strategically-menger, ~arg1.strategically-menger]
  - [result.2-markov-menger, ~arg1.2-markov-menger]
  - [~result.2-markov-menger, arg1.2-markov-menger]
  - [result.markov-menger, ~arg1.markov-menger]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.wins_fin_iff
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.wins_fin_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_fin_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_fin_iff.mp,
  TopologyByExample.AlexandroffDuplicate.wins_fin_iff.mpr⟩
---
## Statement

For each of the following properties, the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has the property if $X$ has it:
[strategically Menger](../properties/strategically-menger.md), [2-Markov Menger](../properties/2-markov-menger.md) and
[Markov Menger](../properties/markov-menger.md). If $D(X)$ is 2-Markov Menger, then so is $X$.

## Proof

Let $\pi:D(X)\to X$ be the projection. The last assertion holds because a cover $\mathcal U$ of $X$ can be replaced by the
cover $\{\pi^{-1}(U):U\in\mathcal U\}$ of $D(X)$.

For the others, let $\mathcal U$ be an open cover of $D(X)$. Let $\mathcal V$ be the family of open sets $W\subseteq X$ for which
some $u(W)\in\mathcal U$ contains all but finitely many points of $\pi^{-1}(W)$. The basic neighbourhoods of the points
$(x,0)$ show that $\mathcal V$ covers $X$. Given finitely many selected members of $\mathcal V$, answer $\mathcal U$ by the
corresponding sets $u(W)$ together with one member of $\mathcal U$ for each of the finitely many points of
$\pi^{-1}(W)\setminus u(W)$. These sets cover $\pi^{-1}(W)$ for every selected $W$. So if the selected sets cover $X$ in
the course of the game, the answers cover $D(X)$. The answer uses no information beyond $\mathcal U$ and the
selection from $\mathcal V$. $\blacksquare$
