---
name: 'Dense arithmetic graphs and separate continuity'
order: 4
status: lean
lean: TopologyByExample.ShiftOrbit.nowhere_continuous
---
## Statement

Addition on $X$ is separately continuous and nowhere jointly
continuous. Multiplication is nowhere jointly continuous, and
negation is nowhere continuous. All three operations have dense
graphs.

## Proof

Fixing one summand gives a translation. For the joint assertions
use the dense sets of triples
$$
(n,2n,3n)\quad\text{and}\quad(n,2n,2n^2)
$$
given by [simultaneous polynomial density](polynomial-tuples.md).
They lie on the graphs of addition and multiplication respectively.
The graph of negation is dense by the
[polynomial map theorem](polynomial-maps.md). Each dense graph
rules out continuity at every point by the open rectangle
argument of that theorem. $\blacksquare$
