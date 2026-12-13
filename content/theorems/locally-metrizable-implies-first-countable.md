---
name: Locally metrizable spaces are first countable
kind: implication
hypotheses: [locally-metrizable]
conclusion: first-countable
status: lean
lean: TopologyByExample.LocallyMetrizableSpace.first_countable
---
## Statement

Locally metrizable spaces are first countable.

## Proof

For a point $x$, choose a metrizable neighbourhood $U$ and a compatible metric
on $U$. The balls in $U$ centred at $x$ of radii $1/n$, for positive integers
$n$, form a countable neighbourhood base at $x$ in $U$. Since $U$ is itself
a neighbourhood of $x$, the same family works in the whole space. $\blacksquare$
