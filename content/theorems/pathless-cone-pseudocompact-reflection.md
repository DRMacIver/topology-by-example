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

Choose $0_K<a<1_K$. The space $K$ is compact and Hausdorff, hence normal, so
there is a continuous $\varphi:K\to[0,1]$ with $\varphi=0$ on $[0_K,a]$ and
$\varphi(1_K)=1$. Let $f:X\to\mathbb R$ be continuous, and define $F(v)=0$
and $F(x,t)=f(x)\varphi(t)$. On the open cylinder $F$ is continuous, and $F$
vanishes on the apex neighbourhood
$\{v\}\cup\bigl(X\times(0_K,a)\bigr)$, so $F$ is continuous on the cone.
Since $F(x,1_K)=f(x)$, the range of $f$ lies in the range of $F$, which is
bounded. $\blacksquare$
