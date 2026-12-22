---
name: Cocountable coarsening of a space with at least two points is not arc connected
kind: transfer
operator: cocountable-coarsening
clauses:
  - [arg1.subsingleton, ~result.arc-connected]
status: lean
lean: TopologyByExample.CocountableAt.not_arcConnectedSpace
lean_proof: "fun h ↦ Classical.byContradiction fun hn ↦ let _ := not_subsingleton_iff_nontrivial.mp hn; TopologyByExample.CocountableAt.not_arcConnectedSpace h"
---
## Statement

If $X$ has at least two points, then its
[cocountable coarsening](../operators/cocountable-coarsening.md) is not
[arc connected](../properties/arc-connected.md).

## Proof

Let $p$ be the coarsened point. No topological embedding $f \colon [0, 1] \hookrightarrow X'$
can have $p$ in its image: if $f(t_0) = p$, choose an open neighbourhood $W$ of $t_0$ in
$[0, 1]$ whose complement $[0, 1] \setminus W$ contains a nondegenerate closed subinterval
(and is therefore uncountable). Since $f$ is an embedding, $W = f^{-1}(U)$ for some open
neighbourhood $U$ of $p$ in $X'$. Every open neighbourhood of $p$ has countable complement
in $X'$, so $f([0, 1] \setminus W) \subseteq X' \setminus U$ is countable, contradicting
injectivity of $f$. Picking any point $y \neq p$, no arc joins $p$ to $y$. $\blacksquare$
