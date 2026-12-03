---
name: A Cauchy enumeration escaping every point
status: lean
lean: TopologyByExample.BookIllustrations.compressed_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 8, p. 152'}
---
## Statement

For the compatible [compressed metric](../../../theorems/compressed-real-metric.md)
$$\delta(x, y) = \left|\frac{x}{1 + |x|} - \frac{y}{1 + |y|}\right|$$
on $\mathbb{R}$, one has $\delta(x, y) \le |x - y|$ for all $x, y \in \mathbb{R}$.
The sequence $(n)_{n \in \mathbb{N}}$ is Cauchy for $\delta$, but has no
cluster point in $\mathbb{R}$.

## Proof

Let $f(x) = x / (1 + |x|)$, so $\delta(x, y) = |f(x) - f(y)|$. For $x, y \ge 0$,
$$|f(x) - f(y)| = \frac{|x - y|}{(1 + x)(1 + y)} \le |x - y|.$$
Replacing $(x, y)$ by $(-x, -y)$ gives the same bound when $x, y \le 0$. If $x$
and $y$ have opposite signs, then $|f(x) - f(y)| = |f(x)| + |f(y)| \le |x| + |y| = |x - y|$.

The map $f$ sends $n \in \mathbb{N}$ to $n / (n + 1) = 1 - 1 / (n + 1)$, which
converges to $1$ in the Euclidean topology on $\mathbb{R}$ and is therefore
Cauchy in the Euclidean metric. Because $\delta(x, y) = |f(x) - f(y)|$, the
sequence $(n)_{n \in \mathbb{N}}$ is Cauchy for $\delta$. If this Cauchy
sequence had a cluster point $x \in \mathbb{R}$, it would converge to $x$ in
the metric $\delta$ (hence in the usual topology), and continuity of $f$ would
give $f(x) = 1$, which is impossible because $f(\mathbb{R}) = (-1, 1)$.
$\blacksquare$
