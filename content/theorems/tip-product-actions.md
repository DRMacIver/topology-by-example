---
name: Independent actions after collapsing closed fibres
kind: general
concerns:
  properties: [artinian, finite, t0, connected, has-closed-point, rigid,
    abelian-homeomorphism-group, finite-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.TipProduct.actions
---
## Statement

Let $F$ be a nonempty connected finite T₀ space and $Y$ an
[Artinian](../properties/artinian.md) T₀ space. As in the
[construction with two tips](tip-product-homotopy.md), form
$E$ from the open product $F\times D$ and a single tip over each
closed point of $Y$, now allowing any number of closed points.
Here $D$ is the subspace of nonclosed points of $Y$.

Suppose $D$ is nonempty and connected, with
[initial chains](product-parallel-initial-chains.md) of length
$|F|+2$ at its minimal points. Then the homeomorphism group of
$E$ is the direct product of those of $F$ and $Y$. The pair
$(f,g)$ acts by $(x,d)\mapsto(f(x),g(d))$ on the open product
and by $t\mapsto g(t)$ on the tips.

## Proof

Each pair gives a homeomorphism by the definition of the topology.
The action on the open product determines $f$ and the restriction
of $g$ to $D$. Its action on the tips determines $g$ everywhere
else. For each $x\in F$ there is a continuous
section of the projection $E\to Y$ taking $d$ to $(x,d)$ on
$D$ and taking tips to tips. Indeed it preserves specialisation
and $Y$ is Alexandrov. The tips are closed and no point in the
open product is closed, by taking the inverse image under its
section.

A homeomorphism $e$ of $E$ therefore preserves the open product.
Its restriction [permutes the vertical lines](product-parallel-initial-chains.md).
Thus the first coordinate is given by a homeomorphism of $F$.
For each $d$ the second coordinate of $e(x,d)$ is
[locally constant](product-parallel-chain-actions.md) in $x$,
hence constant. Projecting the image of a section back to $Y$
therefore gives a continuous map $g$ independent of the chosen
section, and $e^{-1}$ supplies its inverse. This yields the
required factorisation. $\blacksquare$
