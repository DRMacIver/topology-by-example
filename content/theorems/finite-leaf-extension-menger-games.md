---
name: Menger games on a private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.menger, arg1.menger]
  - [result.menger, ~arg1.menger]
  - [~result.strategically-menger, arg1.strategically-menger]
  - [result.strategically-menger, ~arg1.strategically-menger]
  - [~result.2-markov-menger, arg1.2-markov-menger]
  - [result.2-markov-menger, ~arg1.2-markov-menger]
  - [~result.markov-menger, arg1.markov-menger]
  - [result.markov-menger, ~arg1.markov-menger]
status: lean
lean: TopologyByExample.FiniteLeafExtension.wins_fin_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.wins_fin_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_fin_iff.mpr⟩
---
## Statement

For each of the following properties, the [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ has the property if and only if $X$ has it:
[Menger](../properties/menger.md), [strategically Menger](../properties/strategically-menger.md), [2-Markov Menger](../properties/2-markov-menger.md) and
[Markov Menger](../properties/markov-menger.md).

## Proof

Let $\pi:L(X)\to X$ be the projection. A cover $\mathcal U$ of $X$ gives the cover $\{\pi^{-1}(U):U\in\mathcal U\}$ of $L(X)$,
and members of the new cover that cover $L(X)$ come from members of $\mathcal U$ that cover $X$. So all four properties
pass from $L(X)$ to $X$.

Conversely, let $\mathcal U$ be an open cover of $L(X)$. Let $\mathcal V$ be the family of open sets $W\subseteq X$ for which
some $u(W)\in\mathcal U$ contains all but finitely many points of $\pi^{-1}(W)$. The basic neighbourhoods of points of $X$
show that $\mathcal V$ covers $X$. Suppose finitely many members of $\mathcal V$ are selected. Answer $\mathcal U$ by
the corresponding sets $u(W)$, together with one member of $\mathcal U$ for each of the finitely many points of
$\pi^{-1}(W)\setminus u(W)$. These finitely many sets cover $\pi^{-1}(W)$ for every selected $W$. So if the selected sets
cover $X$ in the course of the game, the answers cover $L(X)$. The answer to a cover depends on the selection from
$\mathcal V$ and on $\mathcal U$ alone, so the strategy on $L(X)$ needs no more information than the strategy on $X$.
$\blacksquare$
