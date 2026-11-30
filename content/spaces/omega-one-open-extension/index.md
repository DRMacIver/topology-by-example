---
name: Open extension of the first uncountable ordinal
aliases: ['$\omega_1^+$']
construction:
  operator: open-extension
  args: [omega-one]
lean:
  type: "TopologyByExample.OpenExtension TopologyByExample.OmegaOne"
  module: TopologyByExample.Operators.OpenExtension
forms:
  subject: the open extension of the first uncountable ordinal
---
## Definition

The space is the [open extension](../../operators/open-extension.md)
$\omega_1^+ = \omega_1 \cup \{p\}$ of the
[first uncountable ordinal](../omega-one/index.md): for a new point $p$, a set is
open if it is empty or of the form $U \cup \{p\}$ with $U$ open in $\omega_1$.

## Description

The ordinal $\omega_1$ is first countable, countably compact, sequentially
compact and weakly locally compact, but not Lindelöf, and an open extension has
each of these properties exactly when the space does:
[first countable](../../theorems/open-extension-first-countable.md),
[countably compact](../../theorems/open-extension-countably-compact.md),
[sequentially compact](../../theorems/open-extension-sequentially-compact.md),
[weakly locally compact](../../theorems/open-extension-weakly-locally-compact.md)
and [Lindelöf](../../theorems/open-extension-lindelof.md). So $\omega_1^+$ is
first countable, countably compact, sequentially compact and weakly locally
compact, but not Lindelöf, and hence neither compact, σ-compact nor second
countable. It is [separable](../../theorems/open-extension-separable.md), since
the new point is dense, and [not Hausdorff](../../theorems/open-extension-not-t2.md),
since $\omega_1$ is nonempty, and therefore not metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md). So
separability, first countability, countable compactness and weak local
compactness together do not imply compactness.
