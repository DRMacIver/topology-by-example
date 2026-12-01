---
name: The Novák–Terasaka pair
status: lean
lean: TopologyByExample.NovakSpace.exists_countablyCompact_pair
references:
  - {source: vaughan-scarborough-stone-2007, locator: 'Example 2.2, p. 250'}
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
---
## Statement

There are countably compact completely regular Hausdorff subspaces
$X_0,X_1\subseteq\beta\mathbb N$ with
$X_0\cap X_1=D$ whose product is not countably compact.

## Proof

Take $X_0=X=D\cup P$ and $X_1=f(X)$. The restriction of $f$ is a homeomorphism
$X\to X_1$, so both spaces are countably compact. Both are completely regular
Hausdorff as subspaces of the compact Hausdorff space $\beta\mathbb N$.

The map $f$ carries $D$ onto itself, while $P\cap f(P)=\varnothing$ and both
$P$ and $f(P)$ avoid $D$. Consequently
$$(D\cup P)\cap(D\cup f(P))=D.$$
The map $(x,y)\mapsto(x,f(y))$ identifies $X\times X$ with $X_0\times X_1$.
The [square is not pseudocompact](square-not-pseudocompact.md), so this product
is not pseudocompact and hence is not countably compact. $\blacksquare$
