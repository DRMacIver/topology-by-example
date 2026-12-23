---
name: Three spaces with many limits along ultrafilters
kind: general
status: lean
lean: TopologyByExample.LayeredPairs.pairGround
---
## Statement

Let $X$ be the [absolute](../operators/iliadis-absolute.md) of the Cantor set, the [Stone space of the Lebesgue measure algebra](../spaces/measure-algebra-stone-space/index.md) or the [remainder $\beta\mathbb N\setminus\mathbb N$](../spaces/stone-cech-remainder/index.md). Then $X$ is a nonempty regular Hausdorff space without isolated points, and the following conditions hold.

- $|X|=2^{\mathfrak c}$, and $X$ has a base with at most $\mathfrak c$ elements.
- The space $X$ is not [countably tight](../properties/countable-tightness.md).
- For any injective sequences $a,b:\mathbb N\to X$ and any set $F\subseteq X$ with $|F|<2^{\mathfrak c}$ there is a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$ along which $a$ and $b$ converge to points of $X\setminus F$.

## Proof

First let $X$ be the absolute $K$ of the Cantor set or the Stone space $S$ of the measure algebra. Both are nonempty compact Hausdorff spaces without isolated points. For $K$ this is shown [together with the definition of a related space](../spaces/paired-cantor-absolute/index.md), and $S$ is [compact](../spaces/measure-algebra-stone-space/compact.md), [Hausdorff](../spaces/measure-algebra-stone-space/t2.md) and [has no isolated points](../spaces/measure-algebra-stone-space/has-isolated-point.md). Both spaces are extremally disconnected, that is, the closures of open sets are open: [the absolute](iliadis-absolute-separation.md) and [the Stone space](../spaces/measure-algebra-stone-space/extremally-disconnected.md).

The Cantor set has at most $\mathfrak c$ regular open subsets, and $K$ has a base that is indexed by them. The space $S$ also has [a base with at most $\mathfrak c$ elements](../spaces/measure-algebra-stone-space/weight-at-most-c.md). A point of a Hausdorff space is determined by the members of a base that contain it, so $|X|\le2^{\mathfrak c}$. Extremally disconnected spaces are [$F$-spaces](extremally-disconnected-implies-f-space.md), and infinite compact Hausdorff $F$-spaces [contain a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md). The space $\beta\mathbb N$ has [$2^{\mathfrak c}$ points](../spaces/stone-cech-naturals/cardinality-2-to-c.md). So $|X|=2^{\mathfrak c}$, and $X$ is [not countably tight](contains-beta-nat-implies-not-countable-tightness.md).

We show the third condition for $X$. An injective sequence is *discrete* if each term has a neighbourhood that contains no other term. Let $c$ be a discrete sequence in $X$, and let $u$ and $v$ be different ultrafilters on $\mathbb N$. We show that $\lim_uc\ne\lim_vc$. Since $X$ is regular, the terms $c_n$ have disjoint open neighbourhoods $O_n$, which can be chosen one after the other. Let $M\in u$ be a set that does not belong to $v$. The unions of the sets $O_n$ for $n\in M$ and for $n\notin M$ are disjoint open sets. As $X$ is extremally disconnected, their closures are disjoint. The first closure contains $\lim_uc$ and the second one contains $\lim_vc$.

Let $a$ and $b$ be injective sequences in $X$. An infinite Hausdorff space has [infinitely many disjoint nonempty open subsets](infinite-hausdorff-disjoint-open-sequence.md), so every infinite subset of $X$ contains an infinite discrete one. We apply this to the terms of $a$ and then to the corresponding terms of $b$. This gives an injective map $k:\mathbb N\to\mathbb N$ for which $a\circ k$ and $b\circ k$ are discrete. Since different ultrafilters give different limits, there are fewer than $2^{\mathfrak c}$ ultrafilters $u$ with $\lim_u(a\circ k)\in F$ or $\lim_u(b\circ k)\in F$. Only countably many ultrafilters are principal. As there are $2^{\mathfrak c}$ ultrafilters on $\mathbb N$, some free ultrafilter $u$ satisfies neither condition. Its image under $k$ is free, since $k$ is injective, and $a$ and $b$ converge along this image to points outside $F$.

Now let $X=\beta\mathbb N\setminus\mathbb N$. It is a nonempty [compact](../spaces/stone-cech-remainder/compact.md) [Hausdorff](../spaces/stone-cech-remainder/t2.md) space, and the sets $\{u\in X:A\in u\}$ with $A\subseteq\mathbb N$ form a base with at most $\mathfrak c$ elements. Such a set is nonempty only if $A$ is infinite. Then $A$ is the union of two disjoint infinite sets, and each of them belongs to some free ultrafilter. So $X$ has no isolated points. It is an infinite closed subset of $\beta\mathbb N$, so it [contains a copy of $\beta\mathbb N$](stone-cech-infinite-closed-copy.md). Hence it has $2^{\mathfrak c}$ points and is not countably tight. The space $K$ contains a copy of $\beta\mathbb N$, and thus a closed subspace homeomorphic to $X$. The third condition for sequences in this subspace follows from the condition for $K$, because the limits belong to the subspace. $\blacksquare$
