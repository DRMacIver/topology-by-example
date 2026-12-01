---
name: The zero-set construction of the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.ZeroSets.ZUltrafilter.zeroSet_compactification
references:
  - {source: steen-seebach-2e, locator: 'Example 110, items 4–6, pp. 131–132'}
concerns:
  properties: [compact, t2, completely-regular]
---
## Statement

Let $X$ be a completely regular Hausdorff space. A **zero-set** in $X$ is a
set $f^{-1}(\{0\})$ for a continuous function $f:X\to\mathbb R$.
A **zero-set ultrafilter** is a maximal proper filter in the lattice of
zero-sets: it contains $X$, omits the empty set, and is closed under finite
intersections and passage to larger zero-sets.

Write $\mathcal Z^*(X)$ for the set of zero-set ultrafilters. For each zero-set
$A\subseteq X$, put
$$C_A=\{\mathcal F\in\mathcal Z^*(X):A\in\mathcal F\}.$$
Give $\mathcal Z^*(X)$ the topology with the sets $C_A$ as a closed basis.
Then $\mathcal Z^*(X)$ is compact Hausdorff, and
$$j(x)=\{A:A\text{ is a zero-set and }x\in A\}$$
is a dense embedding of $X$. There is a homeomorphism from $\mathcal Z^*(X)$
to the [evaluation compactification](stone-cech-evaluation-compactification.md)
that sends $j(x)$ to the evaluation point $e_X(x)$.

## Proof

Zero-sets form a bounded distributive lattice: products of defining functions
give unions, and sums of squares give intersections. Maximality implies two
useful facts. If $A$ is absent from a zero-set ultrafilter $\mathcal F$, some
member of $\mathcal F$ is disjoint from $A$. Also,
$A\cup B\in\mathcal F$ if and only if $A\in\mathcal F$ or $B\in\mathcal F$.
Consequently $C_{A\cap B}=C_A\cap C_B$ and $C_{A\cup B}=C_A\cup C_B$,
so the complements of the $C_A$ form an open basis.

Every zero-set ultrafilter is the trace of an ordinary ultrafilter on $X$.
Indeed, extend its generated ordinary filter to an ultrafilter. A zero-set
outside the original filter has a disjoint member inside it, so cannot enter
the trace of this extension. At a point $x$, the zero-sets containing $x$
form a maximal filter: if $f^{-1}(\{0\})$ excludes $x$, the zero-set
$f^{-1}(\{f(x)\})$ contains $x$ and is disjoint from it.

To prove compactness, let $\mathscr U$ be an ordinary ultrafilter on
$\mathcal Z^*(X)$. The zero-sets $A$ for which $C_A\in\mathscr U$ form a
proper zero-set filter. Extend it to a maximal one, $\mathcal F$.
If $A\notin\mathcal F$, then $C_A\notin\mathscr U$, so
$\mathcal Z^*(X)\setminus C_A\in\mathscr U$. Thus $\mathscr U$ converges
to $\mathcal F$.

The map $j$ is continuous because $j^{-1}(C_A)=A$. A representing ordinary
ultrafilter for $\mathcal F$ converges to $\mathcal F$ after applying $j$:
each basic neighborhood is the complement of a membership set for a zero-set
absent from the ultrafilter. Hence $j(X)$ is dense. The same argument,
restricted to a member $A$, gives $\overline{j(A)}=C_A$.

By the [extension theorem](stone-cech-zero-set-extension.md), the canonical
map $X\to\beta X$ extends continuously to a map
$\mathcal Z^*(X)\to\beta X$. Its image is compact and contains the dense
copy of $X$, so it is surjective. To see injectivity, take distinct filters
and choose disjoint zero-sets $A,B$ belonging to them respectively. If
$A=f^{-1}(\{0\})$ and $B=g^{-1}(\{0\})$, then
$$h(x)=\frac{f(x)^2}{f(x)^2+g(x)^2}$$
is continuous, takes values in $[0,1]$, and equals $0$ on $A$ and $1$ on $B$.
Its extension to $\beta X$ distinguishes the images of the two filters.
The continuous bijection from the compact space $\mathcal Z^*(X)$ to the
Hausdorff space $\beta X$ is a homeomorphism. It preserves the original
points, giving the dense embedding and evaluation identification.
$\blacksquare$
