---
value: false
status: lean
lean: TopologyByExample.RudinDowker.not_completelyNormalSpace
references:
- source: mathse-5013612
  locator: answer by Jakobian, 20 December 2024
---
Fix all coordinates except the second and third at $\omega_1$, and restrict the remaining pair to
$$
Y=\{(a,b):a<\omega_2,\ b\leq\omega_2,\ \operatorname{cf}(a),\operatorname{cf}(b)>\aleph_0\}.
$$
The diagonal $D$ and top edge $E=\{(a,\omega_2)\in Y\}$ are disjoint and closed.

Suppose disjoint open sets $U,V$ contain $D,E$. For each $\alpha<\omega_2$ of cofinality $\aleph_1$, choose $f(\alpha)<\alpha$ such that $(f(\alpha),\alpha]^2\cap Y\subseteq U$. These ordinals form a stationary set: every closed unbounded subset contains the supremum of an increasing chain of length $\omega_1$. The pressing-down lemma gives an unbounded set on which $f$ has constant value $\gamma$.

Put $b=\gamma+\omega_1$. A box in $V$ about $(b,\omega_2)$ has second-coordinate lower bound $\delta<\omega_2$. Choose $\alpha$ in the unbounded set above both $b$ and $\delta$. Then $(b,\alpha)$ belongs to both $U$ and $V$, a contradiction. Thus the subspace $Y$ is not normal. $\blacksquare$
