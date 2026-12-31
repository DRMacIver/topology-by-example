---
value: false
status: lean
lean: TopologyByExample.OrdinalGrid.not_four
---
Use the countably many extra columns with attachment $\{0\}$.
Each of the corresponding original columns converges to the ordinal $0$, since its
enlargement has the [cofinite topology](noetherian.md).

Suppose a set converging to $0$ meets infinitely many of the original
columns. Take one point in each such intersection. The resulting
infinite set meets every column in at most one point and every row
finitely, as the row is closed and misses $0$. By maximality of
$\mathcal B$ it meets some grid attachment infinitely. The enlarged
column with this attachment is closed and misses $0$, contradicting
convergence. $\blacksquare$
