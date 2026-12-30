---
name: The extra rows under CH
status: lean
lean: TopologyByExample.UltrafilterRows.almost
axioms: [ch]
order: 30
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), for every
subset $B$ the ordinary closure of $B$ differs from its closure in the
[refinement](../index.md) by at most countably many points.

## Proof

Take a countable subset of $B$ with the same ordinary closure.
If it is nonempty, enumerate it by a sequence $s$. Bound its code
and all the ranks of its entries by one countable ordinal $\beta$.

For $x$ in the ordinary closure outside $D$ with $r(x)>\beta$, the
rank $r(x)$ is still countable by CH. Hence $s$ contributes a row
at $x$. This puts $x$ in the new closure of $B$. The remaining points
lie in $D$ or have rank at most $\beta$, a countable set altogether. $\blacksquare$
