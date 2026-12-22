---
name: Fixed cut points in Artinian spaces without isolated points
kind: implication
hypotheses: [artinian, abelian-homeomorphism-group, has-cut-point, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.hfpp_no_isolated
---
## Statement

An [Artinian](../properties/artinian.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
a [cut point](../properties/has-cut-point.md) and no
[isolated point](../properties/has-isolated-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Take a cut point $p$ and suppose a homeomorphism $f$ moves it.
Choose open sets $U,V$ separating the complement of $p$, with
$f(p)\in V$. Take also two closed sets separating the
same complement.
If they missed $p$, its singleton would be open. Hence they
cover the whole space, and by connectedness their intersection
is $\{p\}$. In particular $p$ is closed.

Let $K$ be the least open neighbourhood of $p$, which exists
by the descending chain condition. If $K\cap(U\setminus\{p\})$
is nonempty, it contains a minimal nonempty open set $W$.
All points of $W$ are indistinguishable, and there are at
least two of them. Swapping two such points is a homeomorphism.
By commutativity $f$ preserves that pair, which therefore
lies in $f(K)$. This is the least open neighbourhood of $f(p)$,
so both points lie in $V$, contradicting the separation.

Thus $V\cup\{p\}=V\cup K$ is open. Together with the open
set $U\setminus\{p\}$ it separates the whole space,
a contradiction. $\blacksquare$
