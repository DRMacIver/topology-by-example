---
name: 'Countable closed refinements'
order: 19
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.refinement
---
## Statement

Every countable open cover of $X$ admits a countable closed
refinement that covers $X$. If $Y$ is regular, we can take the
refinement clopen.

## Proof

List the cover with repetitions and apply the
[exception lemma](exceptions.md) to the complements. At each
exceptional point choose a [clopen cut](coordinates.md) inside
a cover member. Each other point $(a,y)$ lies in a product
rectangle $[a|m]\times U_n(y)$ inside a cover member.

For each $y,n$ choose a closed set $V_n(y)$ containing $y$ inside
$U_n(y)$. A singleton suffices in general. For regular $Y$ use
[metrizability](../../../theorems/regular-t2-second-countable-implies-metrizable.md),
since $Y$ is countable and first countable. Choose a small positive
radius different from all distances to $y$, making the corresponding
ball clopen. Take all rectangles $[a|m]\times V_n(y)$ lying inside
a cover member. There are countably many since only countably many
cylinders occur. Continuity of the coordinates gives the required
closed or clopen sets. $\blacksquare$
