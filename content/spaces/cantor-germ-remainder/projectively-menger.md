---
value: false
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.not_projectively_menger
lean_proof: TopologyByExample.BoundaryGerms.Assignment.not_projectively_menger TopologyByExample.BoundaryGerms.chosen
---
## Proof

The space has
[dense isolated points](../../theorems/td-locally-countable-baire-imply-dense-isolated-points.md)
since it is locally countable and locally compact Hausdorff.
Their images under the
[continuous bijection](submetrizable.md) to the ordinary
Cantor set are dense and have open fibres. The Cantor set is
nonempty, Polish and has no isolated points. Apply the
[open fibre obstruction](../../theorems/dense-open-fibres-not-projectively-menger.md).
$\blacksquare$
