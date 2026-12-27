---
name: Recovering parameters by varying one cell at a time
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.projection_of_tests
---
## Statement

Use the notation of the [rigid parameter space](../spaces/rigid-parameter-space/index.md).
Let $U$ be open in $B$ and $f:U\to B$ continuous. At a point $x\in U$
vary just cell $j$ through the rim $(z^2,z)$, $z\in S^1$. Suppose
that for all but finitely many $j$, whenever this circle lies in $U$,
the first coordinate of cell $j$ after applying $f$ is homotopic
to $z\mapsto z^2$. Then $p(f(x))=p(x)$.

## Proof

Suppose the two parameters differ at position $i$. Choose a closed
rational interval containing $p(x)_i$ and missing $p(f(x))_i$.
The exclusion persists for all inputs near $x$. A basic neighbourhood
of $x$ in $U$ on which it persists restricts only finitely many cells.
Choose a repetition $j$ of this interval test outside those cells
and the finitely many exceptions.

The whole cylinder in cell $j$ is available at the input. Deform
the rim to $(z^2,0)$ by scaling the second coordinate down to zero.
Throughout, the output stays on the rim of cell $j$. At the end
the output first coordinate is the square of a continuous even
function of $z$, namely the second coordinate. By the
[even square root obstruction](circle-even-square-obstruction.md)
it cannot be homotopic to squaring. This contradicts the test.
$\blacksquare$
