---
name: 'Failure of normality on a doubled order'
order: 13
status: lean
lean: TopologyByExample.OrdinalTail.double_non_normal
when: [double, long]
---
## Statement

Suppose $\operatorname{cf} I>\aleph_1$ and $I$ is the ordinal
sum of two isomorphic nonempty intervals. Then $G$ is not normal.

## Proof

Let $p$ start the second interval $A$ and let $e$ be an order
isomorphism from the first interval to $A$. In the
[ambient group](ambient.md) $E$ put $u=\{\infty\}$ and consider
$$
F=\{t_a:a\in A\},\qquad
H=\{t_{e^{-1}(a)}+t_p+t_a:a\in A\}.
$$
Every element of $H$ meets the first interval and no element of
$F$ does. The space $F\cup\{u\}$ is Lindelöf by the
[argument for the enlarged generators](ambient.md), applied to
$A$. Its image $H\cup\{u\}$ under the following map is also
Lindelöf. On the first interval read the value at the corresponding
coordinate under $e$, leaving all other values fixed. This is
continuous since each output test reads only countably many
coordinates, and fixes $u$.

These two enlarged sets are
[closed in $E$](../../../theorems/p-space-lindelof-subsets-closed.md),
so $F$ and $H$ are closed in $G$. The point $u$ belongs to the
closure of $F$ by cofinality and hence to the closure of $H$ by
continuity. Normality would give a continuous real function on $G$
zero on $F$ and one on $H$. Its [extension to $E$](extension.md)
would have both values at $u$. $\blacksquare$
