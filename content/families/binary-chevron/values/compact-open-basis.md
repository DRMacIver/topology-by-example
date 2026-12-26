---
property: compact-open-basis
value: true
status: lean
lean: instance
---
Let an ultrafilter on the tree contain $N(x,F)$. The node $z$ obtained in
the [compactness proof](compact.md) passes all the tests at $F$, since
these tests are settled. If $z\in E(x)$, it is a limit in $N(x,F)$.

Otherwise $z$ strictly extends $x$. Every test at $x$ then holds on
a member of the ultrafilter, by the corresponding test at $z$. Also
$E(x)$ belongs to the ultrafilter since it contains $N(x,F)$.
Thus $x$ itself is a limit. In either case the ultrafilter has a limit
in $N(x,F)$, proving that these basic open sets are compact. $\blacksquare$
