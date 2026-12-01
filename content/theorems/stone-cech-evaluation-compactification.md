---
name: The evaluation construction of the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.StoneCechConstruction.evaluation_compactification
references:
  - {source: steen-seebach-2e, locator: 'Example 110, definition and item 1, pp. 129–130'}
concerns:
  properties: [compact, t2, completely-regular]
---
## Statement

Let $X$ be a completely regular Hausdorff space, let $I=[0,1]$, and let
$C(X,I)$ be the set of continuous maps from $X$ to $I$. Define
$$e_X:X\longrightarrow I^{C(X,I)},\qquad e_X(x)(f)=f(x).$$
The closure $K_X=\overline{e_X(X)}$ is compact Hausdorff, and $e_X:X\to K_X$
is a dense embedding.

## Proof

The cube $I^{C(X,I)}$ is compact Hausdorff, so its closed subspace $K_X$ is
compact Hausdorff. Each coordinate of $e_X$ is continuous. Complete regularity
and the Hausdorff property ensure that continuous maps to $I$ distinguish
points, so $e_X$ is injective.

If $x\in U$ and $U$ is open in $X$, complete regularity gives a continuous
$f:X\to I$ with $f(x)=0$ and $f=1$ on $X\setminus U$. The inverse image under
$e_X$ of the coordinate neighbourhood $\{z:z(f)<1\}$ contains $x$ and is
contained in $U$. These neighbourhoods show that $e_X$ induces the original
topology. Its image is dense in $K_X$ by the definition of $K_X$.
$\blacksquare$
