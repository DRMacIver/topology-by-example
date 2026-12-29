---
name: Finitely many images of a locally finite family
kind: general
concerns: {properties: [strongly-star-compact, t2, sigma-locally-finite-network]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.finite_images
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
and $f:X\to Y$ a continuous map into a [Hausdorff](../properties/t2.md)
space. For every locally finite family $(B_i)_{i\in I}$ of subsets of $X$,
there are only finitely many distinct sets $f(B_i)$.

## Proof

Suppose there are infinitely many distinct images. Choose successively
distinct indices $i_n$ and points $x_n\in B_{i_n}$ with all $f(x_n)$
distinct. At each stage discard the finitely many indices used so far.
Only finitely many different images can be subsets of the finite set
of values already chosen, so a fresh index and value exist.

The singletons $\{x_n\}$ form a locally finite family, and so do
their closures $F_n$. Indeed, an open set meeting $F_n$ contains
$x_n$. Thus every union of members of $(F_n)$ is closed. Moreover
$f(F_n)=\{f(x_n)\}$, since singletons in $Y$ are closed. In particular
the $F_n$ are pairwise disjoint.

Partition the indices $n$ into finite groups of sizes $1,2,3,\ldots$.
Within each group choose pairwise disjoint open neighbourhoods $V_n$
of the distinct points $f(x_n)$, using the Hausdorff property. Put
$$
W_n=f^{-1}(V_n)\setminus\bigcup_{m\ne n} F_m.
$$
These open sets, together with $X\setminus\bigcup_n F_n$, cover $X$.
The only cover member containing $x_n$ is $W_n$. A set with full
star must therefore meet every $W_n$. Within any one group the
$W_n$ are disjoint, so no finite set can do this. $\blacksquare$
