---
name: Countable dense homogeneity of open sets with disjoint translates
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.cdh_open_block
references:
  - {source: hevessy-2024-cdh, locator: 'Proof of Theorem 2.6', note: 'The proof for components uses the same construction of dense sets.'}
---
## Statement

Let $B$ be a nonempty open set in a separable
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space $X$. If any two images of $B$ under homeomorphisms of $X$ are
equal or disjoint, then $B$ is countable dense homogeneous.

## Proof

Take a countable dense set $D$ in $X$. The family of distinct images
$T$ of $B$ is countable, since the images are pairwise disjoint open
sets meeting $D$. Choose a homeomorphism $e_T:B\to T$ for each $T$.
Let $S$ be their union of ranges.

For any countable dense $A$ in $B$ put
$$
L(A)=(D\setminus S)\cup\bigcup_T e_T(A).
$$
It is countable dense in $X$. Indeed a nonempty open set meeting
$T$ meets $e_T(A)$, and one missing $S$ meets $D\setminus S$.
Also $L(A)\cap T=e_T(A)$. Given two such sets $A,A'$, let $g$
carry $L(A)$ onto $L(A')$. Its restriction to $B$ therefore takes
$e_B(A)$ onto $e_{g(B)}(A')$. Conjugating by the chosen maps gives
$e_{g(B)}^{-1}(g|_B)e_B$, a homeomorphism of $B$ taking $A$ onto $A'$. $\blacksquare$
