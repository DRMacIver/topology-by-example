---
value: false
status: lean
lean: TopologyByExample.ThinDeletion.torus_not_compactOpenHomeoGroup
lean_proof: 'TopologyByExample.ThinDeletion.torus_not_compactOpenHomeoGroup Cardinal.continuum'
---
The [torus](../torus/index.md) is Hausdorff without isolated points. As a homogeneous
finite-dimensional CW-complex it is
[strongly locally homogeneous](../../theorems/cw-complex-finite-dimensional-homogeneous-implies-strongly-locally-homogeneous.md).
It stays connected after the removal of a finite set $F$. Indeed, fix a circle
$\mathbb T\times\{d\}$ that misses $F$. A short horizontal arc missing $F$ joins any
remaining point to a circle $\{c\}\times\mathbb T$ that misses $F$, and this circle meets
$\mathbb T\times\{d\}$. Hence
[composition of homeomorphisms is discontinuous](../../families/nowhere-dense-deletions/results/compact-open-composition.md)
in the compact-open topology of the refinement. $\blacksquare$
