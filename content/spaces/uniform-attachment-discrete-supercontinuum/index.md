---
name: Uniform ultrafilter attachment to the discrete double power set of the reals
construction:
  operator: ultrafilter-attachment
  args: [discrete-supercontinuum]
lean:
  type: TopologyByExample.UniformAttachment TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
  module: TopologyByExample.Operators.UniformAttachment
forms:
  subject: the uniform ultrafilter attachment to the discrete double power set of the reals
---
## Definition

Let $D=\mathcal P(\mathcal P(\mathbb R))$ be
[discrete](../discrete-supercontinuum/index.md). Take the
[uniform ultrafilter attachment](../../operators/ultrafilter-attachment.md)
$\mathcal U(D)$ with core $A=\omega_1\times\mathbb N$.
A nonempty subset of $A\sqcup D$ is open exactly when its trace on $A$
belongs to the [fixed ultrafilter](../uniform-ultrafilter-omega1/index.md).
There is no restriction on its trace on $D$.

## Description

The space is [hyperconnected](../../theorems/uniform-attachment-hyperconnected.md)
and [biconnected](../../theorems/uniform-attachment-biconnected.md),
with [cardinality greater than $2^{\mathfrak c}$](../../theorems/uniform-attachment-cardinality.md)
because it contains [the whole of $D$](../discrete-supercontinuum/cardinality-at-most-2-to-c.md).
It is [T₁](../../theorems/uniform-attachment-t1.md) and
[anticompact](../../theorems/uniform-attachment-anticompact.md),
so [every convergent sequence is eventually constant](../../theorems/anticompact-t1-implies-sequentially-discrete.md).

The discrete space $D$ is countably metacompact, since its singletons
refine any open cover. Hence $\mathcal U(D)$ is
[countably metacompact](../../theorems/uniform-attachment-countably-metacompact.md).
It has [no countable dispersion set](../../theorems/uniform-attachment-no-countable-dispersion.md).
For the [closed extension of $D$](../closed-extension-discrete-supercontinuum/index.md)
the added point alone disperses the space.
