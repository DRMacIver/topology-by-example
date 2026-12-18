---
name: A common support for the separating ultrafilters
kind: general
concerns: {properties: [meta-lindelof, uniquely-homogeneous]}
status: lean
lean: TopologyByExample.LargeBlockTrees.supported
---
## Statement

For an uncountable set $A$, take the
[alphabet $D$ and separating ultrafilters](uncountable-ultrafilter-separation.md)
indexed by $P=A\sqcup\{*\}$. When $|A|=2^{\mathfrak c}$, the
ultrafilters may be chosen to have a common member of cardinality at
most $\mathfrak c$.

## Proof

First form the alphabet $E$ of triples based on the real line in
place of $A$. We can construct separating ultrafilters $v_x$ on $E$
for all $x\in P$ by the [same argument](uncountable-ultrafilter-separation.md).
Indeed there are $2^{\mathfrak c}$ independent tests. The number
of pairs $(x,g)$ for $x\in P$ and $g:E\to E$ is still
$2^{\mathfrak c}$, so the construction has enough tests.

Choose an injection $e:E\to D$ and a left inverse $r:D\to E$. Put
$U\in u_x$ if $e^{-1}(U)\in v_x$. These ultrafilters contain
$e(E)$ and every cocountable subset of $D$. To separate $x$ for
a map $g:D\to D$, take the separating set $C\subseteq E$ for
$r\circ g\circ e$ and $v_x$. Then $e(C)\in u_y$ for all $y\ne x$.
As $(g\circ e)^{-1}(e(C))\subseteq(r\circ g\circ e)^{-1}(C)$,
we have $g^{-1}(e(C))\notin u_x$. $\blacksquare$
