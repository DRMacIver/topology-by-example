---
name: 'Higher homology'
status: lean
lean: TopologyByExample.MandelbrotExterior.subsingleton_higherHomology
order: 6
---
## Statement

For each commutative ring $R$ and every $n\ge2$, $H_n(E;R)=0$.

## Proof

Use the retraction and cover from the [first homology calculation](first-homology.md).
The two arcs and their intersection have zero homology in every positive degree,
so the Mayer–Vietoris terms on either side of $H_n$ vanish. $\blacksquare$
