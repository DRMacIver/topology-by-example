---
name: Preserving and detecting homology torsion by blowing up around a finite order
kind: general
concerns: {properties: [torsion-free-homology, compact, cw-complex]}
status: lean
lean: TopologyByExample.BlowUp.Around.homology_iff
---
## Statement

Let $P$ be a nonempty finite order with path-connected realisation. For
each multiple $d$ of four greater than $\#P$, the
[blow-up around $P$](../families/order-complex-blow-ups/index.md)
has torsion-free integral homology if and only if $|P|$ does.

## Proof

First form the manifold $M$ of disjoint face pairs. Projection to
the first face admits a [section](../families/manifold-products/values/connected.md)
using a single unused vertex. Thus the integral homology of the
subdivision of $|P|$ is a direct summand of that of $M$.

Conversely if $|P|$ has torsion-free homology, its cohomology
is torsion free as well by finite generation and the universal
coefficient theorem. [Alexander duality and Mayer–Vietoris](../families/manifold-products/values/integral.md)
then give torsion-free homology for $M$. The
[blow-up splitting](blow-up-homology.md) only adds copies of
$\mathbb Z$ in positive degrees. Degree zero is always free.
$\blacksquare$
