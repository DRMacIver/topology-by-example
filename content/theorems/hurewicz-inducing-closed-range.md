---
name: Hurewicz selection and inducing maps with closed range
kind: general
concerns: {properties: [hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.of_isInducing
---
## Statement

Let $f:X\to Y$ induce the topology of $X$, and suppose $f(X)$ is closed in $Y$.
If $Y$ has [the Hurewicz property](../properties/hurewicz.md), then so does $X$.

## Proof

We may assume $X$ is nonempty, since the empty space is Hurewicz.
Every open $U\subseteq X$ has the form $f^{-1}(W)$ for some open $W\subseteq Y$.
Enlarge $W$ by $Y\setminus f(X)$ without changing its inverse image. In this way
each indexed open cover of $X$ extends to an indexed open cover of $Y$.
The covers have labels, so the enlarged sets cover all of $Y$.
Use [indexed selections](hurewicz-indexed-selections.md) on $Y$ and retain
the selected labels on $X$. $\blacksquare$
