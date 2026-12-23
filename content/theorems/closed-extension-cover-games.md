---
name: ω-cover and compact cover games on a closed extension
kind: transfer
operator: closed-extension
clauses:
  - [~result.omega-menger, arg1.omega-menger]
  - [result.omega-menger, ~arg1.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [result.omega-rothberger, ~arg1.omega-rothberger]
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
lean: TopologyByExample.ClosedExtension.wins_iff
lean_proof: >-
  ⟨(TopologyByExample.ClosedExtension.wins_iff (k := .omega) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .omega) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .omega) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .omega) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mp,
  (TopologyByExample.ClosedExtension.wins_iff (k := .compact) nofun).mpr⟩
---
## Statement

For each of the following properties, the [closed extension](../operators/closed-extension.md) $X^+$ has the property if and only if $X$ has it:
[ω-Menger](../properties/omega-menger.md) and [ω-Rothberger](../properties/omega-rothberger.md); [$k$-Menger](../properties/k-menger.md) with its [strategic](../properties/strategically-k-menger.md) and
[Markov](../properties/markov-k-menger.md) forms; [$k$-Rothberger](../properties/k-rothberger.md) with its
[strategic](../properties/strategically-k-rothberger.md) and [Markov](../properties/markov-k-rothberger.md) forms.

## Proof

Let $p$ be the added point. The test sets are the finite sets for the ω-games, and the compact sets for the
$k$-games. If $S\subseteq X$ is a test set, then so is $S\cup\{p\}$. If $S\subseteq X^+$ is a test set, then so is $S\cap X$,
because $X$ is closed in $X^+$.

*From $X^+$ to $X$.* Replace a cover $\mathcal U$ of $X$ by $\{U\cup\{p\}:U\in\mathcal U\}$, whose members are open in $X^+$. Every
test set $S$ of $X^+$ lies in a member, because $S\cap X$ lies in a member of $\mathcal U$. If
$S\cup\{p\}\subseteq U\cup\{p\}$ with $S\subseteq X$, then $S\subseteq U$.

*From $X$ to $X^+$.* Replace a cover $\mathcal U$ of $X^+$ by $\{U\cap X:p\in U\in\mathcal U\}$. For a test set $S$ of $X$, some
$U\in\mathcal U$ contains $S\cup\{p\}$, so $S\subseteq U\cap X$. If $S$ is a test set of $X^+$ with $S\cap X\subseteq U$ and
$p\in U$, then $S\subseteq U$.

Proper subsets are replaced by proper subsets in both directions. The replacement depends only on the cover that is
played, so selections and strategies of every kind transfer. $\blacksquare$
