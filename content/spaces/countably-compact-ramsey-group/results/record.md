---
name: 'Reading a matrix of graph points at a single stage'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.hit
order: 7
---
## Statement

For any array $(x_{ij},y_{ij})$ in $G$ and any countable set of
stages, there is a stage $\alpha$ above them all whose
[task](construction.md) has first coordinates $x_{ij}$ and visible
array $(x_{ij},y_{ij}|_\alpha)$. Moreover
$$
 y_{ij}(\beta)=\chi_\beta(x_{ij})\qquad(\beta\ge\alpha).
$$

## Proof

Take the corrections $u_{ij}(\beta)=y_{ij}(\beta)-\chi_\beta(x_{ij})$.
These have countable support by [definition](../index.md). Choose
an occurrence of the task $(x_{ij},u_{ij})$ above the specified
stages and all supports. The corrections give precisely the desired
visible coordinates and vanish on all later coordinates. $\blacksquare$
