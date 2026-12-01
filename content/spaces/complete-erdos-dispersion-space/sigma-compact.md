---
value: false
status: lean
lean: TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
---
Suppose $X$ were σ-compact. Each closed set
$$D_n=\{z\in X:d(z,p)\ge 1/(n+1)\}$$
would be σ-compact, by intersecting it with a countable compact cover of $X$.
Their union is $X\setminus\{p\}$, which would therefore be σ-compact.
The continuous recovery map $(u,t)\mapsto t^{-2}u$ maps this punctured space
onto $E_d$. Its images of compact sets are compact, so $E_d$ would be
σ-compact, contrary to its [non-σ-compactness](../complete-erdos-space/sigma-compact.md).
$\blacksquare$
