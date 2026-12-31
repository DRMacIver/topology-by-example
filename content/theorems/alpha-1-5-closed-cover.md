---
name: 'A union of two closed subspaces with $\alpha_{1.5}$ has $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-1-5]
  operators: [wedge]
status: lean
lean: TopologyByExample.Alpha.half_closed
---
## Statement

If $X=Y\cup Z$ where $Y$ and $Z$ are closed and both have
[$\alpha_{1.5}$](../properties/alpha-1-5.md), then $X$ has $\alpha_{1.5}$.

## Proof

Take pairwise disjoint countably infinite sets $S_n$ converging to
$x$. Start with all the row indices and consider the traces $S_n\cap Y$.
If infinitely many are finite, retain those indices and take
$A_Y=\varnothing$. Otherwise discard the finite traces. Then $x\in Y$
since $Y$ is closed. The remaining traces are disjoint countably infinite
sets converging to $x$ in $Y$. Apply $\alpha_{1.5}$ there to obtain a
set $A_Y$ converging to $x$ and retain infinitely many indices for which
$(S_n\cap Y)\setminus A_Y$ is finite.

Now run the same argument in $Z$, starting with just the retained
indices. The union $A_Y\cup A_Z$ almost contains each row with a
surviving index, and hence is infinite. Both choices can be taken
inside $\bigcup_n S_n$ and each has only finitely many points outside
any neighbourhood of $x$. The same holds for their union. $\blacksquare$
