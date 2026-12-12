---
value: false
status: lean
lean: TopologyByExample.CompactTests.finiteSupport
---
Given compact subsets $K_n$, choose $x_n\notin K_n$ whose first
$n$ coordinates vanish. Such a choice exists, since the set of all
finite-support points with those coordinates zero is not contained in
any compact subset of the space. In the full Hausdorff product its
closure contains the point with first $n$ coordinates zero and all
others $\omega_1$, by truncating this point. A compact subset would be
closed in the full product and cannot contain that point.

Now $x_n$ converges coordinatewise to zero. Its range together with
zero is compact and is contained in no $K_n$. $\blacksquare$
