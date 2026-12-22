---
name: Connected finite H-spaces are contractible
kind: implication
hypotheses: [finite, connected, h-space]
conclusion: contractible
status: lean
lean: TopologyByExample.contractibleSpace_of_finite_admitsHSpaceStructure
lean_proof: TopologyByExample.contractibleSpace_of_finite_admitsHSpaceStructure h3
---
## Statement

Every [finite](../properties/finite.md) [connected](../properties/connected.md)
[H-space](../properties/h-space.md) is [contractible](../properties/contractible.md).

## Proof

Pass to the quotient $q$ identifying points with the same open
neighbourhoods. Choose a section $s$ through the homotopy unit $e$.
It is continuous since every open set is saturated for this equivalence.
The product $q(\mu(s(a),s(b)))$ makes the quotient an H-space with unit
$q(e)$. Composing the unit homotopies with $s$ and $q$ gives the required
homotopies fixing $q(e)$. Moreover $sq$ is homotopic to the identity,
since one may switch between the maps immediately after time zero.
Thus it suffices to treat the [T₀](../properties/t0.md) case.

Choose $f:X\to X$ homotopic to the identity with image $A$ of least
possible size. For any $g$ homotopic to the identity, $fgf$ is also
homotopic to the identity and has image contained in $A$, hence equal
to $A$. Thus $fg$ restricts to a permutation of $A$. It is a
homeomorphism there since its inverse is a positive power of itself.

A finite connected space is path connected, as each point has a least
open neighbourhood in which it can be joined to every other point by a
single jump. Hence every left or right translation is homotopic to the
identity by moving its parameter to the unit. For $x,y\in A$, apply the
permutation observation to right translation by $x$ to choose $a\in A$
with $f(\mu(a,x))=y$. Applying it to left translation by $a$ gives a
homeomorphism of $A$ taking $x$ to $y$.

A nonempty finite T₀ space has an isolated point, given by a maximal element
in the order of inclusion of point closures. Thus homogeneity makes
$A$ discrete. It is connected as an image of $X$, so $f$ is constant. $\blacksquare$
