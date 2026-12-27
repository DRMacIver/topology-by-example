---
name: 'Extension with image in the filled hull'
kind: general
concerns: {properties: [compact, locally-connected, normal]}
status: lean
lean: TopologyByExample.FillsJordanCurves.exists_extension
---
## Statement

Let $S$ be a plane set [filling its Jordan curves](jordan-filling-retract.md).
Let $X$ be nonempty, compact, connected and locally connected, embedded
as a closed subspace of a normal space $Y$. Any continuous $f:X\to S$
extends to a continuous $F:Y\to S$ with values in the filled hull
of $f(X)$.

## Proof

The compact connected set $f(X)$ is [locally connected](compact-locally-connected-image.md). Indeed the
surjection onto the image is closed and hence a quotient map, and
components of open sets in the quotient are open by taking inverse
images. The [filled hull construction](jordan-filling-peano.md)
gives a plane retraction onto $\widehat{f(X)}\subseteq S$.

Extend the two real coordinates of $f$ separately by Tietze's theorem
and follow this plane-valued extension by the retraction. $\blacksquare$
