---
name: Isolated points are dense in feebly compact semi-Hausdorff Rothberger spaces
kind: implication
hypotheses: [semi-hausdorff, feebly-compact, rothberger]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SemiHausdorffSpace.denseIsolatedPoints
---
## Statement

In a [feebly compact](../properties/feebly-compact.md)
[semi-Hausdorff](../properties/semi-hausdorff.md)
[Rothberger](../properties/rothberger.md) space the
[isolated points are dense](../properties/dense-isolated-points.md).

## Proof

Suppose there is a nonempty open set $O$ containing no isolated
point. We construct [adaptive open covers](adaptive-open-cover-selection.md),
starting in state $O$. A state is a nonempty open set $V\subseteq O$.

For each $y\in X$ choose $z\in V$ different from $y$. Take a regular
open neighbourhood $U_y$ of $y$ missing $z$. Then
$V\setminus\overline{U_y}$ is nonempty, since otherwise $V$ would
be contained in the interior of $\overline{U_y}$, which is $U_y$.
The space is [Menger](rothberger-implies-menger.md) and hence has the
[Lindelöf property](menger-implies-lindelof.md). Reduce the cover to
countably many members, repeating terms if
necessary. Choosing $U_y$ makes $V\setminus\overline{U_y}$ the next state.

Adaptive selection gives choices covering the space. By
[feeble compactness](feebly-compact-countable-covers.md) some finite
initial segment has dense union. Yet the state after those choices
is a nonempty open set disjoint from that union. $\blacksquare$
