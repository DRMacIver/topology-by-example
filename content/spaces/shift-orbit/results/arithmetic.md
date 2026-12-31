---
name: 'Addition is separately continuous but nowhere jointly continuous, and the graphs of the arithmetic operations are dense'
order: 4
status: lean
lean: TopologyByExample.ShiftOrbit.arithmetic
---
## Statement

Addition $X^2\to X$ is separately continuous and nowhere jointly
continuous. Multiplication $X^2\to X$ is nowhere jointly continuous, and
negation $X\to X$ is nowhere continuous. The graphs of all three
operations are dense, in $X^3$ for addition and multiplication and in
$X^2$ for negation.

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
