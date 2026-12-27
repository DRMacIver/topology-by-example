---
name: Functional countability of compact closures
kind: general
concerns: {properties: [projectively-rothberger, pseudocompact, compact, t2, functionally-countable]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.functionallyCountable_closure
---
## Statement

Let $Y$ be [pseudocompact](../properties/pseudocompact.md), $X$ be [projectively Rothberger](../properties/projectively-rothberger.md) and $Z$ be
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md).
If $p:Y\to X$ and $f:X\to Z$ are continuous, then
$K=\overline{f[p[Y]]}$ is
[functionally countable](../properties/functionally-countable.md).

## Proof

Given $g:K\to\mathbb R$ continuous, use the Tietze extension
theorem to extend it to $G:Z\to\mathbb R$, since $K$ is closed in
the normal space $Z$. The range of $G\circ f\circ p$ is
[countable](projectively-rothberger-pseudocompact-real-images.md)
and compact by pseudocompactness. It is therefore closed in
$\mathbb R$. The inverse image of this range under $G$ is a
closed set containing $f[p[Y]]$, hence also $K$. Thus $g$ has
countable range. $\blacksquare$
