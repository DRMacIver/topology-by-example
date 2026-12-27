---
name: 'A countably compact product from a totally countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.countably-compact, ~arg2.totally-countably-compact, result.countably-compact]
exchange: true
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.prod_countablyCompact
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md) and
$Y$ is [totally countably compact](../properties/totally-countably-compact.md),
then $X\times Y$ is countably compact.
The same holds with the factors exchanged.

## Proof

Given a sequence of pairs, pass to a subsequence $(x_n,y_n)$ whose second
coordinates lie in a compact set $K$. Choose a cluster point $x$ of $(x_n)$.

If no $(x,y)$ with $y\in K$ is a cluster point, for each $y\in K$ choose an
open rectangle $U_y\times V_y$ about $(x,y)$ containing only finitely many
terms. Cover $K$ by finitely many of the $V_y$. The intersection of the
corresponding $U_y$ is a neighbourhood of $x$ containing only finitely many
terms of $(x_n)$, a contradiction. $\blacksquare$
