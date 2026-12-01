---
name: Extension from the zero-set compactification
kind: general
status: lean
lean: TopologyByExample.ZeroSets.ZUltrafilter.existsUnique_extension_described
references:
  - {source: steen-seebach-2e, locator: 'Example 110, item 6, p. 132; continuity argument corrected'}
concerns:
  properties: [compact, t2, completely-regular]
---
## Statement

Let $X$ be a topological space, let $Y$ be compact Hausdorff, and let
$f:X\to Y$ be continuous. In the
[space of maximal zero-set filters](stone-cech-zero-set-compactification.md),
write $j(x)$ for the filter of zero-sets containing $x$, and
$C_B=\{\mathcal F:B\in\mathcal F\}$ for a zero-set $B\subseteq X$.
There is a unique continuous map
$$\bar f:\mathcal Z^*(X)\longrightarrow Y,\qquad \bar f\circ j=f.$$
Its value at $\mathcal F$ is characterized by
$$\{\bar f(\mathcal F)\}
=\bigcap\{A\subseteq Y:A\text{ is a zero-set and }f^{-1}(A)\in\mathcal F\}.$$
For every closed set $K\subseteq Y$, the inverse image is
$$\bar f^{-1}(K)
=\bigcap\{C_{f^{-1}(A)}:A\text{ is a zero-set in }Y,
\ K\subseteq\operatorname{int}_Y A\}.$$

## Proof

Choose an ordinary ultrafilter $\mathscr U$ on $X$ whose zero-set trace is
$\mathcal F$, and let $p$ be the limit of its image under $f$ in $Y$.
If $A$ is a zero-set and $f^{-1}(A)\in\mathcal F$, then
$f^{-1}(A)\in\mathscr U$. Since $A$ is closed, $p\in A$.
More generally, $p\in\overline{f(B)}$ for every $B\in\mathcal F$.

Conversely, if $p\in\operatorname{int}A$, then $f^{-1}(A)\in\mathcal F$.
Otherwise choose $B\in\mathcal F$ disjoint from $f^{-1}(A)$. Its image
lies outside $A$, and its closure lies outside $\operatorname{int}A$,
contrary to $p\in\overline{f(B)}$.

These two observations determine $p$ uniquely. If $q\ne p$, choose a
continuous $g:Y\to[0,1]$ with $g(p)=0$ and $g(q)=1$. The zero-set
$A=\{y:g(y)\le 1/2\}$ contains $p$ in its interior and excludes $q$.
Thus $f^{-1}(A)\in\mathcal F$, and $q$ cannot belong to the displayed
intersection. At a point filter $j(x)$, every zero-set containing $f(x)$
has inverse image in $j(x)$; complete regularity of $Y$ then gives
$\bar f(j(x))=f(x)$.

For the closed inverse-image formula, if $p\in K\subseteq\operatorname{int}A$,
the preceding argument gives $f^{-1}(A)\in\mathcal F$. If $p\notin K$,
complete regularity gives a continuous $g:Y\to[0,1]$ with $g(p)=0$ and
$g=1$ on $K$. Then $A=\{y:g(y)\ge 1/2\}$ contains $K$ in its interior
and excludes $p$. Since membership of $f^{-1}(A)$ would force $p\in A$,
this filter is excluded by the corresponding term on the right.
The formula expresses every closed inverse image as an intersection of
closed membership sets, proving continuity. Density of the point filters
and the Hausdorff property of $Y$ give uniqueness.
$\blacksquare$
