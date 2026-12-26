---
name: Blowing up a manifold around a rationally acyclic order complex
kind: general
concerns: {properties: [rationally-acyclic, fixed-point-property, compact, cw-complex, homogeneous]}
status: lean
lean: TopologyByExample.BlowUp.Around.fixed
---
## Statement

Let $P$ be a finite partially ordered set whose order complex is
rationally acyclic. Let $d$ be any multiple of four strictly greater
than $\#P$. Form the [manifold of disjoint face pairs](../families/order-complex-blow-ups/index.md)
in dimension $d$ and blow up the centre of a simplex of top
dimension. Every continuous self-map of the result has a fixed point.

## Proof

Write $K$ for the order complex on the enlarged set of $d+3$
vertices. The added vertices occur in no face of $K$. The
[ambient sphere and duality argument](../families/manifold-products/values/integral.md)
works with this many vertices. It gives
$\widetilde H_j(K^*;\mathbb Q)\cong
\widetilde H^{d-j}(K;\mathbb Q)=0$ in positive degrees.
The dual contains all edges since at least four vertices are
unused, so it is connected too.

The sphere $S^{d+1}$ of all disjoint nonempty pairs splits into
two subcomplexes homotopy equivalent to $K$ and $K^*$ respectively.
Their intersection is the manifold of pairs $M$. Thus the
Mayer–Vietoris boundary gives an isomorphism
$H_{j+1}(S^{d+1};\mathbb Q)\cong H_j(M;\mathbb Q)$ for $j>0$.
The [chart construction](../families/manifold-products/values/homogeneous.md)
gives dimension $d$. Blowing up a top simplex gives a
[connected](../families/order-complex-blow-ups/values/connected.md)
[finite CW complex](../families/order-complex-blow-ups/values/cw.md).
Apply the [fixed-point theorem for blow-ups](blow-up-rational-sphere-fixed.md)
with $n=d/2$. $\blacksquare$
