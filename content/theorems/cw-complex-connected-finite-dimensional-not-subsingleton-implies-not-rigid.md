---
name: Non-subsingleton connected finite-dimensional CW-complexes are not rigid
kind: implication
hypotheses:
- cw-complex
- connected
- finite-dimensional
- ~subsingleton
conclusion: ~rigid
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid
---
## Statement

No [connected](../properties/connected.md) [finite-dimensional](../properties/finite-dimensional.md) [CW-complex](../properties/cw-complex.md) with more than one point is [rigid](../properties/rigid.md).

## Proof

By Brouwer's lower bound on the covering dimension of Euclidean cubes, a finite-dimensional CW-complex has bounded cell dimension. Because the space is connected and has more than one point it cannot be $0$-dimensional and discrete, so its maximum cell dimension $N$ satisfies $N \ge 1$. Any open $N$-cell is open in $X$ and homeomorphic to an open $N$-ball, which admits a nontrivial compactly supported autohomeomorphism extending by the identity to $X$. $\blacksquare$
