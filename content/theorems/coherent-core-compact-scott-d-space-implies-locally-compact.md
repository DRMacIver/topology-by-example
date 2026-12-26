---
name: Coherent core-compact Scott dcpos are locally compact
kind: implication
hypotheses: [coherent, core-compact, scott, d-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CoherentScott.locallyCompactSpace
---
## Statement

A [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is
[locally compact](../properties/locally-compact.md).

## Proof

Write $V\ll U$ if $V\subseteq U$ and every open cover of $U$ has a
finite subfamily covering $V$. Given $x$ in an open set $U$, choose
an open neighbourhood $V$ of $x$ with $V\ll U$. Starting with $U_0=U$,
interpolate to obtain open sets with
$$
V\ll U_{i+1}\ll U_i.
$$
The intersection $K=\bigcap_i U_i$ contains $V$ and is contained in $U$.

If an open cover of $K$ has union $O$, then some $U_i$ lies in $O$.
Indeed, otherwise the closed complement of $O$ meets every $U_i$.
By the [increasing sequence through these opens](coherent-scott-chains.md),
it then meets $K$. Now $U_{i+1}\ll U_i$ gives a finite subfamily
covering $U_{i+1}$ and hence $K$. Thus $K$ is a compact neighbourhood
as required. $\blacksquare$
