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

If $X$ is pseudocompact and $Y$ is compact, then $X\times Y$ and $Y\times X$ are pseudocompact.

## Proof

Let $f:X\times Y\to\mathbb R$ be continuous. If $Y$ is empty the assertion is immediate. Otherwise define $g(x)=\max_{y\in Y}|f(x,y)|$. Compactness of $Y$ makes this maximum finite and makes $g$ continuous. To see continuity at $x$, use continuity of $f$ and a finite subcover of $Y$ to obtain a neighbourhood of $x$ on which $|f(x',y)-f(x,y)|<\varepsilon$ for every $y$. The same bound holds for $|g(x')-g(x)|$. Pseudocompactness of $X$ bounds $g$, and hence bounds $f$ above and below. Interchanging the coordinates gives the other product. $\blacksquare$
