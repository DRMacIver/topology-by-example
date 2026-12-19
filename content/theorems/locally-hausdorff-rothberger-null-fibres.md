---
name: A measure obstruction to Rothberger selection in locally Hausdorff spaces
kind: general
concerns: {properties: [locally-hausdorff, rothberger, t2]}
status: lean
lean: TopologyByExample.CoverGames.not_rothberger_null_fibres
---
## Statement

Let $A$ be a [Hausdorff](../properties/t2.md) space carrying a probability
measure $\mu$ for which open sets are measurable and every measurable
set can be approximated from within by compact sets. Suppose $X$ is
[locally Hausdorff](../properties/locally-hausdorff.md) and $f:A\to X$
is continuous with $\mu(f^{-1}\{x\})=0$ for each $x\in X$.
Then $X$ is not [Rothberger](../properties/rothberger.md).

## Proof

Fix $x\in X$ and $\varepsilon>0$. Take an open Hausdorff neighbourhood
$H$ of $x$. The set $B=f^{-1}(H\setminus\{x\})$ is open. Choose a
compact $K\subseteq B$ with $\mu(B\setminus K)<\varepsilon$.
Then $f(K)$ is compact and thus closed in $H$, so $H\setminus f(K)$
is an open neighbourhood of $x$ in $X$. Its inverse image is contained
in $(B\setminus K)\cup f^{-1}\{x\}$ and has measure less than
$\varepsilon$.

For $n\ge 0$ take the cover by all open sets whose inverse images have
measure less than $2^{-n-2}$. Choosing one member of each cover gives
a union whose inverse image has measure at most $1/2$, so the chosen
sets cannot cover $X$. $\blacksquare$
