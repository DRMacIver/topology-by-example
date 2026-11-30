---
name: Open extension of the countable power of the first uncountable ordinal
aliases: ['$(\omega_1^{\mathbb{N}})^+$']
construction:
  operator: open-extension
  args: [omega-one-power]
lean:
  type: "TopologyByExample.OpenExtension (ℕ → TopologyByExample.OmegaOne)"
  module: TopologyByExample.Operators.OpenExtension
forms:
  subject: the open extension of the countable power of the first uncountable ordinal
---
## Definition

The space is the [open extension](../../operators/open-extension.md)
$(\omega_1^{\mathbb{N}})^+ = \omega_1^{\mathbb{N}} \cup \{p\}$ of the
[countable power of the first uncountable ordinal](../omega-one-power/index.md):
for a new point $p$, a set is open if it is empty or of the form $U \cup \{p\}$
with $U$ open in $\omega_1^{\mathbb{N}}$.

## Description

The space $\omega_1^{\mathbb{N}}$ is first countable, countably compact and
sequentially compact, but neither Lindelöf nor weakly locally compact, and an
open extension has each of these properties exactly when the space does:
[first countable](../../theorems/open-extension-first-countable.md),
[countably compact](../../theorems/open-extension-countably-compact.md),
[sequentially compact](../../theorems/open-extension-sequentially-compact.md),
[Lindelöf](../../theorems/open-extension-lindelof.md) and
[weakly locally compact](../../theorems/open-extension-weakly-locally-compact.md).
So $(\omega_1^{\mathbb{N}})^+$ is first countable, countably compact and
sequentially compact, but neither Lindelöf nor weakly locally compact, and hence
neither compact, σ-compact nor second countable. It is
[separable](../../theorems/open-extension-separable.md), since the new point is
dense, and [not Hausdorff](../../theorems/open-extension-not-t2.md), since
$\omega_1^{\mathbb{N}}$ is nonempty, and therefore not metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md).
