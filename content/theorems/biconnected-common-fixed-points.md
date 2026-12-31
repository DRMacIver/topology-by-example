---
name: 'Finitely many nonconstant continuous self-maps of a hyperconnected biconnected T₁ space fix a common dense open set pointwise'
kind: general
concerns:
  properties: [hyperconnected, biconnected, t1, fixed-point-property]
status: lean
lean: TopologyByExample.CantorUltrafilter.common_fixed
---
## Statement

Let $X$ be a [T₁](../properties/t1.md)
[hyperconnected](../properties/hyperconnected.md)
[biconnected](../properties/biconnected.md) space with at least two points.
For any finite family of nonconstant continuous self-maps of $X$,
their common fixed points contain a dense open set.
The maps need not commute.

## Proof

*Reduction to one map.* The dense subsets form an [ultrafilter](biconnected-dense-ultrafilter.md),
and each contains a nonempty open set, necessarily dense. It suffices
to prove that the fixed points of a single map $f$ are dense.

*Colouring the arrows of a map.* Colour $X$ with four colours so that $x$ and $f(x)$ have different
colours whenever $f(x)\ne x$. To impose finitely many of these
requirements, draw their arrows $x\to f(x)$. Some source receives
at most one arrow, by counting. Omit its outgoing arrow and colour
by induction, then recolour that source to avoid the colours at
its target and its possible predecessor. Each requirement is closed
in the compact product of the four-point discrete colour spaces.
The finite intersection property gives a colouring of all of $X$.

*A dense set of fixed points.* One colour class $A$ belongs to the ultrafilter. Its
[inverse image](biconnected-dense-preimages.md) does too, so
$A\cap f^{-1}(A)$ is dense. Every point there has the same colour
as its image, hence is fixed. $\blacksquare$
