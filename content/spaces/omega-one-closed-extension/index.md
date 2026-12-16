---
name: Closed extension of the first uncountable ordinal
aliases: ['$\omega_1^+$']
construction:
  operator: closed-extension
  args: [omega-one]
lean:
  type: "TopologyByExample.ClosedExtension TopologyByExample.OmegaOne"
  module: TopologyByExample.Operators.ConsolidatedPart01
forms:
  subject: the closed extension of the first uncountable ordinal
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md)
$\omega_1^+ = \omega_1 \cup \{p\}$ of the
[first uncountable ordinal](../omega-one/index.md): for a new point $p$, a set is
open if it is empty or of the form $U \cup \{p\}$ with $U$ open in $\omega_1$.

## Description

The ordinal $\omega_1$ is first countable, countably compact, sequentially
compact and weakly locally compact, but not Lindelöf, and a closed extension has
each of these properties exactly when the space does:
[first countable](../../theorems/closed-extension-first-countable.md),
[countably compact](../../theorems/closed-extension-countably-compact.md),
[sequentially compact](../../theorems/closed-extension-sequentially-compact.md),
[weakly locally compact](../../theorems/closed-extension-weakly-locally-compact.md)
and [Lindelöf](../../theorems/closed-extension-lindelof.md). So $\omega_1^+$ is
first countable, countably compact, sequentially compact and weakly locally
compact, but not Lindelöf, and hence neither compact, σ-compact nor second
countable. It is [separable](../../theorems/closed-extension-separable.md), since
the new point is dense, and [not Hausdorff](../../theorems/closed-extension-not-t2.md),
since $\omega_1$ is nonempty, and therefore not metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md). So
separability, first countability, countable compactness and weak local
compactness together do not imply compactness.
