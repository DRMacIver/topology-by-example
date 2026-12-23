---
name: Metacompactness from maps on point-finite strata
kind: general
concerns:
  properties: [metacompact]
status: lean
lean: TopologyByExample.metacompactSpace_of_pieces
---
## Statement

Let $X$ be a space, and let $(D_i)_{i\in I}$ and $(W_i)_{i\in I}$ be families of subsets of $X$ such that the sets $W_i$ are open, $D_i\subseteq W_i$, the sets $D_i$ cover $X$, and every point lies in $W_i$ for only finitely many $i$. For every $i$ let $\rho_i\colon X\to R_i$ be a continuous map to a [pseudometrizable](../properties/pseudometrizable.md) space. Suppose that for every $x\in D_i$ and every neighbourhood $U$ of $x$ there is a neighbourhood $B$ of $\rho_i(x)$ with $D_i\cap\rho_i^{-1}(B)\subseteq U$. Then $X$ is [metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal U$ be an open cover of $X$. For every $x\in X$ choose $U_x\in\mathcal U$ with $x\in U_x$. Fix $i\in I$. For $x\in D_i$ let $B_x$ be an open neighbourhood of $\rho_i(x)$ with $D_i\cap\rho_i^{-1}(B_x)\subseteq U_x$. The union $O$ of the sets $B_x$ is open in $R_i$ and pseudometrizable, so it is [paracompact](pseudometrizable-implies-paracompact.md). Hence there are open sets $V_x\subseteq B_x$ for $x\in D_i$ that cover $O$ and form a locally finite family in $O$. For $x\in D_i$ let
$$G_{i,x}=W_i\cap U_x\cap\rho_i^{-1}(V_x).$$
This set is open and contained in $U_x$.

The sets $G_{i,x}$ with $x\in D_i$ cover $D_i$. For if $y\in D_i$, then $\rho_i(y)\in V_x$ for some $x$, and so $y\in D_i\cap\rho_i^{-1}(B_x)\subseteq U_x$. Every point $y\in X$ lies in $G_{i,x}$ for only finitely many $x\in D_i$, since the sets $V_x$ form a locally finite family.

So all sets $G_{i,x}$ with $i\in I$ and $x\in D_i$ form an open cover of $X$ that refines $\mathcal U$. A point $y$ lies in $W_i$ for only finitely many $i$, and hence in only finitely many of these sets. $\blacksquare$
