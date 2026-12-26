---
name: The γ property for countably many images of one space
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_countable_images
---
## Statement

Let $X$ have [the Gerlits–Nagy γ property](../properties/gamma-space.md). If $Y$ is the union of the ranges
of a countable family of continuous maps $f_i:X\to Y$, then $Y$ has the same property.

## Proof

Let $I_n$ be increasing finite sets exhausting the indices.
For an open $\omega$-cover $\mathcal U$ of $Y$ put
$$
V_n(U)=\bigcap_{i\in I_n}f_i^{-1}(U),\qquad U\in\mathcal U.
$$
For each finite $F\subseteq X$ some $U$ covers $\bigcup_{i\in I_n}f_i(F)$,
so $F\subseteq V_n(U)$. Apply [labelled diagonal selection](gamma-indexed-open-families.md)
to choose $U_n$ with every $x$ in $V_n(U_n)$ eventually.
Each $y=f_i(x)$ is then in $U_n$ eventually, since $i\in I_n$ eventually.
No proper member can recur infinitely often, so the $U_n$ form a $\gamma$-cover. $\blacksquare$
