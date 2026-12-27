---
name: The δ property and inducing maps with closed range
kind: general
concerns: {properties: [delta-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.of_isInducing
---
## Statement

Let $f:X\to Y$ induce the topology of $X$, and suppose $f(X)$ is closed in $Y$.
If $Y$ has [the Gerlits–Nagy δ property](../properties/delta-space.md), then so does $X$.

## Proof

Every open $U\subseteq X$ has the form $f^{-1}(W)$ for some open $W\subseteq Y$.
Enlarge $W$ by $Y\setminus f(X)$ without changing its inverse image.

Given an open $\omega$-cover $\mathcal U$ of $X$, consider all the open $V$
in $Y$ with $f^{-1}(V)\in\mathcal U$. These sets are proper. For a finite set
$F\subseteq Y$, lift each point of $F\cap f(X)$ once. A member of $\mathcal U$
containing the lifts extends as above to a set containing $F$.
Thus these open $V$ form an $\omega$-cover of $Y$.

If $\mathcal L$ contains $\mathcal U$ and is closed under lower limits,
then $\{B\subseteq Y:f^{-1}(B)\in\mathcal L\}$ contains the new cover and
is closed under lower limits. It contains $Y$ by the δ property, giving
$X\in\mathcal L$. $\blacksquare$
