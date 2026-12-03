---
value: true
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: 'Example 107, item 2'}
---
## Proof

Fix $f \in H$. A nondecreasing function on $I$ has only countably many discontinuities: at each discontinuity $x \in (0, 1)$, its left and right limits bound a nonempty open interval $(f(x^-), f(x^+))$, and these intervals are pairwise disjoint for distinct discontinuities, so each contains a distinct rational number. Let $D \subseteq I$ be the countable set consisting of $\mathbb{Q} \cap I$ (which includes the endpoints $0$ and $1$) together with all discontinuities of $f$.

Consider the continuous restriction map $p : H \to I^D$, $p(g) = g|_D$. We show that $p^{-1}(\{p(f)\}) = \{f\}$. Suppose $g \in H$ agrees with $f$ on $D$. For any $x \in I \setminus D$, we have $x \in (0, 1)$ and $f$ is continuous at $x$. Taking points of $D$ approaching $x$ from the left and from the right, monotonicity traps $g(x)$ between their values under $f$, which converge to $f(x)$ by continuity; hence $g(x) = f(x)$, so $g = f$.

Now let $U$ be an open neighbourhood of $f$ in $H$. Since $H$ is [compact](compact.md), the closed set $H \setminus U$ is compact, so $p(H \setminus U)$ is compact and hence closed in the Hausdorff space $I^D$. Because $p^{-1}(\{p(f)\}) = \{f\} \subseteq U$, the open set $V = I^D \setminus p(H \setminus U)$ contains $p(f)$ and satisfies $p^{-1}(V) \subseteq U$. Since $D$ is countable, the product $I^D$ is metrizable and therefore first countable; pulling back a countable neighbourhood base at $p(f)$ in $I^D$ along $p$ yields a countable neighbourhood base at $f$ in $H$. $\blacksquare$
