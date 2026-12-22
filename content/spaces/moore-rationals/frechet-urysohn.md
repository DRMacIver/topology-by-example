---
value: true
status: lean
lean: TopologyByExample.MooreRationalFan.prod
---
## Proof

More generally let $M$ be Moore’s L-space and $Y$ any first-countable
space. Since $M$ is [Fréchet–Urysohn](../moore-zfc-l-space/frechet-urysohn.md),
it has countable tightness. So does $M\times Y$. Indeed, if $(x,y)$
lies in the closure of $A$, take a countable neighbourhood base at $y$.
For each member $V$ choose countably many points of $A\cap(M\times V)$
whose first coordinates accumulate at $x$ or include $x$. Their union
still has $(x,y)$ in its closure.

Each of these points and the limit candidate uses only countably many
nonzero circle coordinates. Retain the union of their supports and the
$Y$ coordinate. The resulting product is first countable, so a sequence
of projected points converges to the projection of $(x,y)$. Lift its
terms to the chosen points. All omitted coordinates are identically
zero, so the lifted sequence converges to $(x,y)$. $\blacksquare$
