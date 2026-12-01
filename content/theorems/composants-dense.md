---
name: Composants of continua are dense
kind: general
status: lean
lean: TopologyByExample.dense_composant
references:
- source: nadler-continuum-theory
  locator: 11.14, p. 203
---
## Statement

For a point $x$ of a compact Hausdorff space $X$,
the *composant* $C(x)$ is the union of all proper subcontinua containing
$x$. If $X$ is nondegenerate and connected, every $C(x)$ is dense in $X$.

## Proof

Let $U$ be a nonempty open set. If $x\in U$, the proper singleton
$\{x\}$ already gives a point of $C(x)\cap U$. Otherwise choose a
nonempty open set $V$ with $\overline V\subseteq U$. The component $K$
of $x$ in $X\setminus V$ is compact and connected. It is proper because
it misses the nonempty set $V$. By
[boundary bumping](sierpinski-theorem.md), $K$ meets $\overline V$, and
therefore meets $U$. Since $K\subseteq C(x)$, the composant meets every
nonempty open set. $\blacksquare$
