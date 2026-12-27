---
name: Fixed points after adding two odd generators to a blow-up
kind: general
concerns: {properties: [homeomorphism-fixed-point-property, compact, rationally-acyclic, cw-complex]}
status: lean
lean: TopologyByExample.BlowUp.Handle.fixed_prod
---
## Statement

In the [comparison of blow-ups](blow-up-sphere-product-homology.md)
assume that $T$ is path connected, $n$ is even and $k,l$ are
distinct odd numbers. Suppose the positive rational homology of
$B$ is one-dimensional in the even degrees through $2n$ and
zero elsewhere. Then for every rationally acyclic compact CW
complex $Y$, every homeomorphism of $T\times Y$ fixes a point.

## Proof

The [homology comparison](blow-up-sphere-product-homology.md)
adds one generator in each of two previously empty degrees
$k,l$. The rational Betti numbers of $T$ are all at most one
and $\chi(T)=1+n-2=n-1$ is odd. The [finite cell structure](../families/odd-sphere-blow-ups/values/cw.md)
on the blow-up retains the exterior cells and uses the marked
vertex of the cylinder to attach the exceptional cells. The space $T$ is compact since both
the connected sum and the blow-up are finite unions of compact
images. Apply the [parity theorem with an acyclic factor](odd-euler-acyclic-product.md).
$\blacksquare$
