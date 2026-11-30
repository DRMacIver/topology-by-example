---
name: The closures of any two nonempty open sets meet
status: lean
lean: TopologyByExample.GolombSpace.closure_inter_closure_nonempty
order: 2
---
## Statement

If $U$ and $V$ are nonempty open subsets of $X$, then $\overline{U} \cap \overline{V}$ is
nonempty.

## Proof

Choose $x \in U$ and $y \in V$, and basic progressions $U_a(x) \subseteq U$ and
$U_c(y) \subseteq V$ with $a, c \ge 1$. The point $ac$ is a multiple of $a$ and of $c$, so
[it lies in the closures of $U_a(x)$ and of $U_c(y)$](multiples-in-closure.md), hence in
$\overline{U} \cap \overline{V}$. $\blacksquare$
