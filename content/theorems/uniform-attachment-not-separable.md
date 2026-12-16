---
name: Uniform ultrafilter attachments are nonseparable
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.separable]]
status: lean
lean: TopologyByExample.UniformAttachment.not_separable
---
## Statement

No [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [separable](../properties/separable.md).

## Proof

The [projection onto the core](uniform-attachment-projection.md) fixes
every core point, so it is surjective. The core is
[not separable](../spaces/uniform-ultrafilter-omega1/separable.md),
whereas [continuous images of separable spaces are separable](continuous-image-separable.md).
$\blacksquare$
