---
name: An incomplete bounded metric with the usual real topology
kind: general
status: lean
lean: TopologyByExample.CompressedRealMetric.metric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 8, p. 152'}
---
## Statement

The formula
$$\delta(x, y) = \left|\frac{x}{1 + |x|} - \frac{y}{1 + |y|}\right|$$
defines an incomplete metric on $\mathbb{R}$ whose induced topology is the usual topology on $\mathbb{R}$.

## Proof

Define $f : \mathbb{R} \to (-1, 1)$ by $f(x) = x / (1 + |x|)$ and $g : (-1, 1) \to \mathbb{R}$ by $g(t) = t / (1 - |t|)$. Direct substitution shows that $f$ and $g$ are mutual inverses, and both are continuous with respect to the usual topologies on $\mathbb{R}$ and $(-1, 1)$, so $f$ is a homeomorphism from $\mathbb{R}$ onto $(-1, 1)$.

Since $\delta(x, y) = |f(x) - f(y)|$, non-negativity, symmetry, and the triangle inequality for $\delta$ follow immediately from those for the usual absolute value on $\mathbb{R}$, and $\delta(x, y) = 0$ if and only if $x = y$ because $f$ is injective. Thus $\delta$ is a metric on $\mathbb{R}$, and $f$ is an isometry from $(\mathbb{R}, \delta)$ onto $(-1, 1)$ with its usual metric. Because $f$ is a homeomorphism with respect to the usual topology on $\mathbb{R}$, the metric topology induced by $\delta$ coincides with the usual topology on $\mathbb{R}$.

If $(\mathbb{R}, \delta)$ were complete, its isometric image $(-1, 1)$ would be a complete subspace of $\mathbb{R}$ and therefore closed in $\mathbb{R}$. This is false because $1 \in \overline{(-1, 1)} \setminus (-1, 1)$. Hence $\delta$ is incomplete. $\blacksquare$

Because $f$ takes values in $(-1, 1)$, the metric $\delta$ is bounded: $\delta(x, y) < 2$ for all $x, y \in \mathbb{R}$.
