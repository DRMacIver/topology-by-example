---
name: 'Semimetrizable spaces are subparacompact'
kind: implication
hypotheses: [semimetrizable]
conclusion: subparacompact
status: lean
lean: TopologyByExample.SatV2.subparacompact_of_semi
---
## Statement

Every [semimetrizable](../properties/semimetrizable.md) space is [subparacompact](../properties/subparacompact.md).

## Proof

Let $X$ carry a symmetric distance $d$ whose balls $B(x,r)$ are neighbourhoods forming a base at each point. For
$W\subseteq X$ and $n\ge1$ put $W_n=X\setminus\operatorname{int}\bigcup_{c\notin W}B(c,1/n)$. Then $W_n$ is closed and
contained in $W$, and if $W$ is open then $W=\bigcup_nW_n$: given $x\in W$ choose $n$ with $B(x,1/n)\subseteq W$; a
point $c\notin W$ with $x\in B(c,1/n)$ would, by symmetry, lie in $B(x,1/n)\subseteq W$, so no such $c$ exists.

Let $(U_\alpha)_{\alpha<\kappa}$ be an open cover indexed by a well-ordered set, and put $V_\alpha=\bigcup_{\beta<\alpha}U_\beta$
and $F_{n,\alpha}=(U_\alpha)_n\setminus V_\alpha$. Each $F_{n,\alpha}$ is closed, the sets $F_{n,\alpha}$ cover
$X$, and for fixed $n$ the family $(F_{n,\alpha})_\alpha$ is discrete: if $\alpha$ is least with $x\in U_\alpha$, the open set
$U_\alpha\setminus(V_\alpha)_n$ contains $x$ and meets no $F_{n,\gamma}$ with $\gamma\ne\alpha$.

For each $n$ let $H_n=\bigcup_\alpha F_{n,\alpha}$, a closed set because a discrete family is locally finite. Define
the open family
$$\mathcal V_n=\{U_\alpha\setminus\textstyle\bigcup_{\beta\ne\alpha}F_{n,\beta}:\alpha<\kappa\}\cup\{U_\alpha\setminus H_n:\alpha<\kappa\}.$$
These sets are open, refine the cover, and cover $X$: a point of $H_n$ lies in exactly one $F_{n,\alpha}$ and then in
the first kind of set for that $\alpha$; a point outside $H_n$ lies in some $U_\alpha\setminus H_n$. A point $x$ lies in
$F_{n,\alpha}$ for some $n$ and $\alpha$ and then $x\in H_n$, so it misses every set of the second kind and lies in
exactly one set of the first kind, namely the one for $\alpha$ (the sets of the first kind for $\beta\ne\alpha$ omit
$F_{n,\alpha}$). So every point lies in exactly one member of $\mathcal V_n$ for a suitable $n$, and $X$ is
subparacompact. $\blacksquare$
