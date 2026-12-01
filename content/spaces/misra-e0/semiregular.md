---
value: true
status: lean
lean: instance
---
## Proof

Each $R_\alpha$ is clopen. If an open set $U$ contains $c_\alpha$, its intersection with $R_\alpha$ is clopen: the omitted cells are isolated, and all points outside the row have neighbourhoods avoiding that row.

For an open neighbourhood $U$ of $a$, keep only $a$ and the $a$-sheet cells in $U$, obtaining an open set $V\subseteq U$. The point $b$ is outside $\overline V$. A row point cannot be interior to $\overline V$, since every neighbourhood of it contains $b$-sheet cells, none of which belongs to $\overline V$. Isolated cells enter the closure only if already in $V$. Hence $V=\operatorname{int}\overline V$. The same construction works at $b$. Cell singletons are regular open, so regular open sets form a basis. $\blacksquare$
