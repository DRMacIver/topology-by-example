---
value: true
status: lean
lean: instance
references:
  - {source: gao-2024, locator: Corollary 1}
---
Given any two words $x, y \in X$, choose an integer $n \le 0$ that is at most the lengths of $x$ and $y$ and strictly smaller than every index in the supports of $x$ and $y$. Then the zero word $z_n$ is a truncation of both $x$ and $y$, so $z_n \in T_x \cap T_y = \overline{\{x\}} \cap \overline{\{y\}}$ by the [characterisation of point closures](results/point-closures.md). Hence any two nonempty closed sets intersect, so $X$ is ultraconnected. $\blacksquare$
