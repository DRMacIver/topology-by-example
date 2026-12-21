---
name: Compact neighbourhoods and vanishing Euler characteristic in para-Lindelöf spaces
kind: implication
hypotheses: [weakly-locally-compact, para-lindelof, euler-characteristic-zero]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ParaLindelofComponents.of_euler
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

The definition requires $H_0(X; \mathbb Q)$ to be finite-dimensional.
It has a basis indexed by the path components of $X$, so there are
only finitely many. The
[compact cover argument for countably many path components](para-lindelof-compact-neighbourhoods-fg-homology-implies-sigma-compact.md)
now gives the result. $\blacksquare$
