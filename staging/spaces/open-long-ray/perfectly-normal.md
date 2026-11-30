---
value: false
status: lean
lean: TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
---
Let $P = \{\alpha \in \omega_1 : \alpha > 0\}$, with the subspace topology of $\omega_1$, and let
$g : P \to M$ be $g(\alpha) = (\alpha, 0)$.
[The open sets of $P$ are exactly the preimages of the open sets of $M$](results/positive-ordinals-embed.md),
so if $M$ were perfectly normal, so would be $P$, since
[subspaces of perfectly normal spaces are perfectly normal](../../theorems/subspace-perfectly-normal.md).

But $P$ is not perfectly normal. Its subspace topology is the order topology of its order, since it is
a ray of $\omega_1$. It is a nonempty well-ordered set without a greatest element, as
$\alpha < \alpha + 1$. A countable subset of $P$ has an upper bound $\mu$ in $\omega_1$, since
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md),
and then $\mu + 1 \in P$ is an upper bound in $P$. So $P$ is not perfectly normal, by the theorem that
[a well order in which countable sets are bounded is not perfectly normal](../../theorems/well-order-not-perfectly-normal.md).
$\blacksquare$
