---
name: Two compact sets whose intersection is not compact
order: 2
status: lean
lean: TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
---
## Statement

The sets $X \setminus \{1^*\}$ and $X \setminus \{1\}$ are compact, and their intersection
$X \setminus \{1, 1^*\}$ is not.

## Proof

By the result that [removing an endpoint leaves a copy of $I$](removing-an-endpoint.md), each of the
two sets is homeomorphic to the compact space $I$, so it is compact. Their intersection is
$\varphi_0([0, 1))$, and $\varphi_0$ is a homeomorphism of $I$ onto $X \setminus \{1^*\}$, so the
intersection is homeomorphic to $[0, 1)$. That set is not compact: it is not closed in the
Hausdorff space $I$, as $1$ lies in its closure. $\blacksquare$
