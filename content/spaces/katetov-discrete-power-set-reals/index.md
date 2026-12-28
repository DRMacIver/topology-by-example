---
name: Katětov extension of the discrete power set of the reals
construction:
  operator: katetov-extension
  args: [discrete-power-set-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DiscreteSourceCardinalities.katetov_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DiscreteSourceCardinalities.katetov_nontrivial}
lean:
  type: TopologyByExample.KatetovExtension TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
  module: TopologyByExample.Spaces.KatetovPowerSet
forms:
  subject: the Katětov extension of the discrete power set of the reals
---
## Definition

Take the [Katětov extension](../../operators/katetov-extension.md)
of the [discrete power set of the reals](../discrete-power-set-reals/index.md)
$D$. Each point of $D$ remains isolated. Each added point is a free
ultrafilter $p$ on $D$, with basic neighbourhoods
$\{p\}\cup A$ for $A\in p$.

## Description

This [H-closed space](../../theorems/katetov-extension-h-closed.md)
has a [small diagonal](../../theorems/katetov-extension-discrete-small-diagonal.md).
Every open cover has a
[finite subfamily with dense union](../../theorems/quasi-h-closed-dense-union.md),
so the space is weakly Lindelöf. But it has
[$2^{\mathfrak c}$](../discrete-power-set-reals/cardinality-c.md)
isolated points, which
[rules out a $G_\delta$ diagonal](../../theorems/weakly-lindelof-gdelta-diagonal-isolated-bound.md).
Since $D$ is uncountable the extension also
[fails strong star-Lindelöfness](../../theorems/katetov-extension-discrete-strongly-star-lindelof.md).
