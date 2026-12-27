---
name: 'Homotopy type for a contractible group'
order: 3
status: lean
lean: TopologyByExample.WeakProduct.Switch.homotopy_type
---
## Statement

If $G$ is contractible then $M(G,I,L)$ is homotopy equivalent
to the [weak product](../../../theorems/weak-products-normality.md)
of discrete pairs $\{0,1\}$ indexed by $I$ with centre $\chi_L$.

## Proof

Record a $1$ at each active coordinate and a $0$ elsewhere.
In the other direction replace $1$ by the identity of $G$ and
$0$ by $\star$. Both maps are continuous coordinatewise. Reading
the bits after this replacement gives the original bits. The
other composite is homotopic to the identity by the
[deformation](deformation.md) with $x=b$. $\blacksquare$
