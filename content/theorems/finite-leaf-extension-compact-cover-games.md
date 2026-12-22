---
name: Compact cover games on a private sequence extension
kind: transfer
operator: finite-leaf-extension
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
lean: TopologyByExample.FiniteLeafExtension.wins_compact_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.kLindelof_iff.mp,
  TopologyByExample.FiniteLeafExtension.kLindelof_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_compact_iff.mpr⟩
---
## Statement

For each of the following properties, the [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ has the property if and only if $X$ has it:
[$k$-Lindelöf](../properties/k-lindelof.md); [$k$-Menger](../properties/k-menger.md) with its [strategic](../properties/strategically-k-menger.md) and
[Markov](../properties/markov-k-menger.md) forms; [$k$-Rothberger](../properties/k-rothberger.md) with its
[strategic](../properties/strategically-k-rothberger.md) and [Markov](../properties/markov-k-rothberger.md) forms.

## Proof

All these properties pass to retracts. Indeed, let $r:Z\to R$ be a retraction. If $\mathcal U$ is a $k$-cover of $R$, then
the sets $r^{-1}(U)$ with $U\in\mathcal U$ form a $k$-cover of $Z$. If $r^{-1}(U)$ contains a compact set $K\subseteq R$, then
so does $U$, and selections from the covers of $Z$ give selections from the covers of $R$. The space $X$ is a retract of
$L(X)$ under the projection.

Let $I$ be a countably infinite indiscrete space with points $0,1,2,\dots$, and let $Y=X\times I$. Write $D(Y)$ for the
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $Y$, with points $(y,0)$ and isolated points $(y,1)$.
Map $L(X)$ to $D(Y)$ by sending $x$ to $((x,0),0)$ and $d(x,n)$ to $((x,n),1)$. Map $D(Y)$ to $L(X)$ by sending
$((x,n),0)$ to $x$ and $((x,n),1)$ to $d(x,n)$. Open subsets of $Y$ have the form $U\times I$, so basic neighbourhoods
correspond under these maps up to finitely many isolated points, and both maps are continuous. The composite
$L(X)\to D(Y)\to L(X)$ is the identity, so $L(X)$ is a retract of $D(Y)$.

Every open subset of $Y$ containing $(x,0)$ contains
$\{x\}\times I$. So replacing an open set $U\times I$ by $U$ turns covers of $Y$ into covers of $X$ of the same kind, and
back, and $Y$ has each of the properties if $X$ does. Then
[so does the duplicate](alexandroff-duplicate-compact-cover-games.md) $D(Y)$, and so does its retract $L(X)$.
$\blacksquare$
