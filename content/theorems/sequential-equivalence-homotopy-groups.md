---
name: Homotopy groups under bijections preserving sequences
kind: general
concerns:
  properties: [sequential, aspherical, simply-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.SeqEquiv.homotopyMulEquiv
---
## Statement

Let $e\colon X\to Y$ be a bijection preserving convergent sequences
and their limits in both directions. For every $x\in X$ and every
$n\ge1$ there is a group isomorphism
$$\pi_n(X,x)\cong\pi_n(Y,e(x)).$$

## Proof

The cube $[0,1]^n$ and its product with another interval are
metrizable, hence [sequential](../properties/sequential.md).
Postcomposition with $e$ takes continuous maps from these spaces
to continuous maps, since it preserves convergence to every
limit. This respects the constant boundary condition on a
based cube and the corresponding condition on a homotopy.
Postcomposition with $e^{-1}$ gives the inverse on homotopy
classes. Concatenation acts by reparametrising one coordinate on
each of its two halves, so it commutes with postcomposition. $\blacksquare$
