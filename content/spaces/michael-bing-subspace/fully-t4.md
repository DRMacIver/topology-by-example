---
value: false
status: lean
lean: TopologyByExample.BingExampleG.michael_not_fullyT4Space
---
## Proof

Let $\mathcal U$ consist of all open sets meeting $M$ in at most one point.
It covers the space, by the singleton-label cylinders and the isolated points.
Suppose $\mathcal V$ were an open point-star refinement. Choose $V_r\in\mathcal V$
containing $x_r$, and a finite-coordinate cylinder $C_r$ whose intersection with
Michael's subspace is contained in $V_r$.

By [finite-coordinate compatibility](../bing-example-g/results/compatible-cylinders.md),
some full binary vector belongs to infinitely many $C_r$. Choose two distinct
labels $r,s$ among them, and restrict that vector's support to the union of the
two finite coordinate sets. The resulting finite-support point $y$ lies in both
$V_r$ and $V_s$. The point-star condition at $y$ would put both sets in one
member of $\mathcal U$. That member would contain both $x_r$ and $x_s$, a
contradiction. $\blacksquare$
