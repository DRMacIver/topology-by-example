---
name: Truncation gives an equivalent bounded metric
kind: general
status: lean
lean: TopologyByExample.BoundedMetrics.cappedMetric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 5, pp. 151–152'}
---
## Statement

For any metric space $(X,d)$, the formula
$$\Delta(x,y)=\min\{d(x,y),1\}$$
defines a metric with all distances at most $1$ and the same topology as $d$.
The identity map is a homeomorphism between the two metric spaces.

## Proof

Symmetry and positive definiteness are immediate. To prove the triangle
inequality, write $a=d(x,y)$ and $b=d(y,z)$. If either $a\geq1$ or $b\geq1$,
then $\min\{a,1\}+\min\{b,1\}\geq1\geq\Delta(x,z)$. Otherwise the right-hand
side is $a+b$, which is at least $d(x,z)$ and hence at least $\Delta(x,z)$.

For $0<r\leq1$, the $\Delta$-ball of radius $r$ equals the $d$-ball of radius
$r$. These small balls form neighbourhood bases for both metrics, so the
induced topologies coincide. $\blacksquare$
