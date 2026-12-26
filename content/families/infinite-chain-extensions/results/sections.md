---
name: Continuity of all sections
order: 6
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.continuous_section
---
## Statement

Suppose compact residuals are closed. Every section $s:Z\to E$
of $\pi$ is continuous.

## Proof

For an open set $U\cup A$ in $E$ the inverse image under $s$ is
either $U$ or $U\cup\{o\}$. Indeed $s$ fixes every point except
possibly $o$, and $o\in U$ forces $A=T_0$. The second possibility
can differ from the first only when $A$ is nonempty, so $R(U)$ is
compact and therefore closed. Then $U\cup\{o\}$ is open. $\blacksquare$
