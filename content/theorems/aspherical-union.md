---
name: Whitehead’s union theorem with disconnected pieces
kind: general
concerns: {properties: [aspherical, locally-path-connected, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.AsphericalUnion.asphericalSpace_of_semilocal
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md).
Suppose each point has a neighbourhood in which any two paths with
the same endpoints are homotopic in $X$ relative to those endpoints.

Let $X=U\cup V$ be an open cover. Suppose $U,V,U\cap V$ are
[aspherical](../properties/aspherical.md) and that each inclusion into
$X$ induces an injection on fundamental groups at every choice of
basepoint. Then $X$ is aspherical.

## Proof

Fix $x\in X$. Its path component is open and has a simply connected
cover $E$, constructed from endpoint-preserving homotopy classes of
paths starting at $x$. The local path hypothesis makes the endpoint
map a covering over this component.

For $S$ equal to $U,V$ or $U\cap V$, consider a loop in the preimage
of $S$. It projects to a loop in $S$ nullhomotopic in $X$, hence
nullhomotopic in $S$ by injectivity. The contraction lifts. All higher
homotopy groups of the preimage vanish by covering invariance and
asphericity of $S$. Each path component of the preimage therefore has
trivial positive homology by the Hurewicz theorem, and so does the
whole preimage since each singular simplex lies in one path component.

Mayer–Vietoris now gives $H_n(E;\mathbb Z)=0$ for $n\ge 2$, and
simple connectivity gives $H_1(E;\mathbb Z)=0$. A
[simply connected acyclic space is aspherical](acyclic-simply-connected-implies-aspherical.md).
The higher homotopy groups of $E$ at a lift of $x$ are those of
$X$ at $x$. $\blacksquare$
