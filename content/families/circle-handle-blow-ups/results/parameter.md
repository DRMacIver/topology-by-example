---
name: Homotopy type distinguishes the dimension
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.parameter
order: 5
---
## Statement

For a fixed $P$, a homotopy equivalence between two members of
the family forces their parameters $r$ to agree.

## Proof

The [Euler characteristic](euler.md) is
$2(\lfloor\#P/4\rfloor+r)+1$. A homotopy equivalence preserves
the rational homology groups and hence their alternating sum
of dimensions. Equality of these characteristics gives equality
of the parameters. $\blacksquare$
