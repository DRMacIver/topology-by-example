---
name: Coherence of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~arg1.t2, result.coherent]
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.ChainExtension.coherent_base
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.ChainExtension.coherent,
  TopologyByExample.ChainExtension.coherent_base⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of a
[Hausdorff](../properties/t2.md) space $X$ is [coherent](../properties/coherent.md).
For any space $X$, if $C(X)$ is coherent then so is $X$.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$. Both claims are then
immediate, since compact subsets of a Hausdorff space are closed.
Suppose that $X$ is nonempty and separable, and let $r$ be the collapse.

Let $X$ be Hausdorff, and let $K$ and $L$ be compact subsets of $C(X)$. An
[ultrafilter](../glossary/filter-and-ultrafilter.md) containing $K\cap L$ converges to some $a\in K$ and to some
$b\in L$. If it is principal, it converges to its point in $K\cap L$.
Otherwise neither $a$ nor $b$ is a chain point, since chain points have
finite neighbourhoods. The image ultrafilter under $r$ converges to both
$a$ and $b$, so $a=b\in K\cap L$. Hence $K\cap L$ is compact.

Now let $C(X)$ be coherent, and let $K$ and $L$ be compact
[saturated](../glossary/specialisation-preorder.md) subsets of $X$. The set $r^{-1}(K)$ is [compact](chain-extension-covers.md), and it is
saturated since $r$ is continuous. The same holds for $L$, so
$r^{-1}(K\cap L)$ is compact. Its intersection with the closed subspace $X$ is
$K\cap L$, which is therefore compact. $\blacksquare$
