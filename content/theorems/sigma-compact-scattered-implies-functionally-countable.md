---
name: Real images of σ-compact scattered spaces
kind: implication
hypotheses: [sigma-compact, scattered]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_sigmaCompact_scattered
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[scattered](../properties/scattered.md) space is [functionally countable](../properties/functionally-countable.md).

## Proof

Cover the space by countably many compact subspaces. Each is scattered,
so its [image in the line](compact-scattered-hausdorff-image.md)
under any continuous map is scattered. As a subspace of the line
this image is second countable, hence
[hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md).
Being scattered it is therefore
[countable](hereditarily-lindelof-scattered-implies-countable.md).
The range of the whole map is a countable union of these images. $\blacksquare$
