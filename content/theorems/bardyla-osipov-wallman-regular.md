---
name: 'Regularity of $W_\kappa(H)$ is equivalent to total $\kappa$-normality of $H$'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.regularSpace_iff
concerns:
  properties: [regular, t1]
references:
  - {source: bardyla-osipov-2020, locator: "Proposition 3"}
---
## Statement

Let $H$ be a [T₁](../properties/t1.md) space and $\kappa$ an infinite cardinal. The [Wallman extension](bardyla-osipov-wallman-pieces.md) $W_\kappa(H)$ is [regular](../properties/regular.md) if and only if $H$ is [totally $\kappa$-normal](bardyla-osipov-total-normality.md).

## Proof

*Total $\kappa$-normality gives regularity.* Let $\langle U\rangle$ be a basic neighbourhood of $p$ in $W_\kappa(H)$. Take $F\in p$ with $F\subseteq U$ and $C\subseteq H$ with $|C|\le\kappa$ and $\overline C\in p$. Then $F\cap\overline C$ belongs to $p$. By total $\kappa$-normality choose an open $V$ of $H$ with
$$
 F\cap\overline C\subseteq V\subseteq\overline V\subseteq U.
$$
Now $p\in\langle V\rangle$. Any family with a member inside $V$ contains the closed superset $\overline V$ of that member. Hence
$$
 p\in\langle V\rangle\subseteq[\overline V]\subseteq\langle U\rangle.
$$
The middle set $[\overline V]$ is closed, so each point has a base of closed neighbourhoods.

*Regularity gives total $\kappa$-normality.* Suppose $F$ is closed in $H$, with $F\subseteq\overline C$ for some $|C|\le\kappa$, and let $U$ be open in $H$ with $F\subseteq U$. Then $[F]$ is a closed subset of the [compact set](bardyla-osipov-wallman-pieces.md) $[\overline C]$, and $[F]\subseteq\langle U\rangle$. By regularity each point of $[F]$ has an open neighbourhood with closure inside $\langle U\rangle$. Finitely many suffice to cover $[F]$. Their union $O$ has closure contained in $\langle U\rangle$.

Use the [principal embedding](bardyla-osipov-wallman-embedding.md) $j$ to put $V=j^{-1}(O)$. This is open in $H$, contains $F$ and satisfies
$$
 \overline V\subseteq j^{-1}(\overline O)\subseteq j^{-1}(\langle U\rangle)=U.
$$
This is total $\kappa$-normality. $\blacksquare$
