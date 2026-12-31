---
name: 'Core-compact completely normal $\sigma$-discrete $T_1$ spaces have $\alpha_1$ under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, core-compact]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_coreCompact
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_coreCompact X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2)"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [bounds for $\mathfrak b$](bounding-number-bounds.md) give
$\aleph_2\le\mathfrak b\le\mathfrak c\le\aleph_2$. Thus
$\mathfrak b=\mathfrak c$, which is all that the
[proof under $\mathfrak t=\mathfrak c$](tower-number-continuum-sigma-discrete-core-compact-implies-alpha-1.md)
uses to bound the sizes of discrete subspaces of separable closures
and establish $\alpha_1$. $\blacksquare$
