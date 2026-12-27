---
name: Lindelöf sets in Čech-complete spaces
kind: general
concerns: {properties: [lindelof, cech-complete, compact, t2]}
status: lean
lean: TopologyByExample.CechCompleteSpace.exists_lindelof_superset
---
## Statement

Every [Lindelöf](../properties/lindelof.md) subspace $S$ of a
[Čech-complete](../properties/cech-complete.md) space $Z$ is
contained in a Lindelöf Čech-complete subspace of $Z$.

## Proof

Write $Z=\bigcap_n U_n$ for open sets $U_n$ in a
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $K$. For each $n$ choose a [cozero neighbourhood](lindelof-cozero-neighbourhood.md)
$V_n$ of $S$ contained in $U_n$, say $V_n=\{u_n\ne 0\}$ for
$u_n:K\to\mathbb R$ continuous.

Then $S\subseteq T=\bigcap_n V_n\subseteq Z$. The space $T$
is Čech complete, being a $G_\delta$ in $K$ and hence in its own
closure there. As in the [closed embedding theorem](lindelof-cech-complete-embedding.md),
mapping $z$ to $((1/u_n(z))_n,z)$ embeds $T$ as a closed subspace
of the Lindelöf space $\mathbb R^{\mathbb N}\times K$.
$\blacksquare$
