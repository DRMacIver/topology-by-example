---
name: 'Compact open cuts'
order: 2
status: lean
lean: TopologyByExample.OrdinalPatches.System.base_profile
---
## Statement

The sets
$$
K_\alpha,\qquad K_\alpha\cap(\beta,\alpha]\quad(\beta<\alpha)
$$
form a base $\mathcal B$ of compact open sets in $X(K)$ of
cardinality at most $\aleph_1$.

## Proof

The [patches](patches.md) are compact and open.
The ordinal ray $(\beta,\omega_1)$ is clopen since
$[0,\beta]$ is [open](../../../spaces/omega-one/results/closed-initial-segments-open.md).
Cutting a patch by this ray preserves compactness and openness.
An ordinary neighbourhood of $\alpha>0$ contains $(\beta,\alpha]$
for some $\beta<\alpha$. At $0$ the patch is a singleton.
The definition of $X(K)$ now gives the base assertion.
Only pairs of countable ordinals are needed as indices. $\blacksquare$
