---
name: Countability of nowhere locally compact first countable separable σ-compact Hausdorff CDH spaces
kind: implication
hypotheses:
- first-countable
- separable
- sigma-compact
- nowhere-locally-compact
- t2
- countable-dense-homogeneous
conclusion: countable
status: lean
lean: TopologyByExample.LiphamSigmaCompact.countable
---
## Statement

Every [first countable](../properties/first-countable.md),
[separable](../properties/separable.md), [$\sigma$-compact](../properties/sigma-compact.md)
[Hausdorff](../properties/t2.md) space that is
[nowhere locally compact](../properties/nowhere-locally-compact.md) and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
is [countable](../properties/countable.md).

## Proof

If $X$ is empty there is nothing to prove. Otherwise, write
$X=\bigcup_{n\in\mathbb{N}}K_n$ with the compact sets $K_n$ increasing.
Each has empty interior.

*Choosing a countable dense set.* At each point of a countable dense
subset of $X$ take a countable neighbourhood base of open sets.
List their union as $B_0,B_1,\dots$, with repetitions if necessary.
Every nonempty open set contains some $B_n$. Choose $d_n\in B_n\setminus K_n$.
Then $D=\{d_n:n\in\mathbb{N}\}$ is dense and $D\cap K_n$ is finite for
each $n$, since it contains only points chosen before stage $n$.

*Every compact subspace is [scattered](../properties/scattered.md).*
Otherwise some compact subspace $K$ contains a nonempty subset $S$
without isolated points. There is a countable nonempty subset $T$ of
$S$ without isolated points. Start with one point. At each stage,
for every point chosen so far, take a countable neighbourhood base
in $S$ and add another point of $S$ from each basic neighbourhood,
distinct from the point in question. The union over all finite stages
has the required properties.

By countable dense homogeneity there is a homeomorphism $h$ of $X$
carrying $D\cup T$ onto $D$. The closed sets $h^{-1}(K_n)$ cover $X$,
and each meets $T$ in only finitely many points. The closure $P$ of $T$
in $K$ is compact Hausdorff. By the Baire category theorem, some
$h^{-1}(K_n)$ contains a nonempty relatively open subset of $P$.
Its trace on $T$ is a nonempty finite open subset of $T$, impossible
since every finite Hausdorff subspace is discrete and $T$ has no
isolated points.

Each $K_n$ is therefore
[countable by first countability, scatteredness, compactness and the Hausdorff property](compact-t2-scattered-first-countable-implies-countable.md).
Their union is countable. $\blacksquare$
