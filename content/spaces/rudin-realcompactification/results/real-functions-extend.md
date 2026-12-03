---
name: Continuous real functions extend uniquely
status: lean
lean: TopologyByExample.RudinRealcompactification.exists_unique_real_extension
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

Every continuous function $f : X \to \mathbb{R}$ has a unique continuous extension $\bar{f} : Y \to \mathbb{R}$.

## Proof

Since $X$ is a [P-space](../../rudin-dowker-space/p-space.md), $f$ is locally constant: for each $x \in X$, the fibre
$$
f^{-1}(\{f(x)\}) = \bigcap_{j \ge 1} f^{-1}\!\left(\left(f(x) - \frac{1}{j},\, f(x) + \frac{1}{j}\right)\right)
$$
is a countable intersection of open sets and is therefore an open neighbourhood of $x$ on which $f$ is constant.

Fix $t \in Y$. Define the binary relation $P(x, y)$ on $X$ by $f(x) \ne f(y)$. Because $f$ is locally constant, every point of $X$ has an open neighbourhood containing no pair satisfying $P$. By the theorem on [cones avoiding a locally avoidable relation](../../rudin-dowker-space/results/cone-separation.md), there is a function $a$ with $a(n) < t(n)$ for all $n \ge 1$ such that $f$ is constant on $X \cap (a, t]$. Since $X$ is [dense](dense-inclusion.md) in $Y$, the set $X \cap (a, t]$ is nonempty; define $\bar{f}(t)$ to be this constant value.

If $z \in (a, t]$, choose similarly a box $(b, z]$ on whose intersection with $X$ the function $f$ takes the constant value $\bar{f}(z)$. The nonempty open set $(a, t] \cap (b, z]$ (which contains $z$) meets $X$ by density, so the two constant values agree and $\bar{f}(z) = \bar{f}(t)$. Hence $\bar{f}$ is locally constant and therefore continuous on $Y$. For $t \in X$, we have $t \in X \cap (a, t]$, so $\bar{f}(t) = f(t)$.

Uniqueness follows because two continuous maps from $Y$ to the Hausdorff space $\mathbb{R}$ that agree on the dense subspace $X$ agree everywhere on $Y$. $\blacksquare$
