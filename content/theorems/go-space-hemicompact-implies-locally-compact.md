---
name: Hemicompact GO-spaces are locally compact
kind: implication
hypotheses: [go-space, hemicompact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.locallyCompact_of_hemicompact
---
## Statement

Every [hemicompact](../properties/hemicompact.md)
[GO-space](../properties/go-space.md)
is [locally compact](../properties/locally-compact.md).

## Proof

Choose a linear order giving convex neighbourhood bases. Fix an
increasing sequence $K_n$ of compact sets such that every compact
set is contained in some $K_n$, taking successive finite unions if
necessary. A sequence $y_n$ with $y_n\notin K_n$ for each $n$ cannot
converge. Otherwise its terms together with its limit form a compact
set, contained in some $K_m$ despite containing $y_m$.

Fix $x$. We claim that some $K_n$ contains all points below $x$ in
some neighbourhood of $x$. Suppose to the contrary that for each $n$
every neighbourhood of $x$ contains a point below $x$ outside $K_n$.
We may require this point to exceed any given $b<x$, since
[open rays are open](go-space-implies-t2.md).

If some $K_i$ meets every interval $(b,x)$ with $b<x$, choose points
$$
a_0<y_0<a_1<y_1<\cdots <x
$$
with $a_n\in K_i$ and $y_n\notin K_n$. Compactness of $K_i$ gives a
cluster point of the sequence $a_n$. Every convex neighbourhood of
this point contains arbitrarily late $a_n$ and hence all $y_n$ from
some index onwards. This gives the forbidden convergence.

Otherwise, for each $n$ choose $b_n<x$ with $K_n\cap(b_n,x)=\varnothing$.
Take $y_n\in(b_n,x)$ outside $K_n$. Each $v<x$ belongs to $K_n$ for
all sufficiently large $n$, so eventually $v\le b_n<y_n$. Every convex
neighbourhood of $x$ contains such a $v$ and thus a tail of $y_n$.
Again the sequence converges, proving the claim.

Reverse the order to obtain the same conclusion above $x$. The two
compact sets together with $\{x\}$ form a compact neighbourhood of $x$.
Since [GO-spaces are Hausdorff](go-space-implies-t2.md), this gives
[regularity](t2-weakly-locally-compact-implies-regular.md) and hence
[local compactness](regular-weakly-locally-compact-implies-locally-compact.md).
$\blacksquare$
