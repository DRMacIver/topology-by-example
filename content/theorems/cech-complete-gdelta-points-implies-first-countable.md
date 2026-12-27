---
name: 'Čech completeness and $G_\delta$ points give first countability'
kind: implication
hypotheses: [cech-complete, gdelta-points]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountable_of_cech_of_gdelta
---
## Statement

A Čech-complete space with $G_\delta$ points is first countable.

## Proof

Fix $x$. Write $\{x\}$ as a countable intersection of closed
neighbourhoods $F_n$ by shrinking the open sets witnessing the
$G_\delta$ condition. Let $U_n(x)$ come from the
[cover criterion](cech-complete-cover-criterion.md).
Every ultrafilter containing all $U_n(x)\cap F_n$ converges,
necessarily to $x$ since each $F_n$ is closed.

If some neighbourhood of $x$ contained no finite intersection
of the sets $U_n(x)\cap F_n$, its complement could be adjoined to
them and the family extended to an ultrafilter. This contradicts
convergence to $x$, so the finite intersections form a countable
neighbourhood base. $\blacksquare$
