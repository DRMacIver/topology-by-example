---
name: Proper surjections preserve second countability
kind: general
concerns:
  properties: [second-countable, compact]
status: lean
lean: TopologyByExample.secondCountable_of_proper_surjective
---
## Statement

Let $f:X\to Y$ be a continuous closed surjection with compact fibres.
If $X$ is second countable, so is $Y$.

## Proof

For each finite union $U$ of members of a fixed countable base of
$X$, put
$$
V_U=Y\setminus f(X\setminus U).
$$
These countably many sets are open. For $y\in W$ with $W$ open in
$Y$, cover the compact fibre over $y$ by finitely many basic open
sets contained in $f^{-1}(W)$ and take their union $U$. Then
$y\in V_U$. Every point of $V_U$ has its entire nonempty fibre
in $U$, so $V_U\subseteq W$. $\blacksquare$
