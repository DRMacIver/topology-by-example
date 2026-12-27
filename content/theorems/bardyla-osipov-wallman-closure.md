---
name: 'Closures of subsets of $H$ in $W_\kappa(H)$'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.closure_image_embed
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Lemma 1", note: 'Restricted to $W_\kappa(H)$.'}
---
## Statement

Let $H$ be a [T₁](../properties/t1.md) space, $\kappa$ an infinite cardinal and $j:H\to W_\kappa(H)$ the [principal embedding](bardyla-osipov-wallman-embedding.md). For every $A\subseteq H$,
$$
 \overline{j(A)}=[\overline A]=\{p\in W_\kappa(H):\overline A\in p\},
$$
where the first closure is in $W_\kappa(H)$ and the second in $H$.

## Proof

If $x\in A$, then $\overline A\in j(x)$. Since $[\overline A]$ is [closed](bardyla-osipov-wallman-pieces.md), it contains $\overline{j(A)}$.

Conversely, let $\overline A\in p$ and take any basic neighbourhood $\langle U\rangle$ of $p$. There is an $F\in p$ with $F\subseteq U$. The members $F$ and $\overline A$ of $p$ intersect, so the open set $U$ meets $\overline A$ and hence meets $A$. For $x\in U\cap A$, the point $j(x)$ belongs to $\langle U\rangle\cap j(A)$. Thus $p\in\overline{j(A)}$. $\blacksquare$
