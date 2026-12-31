---
name: 'Every null sequence has a controlled first projection'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.control
order: 9
---
## Statement

If $(x_j,y_j)\to 0$ in $G$, some stage ends with a family
[controlling](masks.md) the set $W=\{x_j:j\in\mathbb N\}$.

## Proof

[Record](record.md) the array obtained by repeating this sequence as
every row. At the resulting stage $\alpha$ we have
$\chi_\alpha(x_j)=y_j(\alpha)$, which is eventually zero. Hence
$\chi_\alpha$ vanishes cofinitely on $W$. By requirement 3 of the
[construction](construction.md), $W$ must be controlled by the
family at the end of this stage. $\blacksquare$
