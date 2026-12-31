---
name: 'Closed unions for $\alpha_3$ and $\alpha_4$'
kind: general
concerns:
  properties: [alpha-3, alpha-4]
  operators: [wedge]
status: lean
lean: TopologyByExample.Alpha.three_four_closed
---
## Statement

Let $X=Y\cup Z$ where $Y$ and $Z$ are closed. For either
[$\alpha_3$](../properties/alpha-3.md) or
[$\alpha_4$](../properties/alpha-4.md), if both subspaces have the
property then so does $X$.

## Proof

Let $S_n$ be countably infinite sets converging to $x$. Each has
infinite intersection with at least one piece. Thus for one piece,
say $Y$, there are infinitely many $n$ with $S_n\cap Y$ infinite.
Since $Y$ is closed, $x$ belongs to $Y$. Otherwise its open complement
would contain almost all of each $S_n$.

Apply the property in $Y$ to these infinite traces, enumerating the chosen indices without
repetition. The resulting set converges to $x$ in $X$. It meets
infinitely many $S_n$ in infinite sets for $\alpha_3$, or meets
infinitely many $S_n$ for $\alpha_4$, as required. $\blacksquare$
