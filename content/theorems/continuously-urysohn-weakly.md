---
name: 'Continuous Urysohn separation gives joint separation'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.UrysohnSeparators.Strong.weak
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, §4 before and after Theorem 4.1, author copy p. 7'
    note: 'The weak condition there asks only for unequal values. The same affine normalization gives zero and one.'
---
## Statement

Write $P=\{(x,y)\in X^2:x\ne y\}$, the deleted square.
A Hausdorff space $X$ is *continuously Urysohn* if there is a
continuous map $p\mapsto F_p$ from $P$ to the bounded continuous
real functions on $X$, with the uniform norm, such that
$F_{(x,y)}(x)\ne F_{(x,y)}(y)$. It is *weakly continuously Urysohn*
if there is a continuous $\eta:P\times X\to\mathbb R$ with
$\eta((x,y),x)=0$ and $\eta((x,y),y)=1$.

Every continuously Urysohn space is weakly continuously Urysohn.

## Proof

Evaluation $(p,z)\mapsto F_p(z)$ is jointly continuous. For
$\varepsilon>0$ choose $q$ near $p$ so that
$|F_q(w)-F_p(w)|<\varepsilon/2$ for every $w$. Also take $w$
near $z$ so that $|F_p(w)-F_p(z)|<\varepsilon/2$.
The sum bounds the change in evaluation.

For $p=(x,y)$ put
$$
 \eta(p,z)=\frac{F_p(z)-F_p(x)}{F_p(y)-F_p(x)}.
$$
The denominator never vanishes. The two evaluations at $x,y$
give the required values. $\blacksquare$
