---
name: Uniform ultrafilter attachments fail the Lindelöf property
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.lindelof]]
status: lean
lean: TopologyByExample.UniformAttachment.not_lindelof
---
## Statement

No [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [Lindelöf](../properties/lindelof.md).

## Proof

The [projection onto the core](uniform-attachment-projection.md) is
surjective since it fixes the core pointwise. The core is
[not Lindelöf](../spaces/uniform-ultrafilter-omega1/lindelof.md),
whereas [continuous images of Lindelöf spaces are Lindelöf](continuous-image-lindelof.md).
$\blacksquare$
