---
name: 'A zero-set diagonal gives weak continuous Urysohn separation'
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.UrysohnSeparators.weak_of_zero
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, §4 before Theorem 4.1, author copy p. 7'
    note: 'The implication and the quotient that gives the separator.'
---
## Statement

If the diagonal of $X$ is the zero set of a continuous
$f:X^2\to\mathbb R$, then $X$ is
[weakly continuously Urysohn](continuously-urysohn-weakly.md).

## Proof

The diagonal is closed, so $X$ is Hausdorff. For $x\ne y$ use
$$
 \eta((x,y),z)=\frac{|f(x,z)|}{|f(x,z)|+|f(y,z)|}.
$$
The two terms below the fraction bar cannot vanish simultaneously.
Thus $\eta$ is continuous and takes the values zero and one at
$z=x$ and $z=y$, respectively. $\blacksquare$
