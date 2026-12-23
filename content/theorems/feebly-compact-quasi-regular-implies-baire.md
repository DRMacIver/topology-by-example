---
name: Feebly compact quasi-regular spaces are Baire
kind: general
status: lean
lean: TopologyByExample.FeeblyCompactBaire.baireSpace
concerns:
  properties: [baire, regular, countably-compact, pseudocompact]
---
## Statement

A space $X$ is *feebly compact* if for every sequence $(V_n)_{n\in\mathbb N}$ of nonempty open sets there is a point each neighbourhood of which meets $V_n$ for infinitely many $n$. It is *quasi-regular* if every nonempty open set contains the closure of a nonempty open set. Every feebly compact quasi-regular space is a [Baire space](../properties/baire.md).

## Proof

Let $D_0,D_1,\dots$ be dense open sets and let $U$ be a nonempty open set. We choose nonempty open sets $V_n$. By quasi-regularity there is a nonempty open set $V_0$ with $\overline{V_0}\subseteq U$. If $V_n$ has been chosen, then $V_n\cap D_n$ is open and not empty, and we choose a nonempty open set $V_{n+1}$ with $\overline{V_{n+1}}\subseteq V_n\cap D_n$.

Let $x$ be a point each neighbourhood of which meets $V_n$ for infinitely many $n$. The sets $V_n$ decrease, so every neighbourhood of $x$ meets every $V_n$. Hence $x\in\overline{V_n}$ for all $n$. So $x\in U$, and $x\in D_n$ for all $n$. $\blacksquare$

In a [regular](../properties/regular.md) space every point of a nonempty open set $U$ has a closed neighbourhood $C\subseteq U$, and the closure of the interior of $C$ lies in $U$. So regular spaces are quasi-regular. In a [countably compact](../properties/countably-compact.md) space choose $x_n\in V_n$ for each $n$. Every neighbourhood of a cluster point of $(x_n)$ meets $V_n$ for infinitely many $n$. So countably compact spaces are feebly compact. Hence the theorem contains the result that [countably compact regular spaces are Baire spaces](countably-compact-regular-implies-baire.md).
