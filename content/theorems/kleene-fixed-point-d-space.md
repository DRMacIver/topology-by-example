---
name: 'Kleene fixed-point theorem on $d$-spaces'
kind: general
status: lean
lean: TopologyByExample.kleene_leastFixedPoint
concerns:
  properties: [d-space]
---
## Statement

Let $X$ be a [$d$-space](../properties/d-space.md) with a least element $\bot$ in its specialisation order $\le_\tau$, and let $f : X \to X$ be continuous. Then the chain $\{f^n(\bot) : n \in \mathbb{N}\}$ has a least upper bound $s$ in $(X, \le_\tau)$, $f(s) = s$, and $s \le_\tau y$ for every pre-fixed point $y \in X$ satisfying $f(y) \le_\tau y$ (in particular, $s$ is the least fixed point of $f$).

## Proof

Because continuous maps are monotone with respect to $\le_\tau$ and $\bot \le_\tau f(\bot)$, induction gives $f^n(\bot) \le_\tau f^{n+1}(\bot)$ for all $n \in \mathbb{N}$. Thus $D = \{f^n(\bot) : n \in \mathbb{N}\}$ is nonempty and directed. Because $X$ is a $d$-space, $D$ has a least upper bound $s \in \overline{D}$.

For every $n$, $f^n(\bot) \le_\tau s$ implies $f^{n+1}(\bot) \le_\tau f(s)$, and $\bot \le_\tau f(s)$, so $f(s)$ is an upper bound of $D$ and hence $s \le_\tau f(s)$. Conversely, $f(D) \subseteq D \subseteq \overline{\{s\}}$ and continuity of $f$ give $f(s) \in f(\overline{D}) \subseteq \overline{f(D)} \subseteq \overline{\{s\}}$, so $f(s) \le_\tau s$. By T₀ antisymmetry, $f(s) = s$.

Finally, if $f(y) \le_\tau y$, then $\bot \le_\tau y$ and induction via monotonicity of $f$ yield $f^n(\bot) \le_\tau y$ for all $n$, so $s \le_\tau y$ because $s$ is the least upper bound of $D$. $\blacksquare$
