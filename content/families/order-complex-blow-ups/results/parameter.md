---
name: Distinguishing the homotopy types by dimension
status: lean
lean: TopologyByExample.BlowUp.Examples.parameter
order: 3
---
## Statement

With $P$ fixed, two members of the family are homotopy equivalent
only if their parameters $r$ agree.

## Proof

The [Euler characteristic](../values/nonzero.md) is
$2(\lfloor\#P/4\rfloor+1+r)+1$, strictly increasing with $r$.
A homotopy equivalence preserves the rational homology groups,
hence also the Euler characteristic. $\blacksquare$
