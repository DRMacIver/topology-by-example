---
name: The product of a pseudocompact space and a compact space is pseudocompact
kind: transfer
status: lean
lean: TopologyByExample.PseudocompactSpace.prod_of_compactSpace
references:
- source: gillman-jerison
  locator: Theorem 9.14
operator: product
clauses:
- - ~arg1.pseudocompact
  - ~arg2.compact
  - result.pseudocompact
- - ~arg1.compact
  - ~arg2.pseudocompact
  - result.pseudocompact
lean_proof: ⟨fun _ _ ↦ TopologyByExample.PseudocompactSpace.prod_of_compactSpace,
  fun _ _ ↦ TopologyByExample.PseudocompactSpace.prod_of_compactSpace_left⟩
---
## Statement

If $X$ is [pseudocompact](../properties/pseudocompact.md) and $Y$ is compact,
then $X \times Y$ and $Y \times X$ are pseudocompact.

## Proof

Let $f : X \times Y \to \mathbb{R}$ be continuous. If $Y$ is empty, then
$X \times Y$ is empty and $f$ is vacuously bounded. Suppose $Y$ is nonempty,
and define $g : X \to \mathbb{R}$ by
$$
g(x) = \max_{y \in Y} |f(x, y)|.
$$
Because $Y$ is compact and nonempty, this maximum is attained and finite for
every $x \in X$.

To see that $g$ is continuous at $x \in X$, let $\varepsilon > 0$. By
continuity of $f$, each $y \in Y$ has open neighbourhoods $U_y$ of $x$ in $X$
and $V_y$ of $y$ in $Y$ such that $|f(x', y') - f(x, y)| < \varepsilon/2$ for
all $(x', y') \in U_y \times V_y$. Because $Y$ is compact, finitely many sets
$V_{y_1}, \dots, V_{y_m}$ cover $Y$. Put $U = \bigcap_{k=1}^m U_{y_k}$; this is
an open neighbourhood of $x$ in $X$. For any $x' \in U$ and any $y \in Y$,
choosing $k$ with $y \in V_{y_k}$ gives
$$
|f(x', y) - f(x, y)| \le |f(x', y) - f(x, y_k)| + |f(x, y_k) - f(x, y)| < \varepsilon.
$$
Hence $\bigl||f(x', y)| - |f(x, y)|\bigr| < \varepsilon$ for every $y \in Y$,
which implies $|g(x') - g(x)| \le \varepsilon$.

Thus $g$ is continuous on the pseudocompact space $X$, so $g$ is bounded above
by some $M \in \mathbb{R}$. Then $|f(x, y)| \le M$ for all $(x, y) \in X \times Y$,
showing that $X \times Y$ is pseudocompact. Interchanging coordinates is a
homeomorphism, giving the same for $Y \times X$. $\blacksquare$
