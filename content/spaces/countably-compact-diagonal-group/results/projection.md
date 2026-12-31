---
name: 'Recording all entries of an array at one stage'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.hit
order: 4
---
## Statement

For any array $(x_{ij},y_{ij})$ in $G$, there is a stage $\alpha$
whose [visible array](construction.md) is precisely
$(x_{ij},y_{ij}|_\alpha)$ and such that
$y_{ij}(\beta)=\chi_\beta(x_{ij})$ for every $\beta\ge\alpha$.
The stage can be chosen above any countable list of stages.

## Proof

Use the corrections $u_{ij}(\beta)=y_{ij}(\beta)-\chi_\beta(x_{ij})$,
which have countable support by [definition](../index.md).
Choose a stage for $(x_{ij},u_{ij})$ above the listed stages and
all these supports. This gives the required visible values and
the exact graph on the remaining coordinates. $\blacksquare$
