---
name: Scattered Corson compacta are Eberlein compact
kind: implication
hypotheses: [corson-compact, scattered]
conclusion: eberlein-compact
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_scattered_eberleinCompact
---
## Statement

Every [scattered](../properties/scattered.md) [Corson compact](../properties/corson-compact.md) space is [Eberlein compact](../properties/eberlein-compact.md).

## Proof

By Alster's refinement theorem, every point-countable clopen cover of a scattered compact Hausdorff space admits a point-finite clopen refinement, proved by transfinite induction on the cardinality of the cover using Cantor–Bendixson height. Combining this with the isolated-point reduction on the complement of the locally Eberlein open set shows that every scattered Corson compactum admits a $\sigma$-point-finite $T_0$-separating family of clopen sets, and hence embeds into a $c_0$-space. $\blacksquare$
