---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_countablyMetacompactSpace
lean_proof: TopologyByExample.CocountableFibre.not_countablyMetacompactSpace (ℝ ⊕
  ℝ)
---
Suppose $X$ were countably metacompact. The sets
$$D_n=\{p_i:g(i)\ge n\}$$
are closed, decrease with $n$, and have empty intersection. The theorem on
[open supersets of decreasing closed sets](../../theorems/countably-metacompact-decreasing-closed-sets.md)
gives open sets $G_n\supseteq D_n$ with $\bigcap_nG_n=\varnothing$.
For $b\in B$, let $f(b)$ be the least $n$ such that $b\notin G_n$.

For a fixed $i\in I$, each $G_k$ with $k\le g(i)$ contains $p_i$ and hence
all but countably many points of $A_i$. Their finite intersection therefore
contains all but countably many points of $A_i$. For every such point $b$,
$f(b)>g(i)$. Apply this to the upper index $i=f$. By definition,
$f(b)=g(f)$ throughout the uncountable set $A_f$, contradicting the strict
inequality on all but countably many points of $A_f$. $\blacksquare$
