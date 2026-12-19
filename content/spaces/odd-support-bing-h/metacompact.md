---
value: false
status: lean
lean: TopologyByExample.Spaces.OddSupportBingH.not_metacompactSpace
---
Take the cover by all open sets meeting $M$ in at most one point.
Given an open refinement, choose a member $V_p$ containing each $x_p$
and a spike $B(p,F_p,n_p)\subseteq V_p$. The $V_p$ are distinct.

In the ambient space
[infinitely many of the corresponding spikes meet](../bing-example-h/results/infinite-spikes.md).
Choose a countably infinite set $J$ of their indices and a common
point $y$. This point lies outside $M$. Keep the values of $y$ on
$\bigcup_{p\in J}F_p$ and double all its other values. The resulting
function has countable odd support. All the required height inequalities
and parity tests still hold. It therefore belongs to every $V_p$ with
$p\in J$, ruling out a point-finite refinement. $\blacksquare$
