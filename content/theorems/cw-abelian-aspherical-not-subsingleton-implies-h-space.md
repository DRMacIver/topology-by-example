---
name: H-space structure on compact connected aspherical CW-complexes with abelian fundamental group and at least two points
kind: implication
hypotheses: [cw-complex, compact, connected, aspherical, abelian-fundamental-group, ~subsingleton]
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.cw_abelian_aspherical_hSpace
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md)
and at least two points [admits an H-space structure](../properties/h-space.md).

## Proof

Having at least two points, the complex $X$ is nonempty. Choose a vertex $e$ of $X$.
Take a [homotopy equivalence to a torus](cw-abelian-aspherical-torus.md)
$f:X\to T$ with homotopy inverse $g$. Translate $f$ so that $f(e)$ is the identity
and adjust $g$ by the inverse translation. The multiplication
$(x,y)\mapsto g(f(x)f(y))$ restricts to $gf$ on both axes through $(e,e)$.
A homotopy from $gf$ to the identity gives a homotopy on the union of the axes,
since the two restrictions agree at $(e,e)$ throughout. The union is a subcomplex
of the product CW-complex, so the homotopy extends over $X\times X$.
The resulting multiplication has $e$ as a strict two-sided unit. $\blacksquare$
