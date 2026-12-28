---
name: 'The countable-domain threshold'
order: 7
status: lean
lean: TopologyByExample.OrdinalFunction.countability
---
## Statement

Each of the following properties of $H_\alpha(G)$ holds if and only
if $\alpha=0$.

- Metrizability, second countability and separability.
- [Countable $\pi$-character](../../../properties/countable-pi-character.md).
- [Normality](../../../properties/normal.md),
  [countable paracompactness](../../../properties/countably-paracompact.md)
  and [realcompactness](../../../properties/realcompact.md).

## Proof

*The countable domain gives all seven properties.* If $\alpha=0$,
$K$ is countable. The group is a subspace of a countable product
of [second countable](../../../theorems/separable-metrizable-implies-second-countable.md)
metrizable spaces. It is therefore second countable and metrizable,
hence separable with countable $\pi$-character. A metric space is
[paracompact](../../../theorems/metrizable-implies-paracompact.md),
so [normal](../../../theorems/paracompact-t2-implies-normal.md)
and [countably paracompact](../../../theorems/paracompact-implies-countably-paracompact.md).
Second countability gives the Lindelöf property, which together
with complete regularity and Hausdorffness gives
[realcompactness](../../../theorems/completely-regular-t0-lindelof-implies-realcompact.md).

*Each property forces a countable domain.* If $\alpha>0$, both
[density and $\pi$-character](invariants.md) are uncountable.
This rules out the first four properties. The
[initial-segment indicators](indicators.md) up to the first uncountable
ordinal satisfy the [closure condition](closures.md) that
[rules out the last three](../../../theorems/closed-discrete-large-closures.md).
$\blacksquare$
