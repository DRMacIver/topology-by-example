---
name: $S_3$-decorated suspension
arity: 1
lean: TopologyByExample.DecoratedSuspension.S3DecoratedSuspension {arg1}
notation: 'S_{S_3}({arg1})'
phrase: the $S_3$-decorated suspension of {arg1}
---
## Definition

The **$S_3$-decorated suspension** $S_{S_3}(X)$ is obtained from $X$ by adjoining five
new points $p$, $q_0$, $q_1$, $q_2$ and $q_3$, ordered so that $q_0 < q_1$, $q_0 < q_2$
and $q_0 < q_3$ (with $q_1, q_2, q_3$ pairwise incomparable) while $p$ is incomparable
with every $q_i$. A subset $U \subseteq S_{S_3}(X)$ is open if and only if $U \cap X$ is
open in $X$, $U \cap \{p, q_0, q_1, q_2, q_3\}$ is an upper set (meaning $q_0 \in U$
implies $q_1, q_2, q_3 \in U$), and whenever $U$ meets $\{p, q_0, q_1, q_2, q_3\}$ it
contains all of $X$.

Equivalently, $S_{S_3}(X)$ is the left ordinal sum of $X$ with the disjoint union of a
one-point poset $\{p\}$ and the four-point crown poset $V_3$ consisting of a least
element $q_0$ below three incomparable leaves $q_1, q_2, q_3$.

## Notes

Collapsing $V_3$ to a single pole gives a strong deformation retraction onto the
[two-pole extension](two-pole-extension.md) $S(X)$, so $S_{S_3}(X)$ has the same
singular homology and homotopy type as $S(X)$: it is
[simply connected](../theorems/s3-decorated-suspension-simply-connected.md) whenever $X$
is nonempty and path connected, and preserves
[acyclicity](../theorems/s3-decorated-suspension-acyclic.md).

Because $p$ and $q_0$ are the only closed points, and only $q_0$ has points specialising
to it among the adjoined points, every self-homeomorphism fixes $p$ and $q_0$ and
permutes $\{q_1, q_2, q_3\}$ freely. Hence $S_{S_3}(X)$ always has the
[homeomorphism fixed-point property](../theorems/s3-decorated-suspension-homeomorphism-fixed-point-property.md),
and $\operatorname{Homeo}(S_{S_3}(X)) \cong \operatorname{Homeo}(X) \times S_3$, so
its homeomorphism group is
[never abelian](../theorems/s3-decorated-suspension-not-abelian-homeomorphism-group.md).
