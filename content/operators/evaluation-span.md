---
name: Evaluation span
arity: 1
lean: TopologyByExample.EvaluationSpan {arg1}
notation: 'E({arg1})'
phrase: the evaluation span of {arg1}
---
## Definition

For $x\in X$ let $e_x$ be evaluation at $x$, so $e_x(f)=f(x)$ for each
continuous real-valued function $f$ on $X$. The **evaluation span** $E(X)$
is the real linear span of the $e_x$ in the product
$\mathbb R^{C(X,\mathbb R)}$, with the subspace topology.
Thus each element has the form
$$
f\longmapsto\sum_{j=1}^{n} a_j f(x_j)
$$
for finitely many real coefficients $a_j$ and points $x_j\in X$.
