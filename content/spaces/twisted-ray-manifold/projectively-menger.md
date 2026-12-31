---
value: false
status: lean
lean: TopologyByExample.ChartDiagonal.not_projectively_menger
lean_proof: TopologyByExample.ChartDiagonal.not_projectively_menger required_pos_ch
---
Choose $k$ large enough that $D=\{a_i:i\le k\}$ contains a
countable dense set in the line. Such an index exists because
every countable subset of $\omega_1$ is bounded. The set $D$ is
itself countable since $k<\omega_1$.

In the [observation $P_k$](results/closure.md), the level where
the third coordinate is $1$ is closed and a $G_\delta$. It consists
of the [late ray fibres](results/late-fibres.md) with index $i>k$.
The first coordinate therefore maps this level continuously onto
$\mathbb R\setminus D$. Now apply the
[countable deletion obstruction](../../theorems/projectively-menger-countable-punctures.md)
using [perfect normality](perfectly-normal.md). $\blacksquare$
