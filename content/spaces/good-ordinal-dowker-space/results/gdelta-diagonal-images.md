---
name: Eventual constancy for every target with a Gδ diagonal
status: lean
lean: TopologyByExample.ClubDiagonal.ordinal_stable
order: 70
---
## Statement

Every continuous map $f:X\to Y$ to a space with a
[$G_\delta$ diagonal](../../../properties/gdelta-diagonal.md)
is constant on some final segment $[b,\omega_1)$.

## Proof

For each $n$, an uncountable $B\subseteq L_n$ meets the ladders
cofinally on a closed unbounded set $C_B$ by
[club guessing](../../../axioms/club-guessing-star.md). If
$c\in L_{n+1}\cap C_B$ then every basic neighbourhood of $c$ meets
$B\cap[0,c)$, since the corresponding ladder points contribute
their own basic neighbourhoods. By continuity $f(c)$ belongs to
the closure of $f[B\cap[0,c)]$.

The [club accumulation criterion](../../../theorems/club-closure-gdelta-diagonal.md)
applied with $A=L_n$, $S=L_{n+1}$ and $a=p=f$ gives a value
$y_n$ attained at all but countably many points of $L_n$. A
$G_\delta$ diagonal implies $T_1$, so the fibres of $y_n$ are
closed. Each is uncountable, and
[any two uncountable closed sets intersect](../../../theorems/good-ordinal-dowker.md).
Hence all $y_n$ agree. Choose $b$ above the countably many exceptions
across all levels. $\blacksquare$
