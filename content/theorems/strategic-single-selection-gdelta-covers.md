---
name: Single-selection games and $G_\delta$ covers
kind: general
concerns: {properties: [strategically-rothberger, strategically-k-rothberger]}
status: lean
lean: TopologyByExample.CoverGames.Wins.gdelta_subcover
---
## Statement

Take as targets either all singletons, all finite subsets, or all
compact subsets of $X$. A family covers the targets if each target
lies in a single member. In each inning the first player gives
a nonempty family of open sets covering the targets and the
second chooses a single member. For finite and compact targets the
family must omit $X$. Suppose the second player can force
the chosen sets to cover the targets.

Then each family of $G_\delta$ sets covering the targets has a
countable subfamily still covering the targets.

## Proof

Let $\mathcal G$ be such a family. If $X\in\mathcal G$ or there
are no targets, the conclusion is immediate. Otherwise a legal move
exists since each target lies in a proper $G_\delta$ set, hence in a
proper open set.

Fix the strategy and use only covers omitting $X$. After any history $s$ there is a target $K_s$
such that for every open $U\supseteq K_s$ some move gets a response
contained in $U$. Indeed, if there is no such target, the open sets
containing no possible response cover the targets. These sets are
proper since a legal move exists. Presenting them as a move now
gives a contradiction.

Choose $G_s=\bigcap_n U_{s,n}\in\mathcal G$ containing $K_s$,
where all $U_{s,n}$ are open. Retain one move forcing a response
inside each $U_{s,n}$. Starting with the empty history, this gives
only countably many histories. If some target lay in none of the
corresponding $G_s$, at every history there would be an $n$ with
$U_{s,n}$ missing part of that target. Playing the retained move
for that $n$ at each stage would defeat the strategy. $\blacksquare$
