---
name: Pikul's dichotomy for connected regular locally orderable spaces
kind: general
status: lean
lean: TopologyByExample.OrderedRecognition.loop
concerns:
  properties: [connected, regular, locally-orderable, linearly-orderable, compact, has-cut-point]
references:
- {source: pikul-2020-locally-ordered, locator: "Theorem 3.6"}
---
## Statement

A [connected](../properties/connected.md),
[regular](../properties/regular.md),
[locally orderable](../properties/locally-orderable.md) space $X$ is
either [linearly orderable](../properties/linearly-orderable.md) or
obtained from a nondegenerate compact connected linearly ordered space
by identifying its two endpoints. In the second case the identified
point can be any prescribed $p\in X$.

## Proof

Suppose that $X$ admits no compatible linear order. It is
[compact](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md)
and has [no cut point](regular-locally-orderable-cut-point-implies-linearly-orderable.md).
Fix $p\in X$. The punctured space $Y=X\setminus\{p\}$ is connected
and noncompact. It is locally orderable, since we can take connected
open neighbourhoods contained in $Y$ inside ordered charts of $X$.
Hence $Y$ admits a compatible linear order. A first or last point of
$Y$ would be a local endpoint of $X$, forcing $X$ to be linearly
orderable by the [compact endpoint argument](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md).

Adjoin a least element and a greatest element to $Y$. Its order was
dense and every nonempty bounded-above subset had a supremum, both
by connectedness. Since there were no endpoints, the extended order
is dense and complete, giving a compact connected ordered space $A$.

Map both new endpoints to $p$ and each old point to itself. An open
set missing $p$ has open preimage because $Y$ is open in $A$. If an
open set contains $p$, the preimage of its complement is a compact
subset of $Y$ and hence closed in $A$. Thus the map is continuous.
It is a quotient map because $A$ is compact and $X$ is Hausdorff.
$\blacksquare$
