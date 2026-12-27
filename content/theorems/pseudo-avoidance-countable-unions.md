---
name: Simultaneous pseudo-deformations off countably many closed sets
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.pseudoAvoids_iUnion
---
## Statement

Let $S=\bigcup_{i\ge 0} S_i$ be nonempty, with each $S_i$ closed
in a compact metric space $X$. If there is a
[pseudo-deformation](pseudo-unstable-point-criterion.md) off each
$S_i$, then there is one off $S$.

## Proof

Write $e$ for the identity and $d$ for the uniform metric on
$C(X,X)$. Choose indices $i_n$ in which every $i$ occurs infinitely
often. Start with $r_0=1$. Given $r_n>0$, choose a compact connected
family $K_n$ in the $r_n/2$-ball about $e$ containing $e$ and some
$f_n$ missing $S_{i_n}$. Such a family is obtained by restricting
the given pseudo-deformation to a small subcontinuum of its parameter
space. Take $0<r_{n+1}\le r_n/2$ so small that all maps within
distance $r_{n+1}$ of $f_n$ still miss $S_{i_n}$.

Since $d(f_n,e)\le r_n-r_{n+1}$, the
[infinite composition estimates](infinite-composition-tails.md)
give maps $g_n$ with
$$
g_n=g_{n+1}\circ f_n,\qquad d(g_n,e)\le r_n,\qquad
d(g_n,f_n)\le r_{n+1}.
$$
Each $g_n$ misses $S_{i_n}$. The images $g_n(X)$ increase with $n$,
so every $g_n$ misses every $S_i$.

The family $\{g_{n+1}\circ k:k\in K_n\}$ is compact and connected,
contains $g_n$ and $g_{n+1}$, and consists of maps missing $S$.
Each map in it has distance at most $r_{n+1}+r_n/2\le r_n$ from $e$.
The union of these families is connected, with $e$ in its closure,
and adjoining $e$ makes it compact. Evaluation on this parameter space
gives a pseudo-deformation off $S$. $\blacksquare$
