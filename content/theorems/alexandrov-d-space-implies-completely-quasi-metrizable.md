---
name: 'Every Alexandrov $d$-space is completely quasi-metrizable'
kind: implication
hypotheses: [alexandrov, d-space]
conclusion: completely-quasi-metrizable
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [$d$-space](../properties/d-space.md)
is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md).

## Proof

A $d$-space is $T_0$, so take the
[zero-one quasi-metric](alexandrov-t0-implies-quasi-metrizable.md)
of the specialisation order. If $(x_n)$ is forward Cauchy, choose $N$
so that $d(x_i,x_j)<1$ for $N\le i\le j$. Thus $x_i\le x_j$
for such indices.

The tail $D=\{x_i:i\ge N\}$ is directed. Its supremum $s$ belongs
to $\overline D$ by the $d$-space hypothesis. The open neighbourhood
$\uparrow s$ meets $D$ at some $x_k$ with $k\ge N$. For $i\ge k$ we
have $s\le x_k\le x_i\le s$. Thus the sequence is eventually constant
and converges for the symmetrised distance. $\blacksquare$
