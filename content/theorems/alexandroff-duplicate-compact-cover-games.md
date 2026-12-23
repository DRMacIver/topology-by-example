---
name: Compact cover games on an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.k-lindelof, arg1.k-lindelof]
  - [result.k-lindelof, ~arg1.k-lindelof]
  - [~result.k-menger, arg1.k-menger]
  - [result.k-menger, ~arg1.k-menger]
  - [~result.strategically-k-menger, arg1.strategically-k-menger]
  - [result.strategically-k-menger, ~arg1.strategically-k-menger]
  - [~result.markov-k-menger, arg1.markov-k-menger]
  - [result.markov-k-menger, ~arg1.markov-k-menger]
  - [~result.k-rothberger, arg1.k-rothberger]
  - [result.k-rothberger, ~arg1.k-rothberger]
  - [~result.strategically-k-rothberger, arg1.strategically-k-rothberger]
  - [result.strategically-k-rothberger, ~arg1.strategically-k-rothberger]
  - [~result.markov-k-rothberger, arg1.markov-k-rothberger]
  - [result.markov-k-rothberger, ~arg1.markov-k-rothberger]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.wins_compact_iff
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.countableSubcover_reflect,
  TopologyByExample.AlexandroffDuplicate.kLindelof_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_compact_iff.mpr⟩
---
## Statement

For each of the following properties, the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has the
property if and only if $X$ has it: [$k$-Lindelöf](../properties/k-lindelof.md);
[$k$-Menger](../properties/k-menger.md) and its [strategic](../properties/strategically-k-menger.md) and
[Markov](../properties/markov-k-menger.md) forms; [$k$-Rothberger](../properties/k-rothberger.md) and its
[strategic](../properties/strategically-k-rothberger.md) and [Markov](../properties/markov-k-rothberger.md) forms.

## Proof

Let $\pi:D(X)\to X$ be the projection and $i:X\to D(X)$ the map $x\mapsto(x,0)$. Both are continuous, and
$\pi\circ i$ is the identity. We translate the covers played in one space to covers of the other. A $k$-cover is an
open cover by proper subsets in which every compact set lies in a single member.

*From $D(X)$ to $X$.* Let $\mathcal U$ be a $k$-cover of $X$. Then $\{\pi^{-1}(U):U\in\mathcal U\}$ is a $k$-cover of
$D(X)$, since $\pi$ maps compact sets to compact sets. If $K\subseteq X$ is compact and $i(K)\subseteq\pi^{-1}(U)$,
then $K\subseteq U$. So selections from the covers of $D(X)$ in which every compact set lies in a selected
member give selections from the covers of $X$ with the same property.

*Cylinders.* We need two facts about a compact set $K\subseteq X$. First, $\pi^{-1}(K)$ is compact. An ultrafilter on it
either contains a singleton or projects to an ultrafilter converging to some $x\in K$. In the second case it
converges to $(x,0)$, since basic neighbourhoods of $(x,0)$ omit only finitely many isolated points of a set
$\pi^{-1}(W)$.

Second, let $\widehat K$ be the intersection of all open sets containing $K$, and let $U\subseteq D(X)$ be an open set
containing $\pi^{-1}(\widehat K)$. Then some open $W\supseteq K$ satisfies $\pi^{-1}(W)\subseteq U$. By compactness,
there are an open set $W_0\supseteq K$ and a finite set $F$ with $\pi^{-1}(W_0)\setminus(F\times\{1\})\subseteq U$. For
each $y\in F\setminus\widehat K$ choose an open set containing $K$ and omitting $y$. Let $W$ be the intersection of
$W_0$ with these finitely many sets. The points $(y,1)$ with $y\in F\cap\widehat K$ belong to $U$ by assumption.

*From $X$ to $D(X)$.* Let $\mathcal U$ be a $k$-cover of $D(X)$. Let $\mathcal V$ be the family of open sets
$W\subseteq X$ such that $\pi^{-1}(W)$ is contained in some member of $\mathcal U$. Its members are proper subsets of $X$.
Let $K\subseteq X$ be compact. Then $\widehat K$ is compact, because an open cover of $K$ also covers $\widehat K$. So
$\pi^{-1}(\widehat K)$ is contained in a member of $\mathcal U$, and by the second fact $K$ is contained in a member of
$\mathcal V$. Thus $\mathcal V$ is a $k$-cover of $X$. Assign to each $W\in\mathcal V$ a member $\rho(W)$ of
$\mathcal U$ containing $\pi^{-1}(W)$. If $L\subseteq D(X)$ is compact and $\pi(L)\subseteq W$, then
$L\subseteq\rho(W)$. So if every compact set lies in a selected member of the covers $\mathcal V$, the same
holds for the corresponding selection from the covers $\mathcal U$.

The translation of a cover depends only on that cover, and it preserves finite, one-element and countable selections.
It therefore transfers strategies of every kind, as well as the selection principles. $\blacksquare$
