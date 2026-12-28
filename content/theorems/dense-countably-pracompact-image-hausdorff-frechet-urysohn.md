---
name: 'Dense countably pracompact images in Hausdorff Fréchet–Urysohn spaces'
kind: general
concerns: {properties: [countably-pracompact, t2, frechet-urysohn]}
status: lean
lean: TopologyByExample.CountablyPracompactSpace.surjective_of_denseRange
---
## Statement

Let $f:X\to Y$ be continuous with dense range. If $X$ is
[countably pracompact](../properties/countably-pracompact.md)
and $Y$ is [Hausdorff](../properties/t2.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then $f$ is onto.

## Proof

Choose a dense set $D\subseteq X$ whose sequences cluster in $X$.
By continuity $f(D)$ is dense in the range, hence in $Y$.
For any $y\in Y$ take a sequence $x_n\in D$ with $f(x_n)\to y$.
Some point $x\in X$ is a cluster point of $(x_n)$, so $f(x)$
is a cluster point of $(f(x_n))$. In a Hausdorff space a convergent
sequence has only its limit as a cluster point, so $f(x)=y$. $\blacksquare$
