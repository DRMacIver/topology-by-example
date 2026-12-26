---
name: Finite selections from covers in a level refinement
kind: general
concerns:
  properties: [compact, metacompact]
status: lean
lean: TopologyByExample.LevelRefinement.reduce_cover
---
## Statement

Let $h:Y\to\mathbb N$ be a function on a topological space $Y$, with
[level refinement $X_h$](level-ideal-closure.md). If $K$ is compact
in $Y$ and $\mathcal U$ is a family of open sets of $X_h$ covering $K$,
there is a finite $\mathcal F\subseteq\mathcal U$ for which
$K\setminus\bigcup\mathcal F$ is small.

## Proof

For each $x\in K$ choose $W_x\in\mathcal U$ and a basic open set with
$x\in U_x\setminus S_x\subseteq W_x$, where $U_x$ is open in $Y$ and
$S_x$ is small. Choose a finite $E\subseteq K$ such that the $U_x$
for $x\in E$ cover $K$ in $Y$. Each point left out by the corresponding
$W_x$ belongs to $\bigcup_{x\in E}S_x$. This finite union is small,
and every subset of it is small. $\blacksquare$
