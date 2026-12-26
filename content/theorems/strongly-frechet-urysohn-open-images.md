---
name: Strong Fréchet–Urysohn selection under open maps
kind: general
concerns: {properties: [strongly-frechet-urysohn]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.open_image
---
## Statement

Let $f:X\to Y$ be a continuous open surjection. If $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
then $Y$ is strongly Fréchet–Urysohn.

## Proof

Suppose the sets $A_n$ decrease and $y\in\bigcap_n\overline{A_n}$ and choose $x$ with $f(x)=y$.
Every open neighbourhood $U$ of $x$ has open image containing $y$.
Thus $U$ meets each $f^{-1}(A_n)$. The inverse images decrease whenever the original sets decrease.
Choose $x_n\in f^{-1}(A_n)$ with $x_n\to x$. Continuity gives
$f(x_n)\to y$, as required. $\blacksquare$
