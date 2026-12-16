---
name: 'Under $2^{\aleph_1}>\mathfrak c$, locally compact Hausdorff completely normal ccc spaces are countably tight'
kind: implication
status: lean
axioms: [~continuum-power-aleph-one]
lean: TopologyByExample.locallyCompact_ccc_completelyNormal_countablyTight
hypotheses: [locally-compact, t2, completely-normal, countable-chain-condition]
conclusion: countable-tightness
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md)
space with the [countable chain condition](../properties/countable-chain-condition.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Let $x\in\overline A$ and choose a compact neighbourhood $K$ of $x$.
The closure $L$ of the interior of $K$ is a closed subset of $K$, hence
compact. It inherits complete normality. The interior of $K$ satisfies
the countable chain condition because it is open, and so does $L$ because
each nonempty relatively open set in $L$ meets that interior.

The [compact case](not-two-pow-aleph-one-eq-c-compact-t2-ccc-completely-normal-implies-countably-tight.md)
now gives countable tightness of $L$. Since $L$ is a neighbourhood of $x$,
the point $x$ belongs to the closure in $L$ of $A\cap L$. A countable subset
of $A\cap L$ witnessing this also witnesses $x\in\overline A$ in the
original space. $\blacksquare$
