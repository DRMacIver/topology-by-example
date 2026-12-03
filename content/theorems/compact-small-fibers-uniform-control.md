---
name: Uniform control from small fibres on a compact domain
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
references:
  - {source: nadler-continuum-theory, locator: "2.33, pp. 31–32"}
---
## Statement

Let $X$ be a compact metric space, let $Y$ be a metric space, let $f : X \to Y$ be continuous, and let $\varepsilon \in \mathbb{R}$. Suppose that $d_X(x, y) < \varepsilon$ whenever $f(x) = f(y)$. Then there is $\delta > 0$ such that
$$d_Y(f(x), f(y)) < \delta \quad \Longrightarrow \quad d_X(x, y) < \varepsilon$$
for all $x, y \in X$.

## Proof

The set $K = \{(x, y) \in X^2 : d_X(x, y) \ge \varepsilon\}$ is closed in the compact space $X^2$ because $d_X$ is continuous, so $K$ is compact. If $K$ is empty, any $\delta > 0$ satisfies the conclusion vacuously. Otherwise the continuous function $(x, y) \mapsto d_Y(f(x), f(y))$ attains a minimum $\delta$ on $K$. If $\delta$ were $0$, a minimiser $(x, y) \in K$ would satisfy $f(x) = f(y)$ and $d_X(x, y) \ge \varepsilon$, contradicting the hypothesis. Thus $\delta > 0$, and whenever $d_Y(f(x), f(y)) < \delta$ we have $(x, y) \notin K$, so $d_X(x, y) < \varepsilon$. $\blacksquare$
