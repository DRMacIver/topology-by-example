---
name: Closed extension of the countable power of the first uncountable ordinal
aliases: ['$(\omega_1^{\mathbb{N}})^+$']
construction:
  operator: closed-extension
  args: [omega-one-power]
lean:
  type: "TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)"
  module: TopologyByExample.Operators.ConsolidatedPart01
forms:
  subject: the closed extension of the countable power of the first uncountable ordinal
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md)
$(\omega_1^{\mathbb{N}})^+ = \omega_1^{\mathbb{N}} \cup \{p\}$ of the
[countable power of the first uncountable ordinal](../omega-one-power/index.md):
for a new point $p$, a set is open if it is empty or of the form $U \cup \{p\}$
with $U$ open in $\omega_1^{\mathbb{N}}$.

## Description

The space $\omega_1^{\mathbb{N}}$ is first countable, countably compact and
sequentially compact, but neither Lindelöf nor weakly locally compact, and a
closed extension has each of these properties exactly when the space does:
[first countable](../../theorems/closed-extension-first-countable.md),
[countably compact](../../theorems/closed-extension-countably-compact.md),
[sequentially compact](../../theorems/closed-extension-sequentially-compact.md),
[Lindelöf](../../theorems/closed-extension-lindelof.md) and
[weakly locally compact](../../theorems/closed-extension-weakly-locally-compact.md).
So $(\omega_1^{\mathbb{N}})^+$ is first countable, countably compact and
sequentially compact, but neither Lindelöf nor weakly locally compact, and hence
neither compact, σ-compact nor second countable. It is
[separable](../../theorems/closed-extension-separable.md), since the new point is
dense, and [not Hausdorff](../../theorems/closed-extension-not-t2.md), since
$\omega_1^{\mathbb{N}}$ is nonempty, and therefore not metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md).
