---
name: Pseudocompactness of a lexicographic cone passes to its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
lean: TopologyByExample.PathlessCone.pseudocompactSpace_of
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.pseudocompactSpace_of
status: lean
---
## Statement

If the uniform cone with lexicographic height over $X$ is pseudocompact, then
$X$ is pseudocompact.

## Proof

Choose $0_K<a<1_K$. The sets $[0_K,a]$ and $\{1_K\}$ are disjoint closed subsets of $K$, which is
compact and Hausdorff, hence normal. By Urysohn's lemma there is a continuous function $\varphi:K\to[0,1]$ with $\varphi=0$ on
$[0_K,a]$ and $\varphi(1_K)=1$.

Let $f:X\to\mathbb R$ be continuous. Define $F$ on the cone by $F(v)=0$ and
$F(x,t)=f(x)\varphi(t)$. On the open cylinder $F$ is continuous. It also
vanishes on the neighbourhood $\{v\}\cup\bigl(X\times(0_K,a)\bigr)$ of the
apex, so it is continuous at $v$, and hence on the whole cone.

Pseudocompactness of the cone makes $F$ bounded. Since $F(x,1_K)=f(x)$ for
every $x\in X$, the function $f$ is bounded as well. $\blacksquare$
