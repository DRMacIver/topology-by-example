---
name: Greatest lower bounds in completely normal ultraconnected Artinian spaces
kind: general
concerns:
  properties: [artinian, completely-normal, ultraconnected]
status: lean
lean: TopologyByExample.PointedContractions.exists_common_specialization
---
## Statement

In a [completely normal](../properties/completely-normal.md)
[ultraconnected](../properties/ultraconnected.md)
[Artinian space](../properties/artinian.md), each pair of points has a
greatest lower bound in the specialisation preorder, where $x \leq y$
means $x \in \overline{\{y\}}$.

## Proof

For points $a,b$, the common lower bounds form the nonempty set
$\overline{\{a\}} \cap \overline{\{b\}}$, by ultraconnectedness.
[Any two of these bounds are comparable](completely-normal-comparable-specialisations.md)
since both lie in the closure of $a$.

The space is [Alexandrov](artinian-implies-alexandrov.md), so each $x$
has a least open neighbourhood $U_x=\{y \mid x \leq y\}$. Among the
common lower bounds choose $z$ with $U_z$ minimal under inclusion,
using the Artinian hypothesis. If $t$ is any common lower bound,
either $t \leq z$ or $z \leq t$. In the latter case
$U_t \subseteq U_z$, so $U_t=U_z$ by minimality and again $t \leq z$.
Thus $z$ is a greatest lower bound. $\blacksquare$
