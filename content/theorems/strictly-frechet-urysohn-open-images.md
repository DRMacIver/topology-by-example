---
name: Strict Fréchet–Urysohn selection under open maps
kind: general
concerns: {properties: [strictly-frechet-urysohn]}
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.open_image
---
## Statement

Let $f:X\to Y$ be a continuous open surjection. If $X$ is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md),
then $Y$ is strictly Fréchet–Urysohn.

## Proof

Suppose $y\in\bigcap_n\overline{A_n}$ and choose $x$ with $f(x)=y$.
Every open neighbourhood $U$ of $x$ has open image containing $y$.
Thus $U$ meets each $f^{-1}(A_n)$.
Choose $x_n\in f^{-1}(A_n)$ with $x_n\to x$. Continuity gives
$f(x_n)\to y$, as required. $\blacksquare$
