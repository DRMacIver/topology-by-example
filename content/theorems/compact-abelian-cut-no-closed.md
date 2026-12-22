---
name: Fixed cut points in compact spaces without closed points
kind: implication
hypotheses: [compact, abelian-homeomorphism-group, has-cut-point, ~has-closed-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.hfpp_no_closed
---
## Statement

A [compact](../properties/compact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
a [cut point](../properties/has-cut-point.md) and no
[closed point](../properties/has-closed-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be a cut point. Its singleton must be open. Indeed, take
two closed sets separating the complement of $p$. If they cover
the space, connectedness forces their intersection to be $\{p\}$,
contrary to the absence of closed points. Thus their union has
open complement $\{p\}$.

Every point $x$ specialises to some $y$ with an indistinguishable
partner. Otherwise $\overline{\{x\}}$ is compact and T₀, so contains
a closed point, which is closed in the whole space. The transposition
of $y$ and its partner is a homeomorphism. Every homeomorphism
commutes with it and therefore preserves the pair.

Suppose a homeomorphism $f$ moves $p$. Choose open sets $U,V$
separating the complement of $p$, with $f(p)\in V$.
If $x\in U\setminus\{p\}$ belongs to $\overline{\{p\}}$, choose
$y$ as above. Then $y\ne p$ since $\{p\}$ is open. The point $y$
cannot lie in $V$, since that would put $x$ there, so $y\in U$.
Now $f(p)$ specialises to $f(y)$, which is indistinguishable
from $y$. This puts $f(p)$ in $U$ as well as $V$, a contradiction.

Thus $U\setminus\{p\}=U\setminus\overline{\{p\}}$ is open.
Together with $V\cup\{p\}$ it separates the whole space,
a contradiction. $\blacksquare$
