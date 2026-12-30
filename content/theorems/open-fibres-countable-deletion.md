---
name: 'Moving the values on countably many open fibres'
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.BoundaryGerms.shift
---
## Statement

Let $f:X\to Y$ be a continuous surjection onto a
[metrizable](../properties/metrizable.md) space. Suppose
$D\subseteq Y$ is countable, $Y\setminus D$ is dense and
$f^{-1}(d)$ is open for every $d\in D$. There is a continuous
surjection $g:X\to Y\setminus D$ agreeing with $f$ wherever
$f$ takes a value outside $D$.

## Proof

Choose a compatible metric and an injection $e:D\to\mathbb N$.
For each $d\in D$ choose $b_d\in Y\setminus D$ within distance
$1/(e(d)+1)$ of $d$. Send the entire fibre over $d$ to $b_d$
and retain the other values. Surjectivity follows since every
value outside $D$ is retained.

On an open fibre this map is locally constant. Elsewhere,
given $\varepsilon>0$, only finitely many exceptional values
move by distance at least $\varepsilon/2$. Choose a neighbourhood
where $f$ avoids all of these and stays within $\varepsilon/2$
of its value at the given point. The new map stays within
$\varepsilon$ there. $\blacksquare$
