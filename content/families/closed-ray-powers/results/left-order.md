---
name: 'An exact threshold for α-left orderings'
order: 3
status: lean
lean: TopologyByExample.RayPowers.left_order_iff
---
## Statement

The power $X$ admits an [$\alpha$-left ordering](../../../theorems/closed-ray-power-injection.md)
if and only if $I$ is countable.

## Proof

*Countably many coordinates.* Embed $I$ into $\mathbb N$ and pad
unused coordinates by a fixed element of $A$. This is a continuous
injection into $A^{\mathbb N}$, so the
[lexicographic argument](../../../theorems/closed-ray-power-injection.md)
gives an $\alpha$-left ordering.

*An $\alpha$-left ordering forces countability.* Choose $a<b$ in $A$.
For $i\in I$ take $p_i$ equal to $a$ at $i$ and $b$ elsewhere.
Any [basic neighbourhood](cylinders.md) $C(p_i,F)$ contains $p_j$
for every $j\notin F$. Thus $i\mapsto p_i$ gives a continuous injection
from the cofinite topology on $I$. The
[cofinite obstruction](../../../theorems/closed-ray-power-cofinite.md)
shows that $I$ is countable. $\blacksquare$
