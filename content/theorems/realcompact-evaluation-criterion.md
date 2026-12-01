---
name: Realcompactness and the evaluation embedding
kind: general
status: lean
lean: TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
references:
- source: gillman-jerison
  locator: Section 11.3 and Theorem 11.12
concerns:
  properties:
  - realcompact
---
## Statement

For $x\in X$, define $e(x)\in\mathbb R^{C(X,\mathbb R)}$ by $e(x)(f)=f(x)$. The evaluation map $e$ is a closed embedding if and only if $X$ admits a closed embedding into a product of real lines.

## Proof

If $e$ is a closed embedding, it supplies the required representation. Conversely, let $j:X\to\mathbb R^I$ be a closed embedding. Its coordinate functions are continuous, so $j=p\circ e$, where $p$ selects those coordinates of the evaluation product. Both $p$ and $e$ are continuous. Since $j$ is an embedding, $e$ is also an embedding.

To prove that $e[X]$ is closed, take $q\notin e[X]$. If $p(q)\notin j[X]$, the inverse image under $p$ of the complement of $j[X]$ is a neighbourhood of $q$ disjoint from $e[X]$.

Otherwise $p(q)=j(x)$ for some $x$. Choose $f$ with $q(f)\ne f(x)$, and disjoint open intervals $W,V$ containing these two values, respectively. Because $j$ is an embedding and $f$ is continuous, there is an open neighbourhood $U$ of $j(x)$ with $j^{-1}(U)\subseteq f^{-1}(V)$. The set $p^{-1}(U)\cap\{z:z(f)\in W\}$ is a neighbourhood of $q$ disjoint from $e[X]$. Thus $e[X]$ is closed. $\blacksquare$
