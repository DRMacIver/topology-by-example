---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_pseudocompactSpace
lean_proof: TopologyByExample.CocountableFibre.not_pseudocompactSpace (ℝ ⊕ ℝ)
---
## Proof

Choose distinct lower points $b_n \in B$ ($n \in \mathbb{N}$), and let $C = \{b_n : n \in \mathbb{N}\}$. Define $f : X \to \mathbb{R}$ by $f(b_n) = n$ for each $n \in \mathbb{N}$ and $f(x) = 0$ for all $x \in X \setminus C$.

At every lower point, $f$ is continuous because lower points are isolated. At any upper point $p_\lambda$, $f$ vanishes identically on the basic open neighbourhood $\{p_\lambda\} \cup (A_\lambda \setminus C)$, so $f$ is continuous at $p_\lambda$ as well. Thus $f$ is continuous and unbounded on $X$, so $X$ is not pseudocompact. $\blacksquare$
