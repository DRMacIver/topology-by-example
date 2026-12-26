---
name: The γ property and inducing maps with closed range
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_isInducing
---
## Statement

Let $f:X\to Y$ induce the topology of $X$, and suppose $f(X)$ is closed in $Y$.
If $Y$ has [the Gerlits–Nagy γ property](../properties/gamma-space.md), then so does $X$.

## Proof

Every open $U\subseteq X$ has the form $f^{-1}(W)$ for some open $W\subseteq Y$.
Enlarge $W$ by $Y\setminus f(X)$ without changing its inverse image.

Given an open $\omega$-cover $\mathcal U$ of $X$, consider all the open $V$
in $Y$ with $f^{-1}(V)\in\mathcal U$. These sets are proper. For a finite set
$F\subseteq Y$, lift each point of $F\cap f(X)$ once. A member of $\mathcal U$
containing the lifts extends as above to a set containing $F$.
Thus these open $V$ form an $\omega$-cover of $Y$.

Choose a $\gamma$-subcover and list countably many distinct members.
Their inverse images eventually contain each point of $X$.
Since each inverse image is proper, no one of them recurs infinitely often,
so their range is a $\gamma$-subcover of $\mathcal U$. $\blacksquare$
