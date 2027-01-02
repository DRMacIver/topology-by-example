---
name: 'A maximality test for $\alpha_4$ on compactified Ψ-spaces'
kind: general
concerns:
  properties: [alpha-4, compact, t2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Orthogonal.four_iff_extension
---
## Statement

Let $\mathcal A$ be an almost disjoint family of infinite subsets
of $\mathbb N$. Write $K(\mathcal A)$ for the one-point
compactification of its [Ψ-space](../families/psi-spaces/index.md).
A set is *orthogonal* to a family if it meets each member finitely.

Then $K(\mathcal A)$ has [$\alpha_4$](../properties/alpha-4.md)
if and only if the following holds for every extension by countably
infinitely many new members $D_0,D_1,\ldots$ preserving almost
disjointness. There is an infinite subset of $\bigcup_n D_n$
orthogonal to the entire extended family.

## Proof

Use the [integer test](compact-psi-alpha-correspondence.md), in which
convergence means orthogonality to $\mathcal A$.

*From $\alpha_4$ to extensions.* Suppose $\alpha_4$ holds. For
each $n$ take
$$
 S_n=D_n\setminus\bigcup_{j<n}D_j.
$$
These are infinite disjoint rows orthogonal to $\mathcal A$.
An $\alpha_4$ selection meets infinitely many rows and is orthogonal
to $\mathcal A$. Retain one selected point per row met. For fixed
$j$, only rows with $n\le j$ can contribute points to $D_j$.
Hence the infinite set retained is orthogonal to the extended
family.

The same proof works inside any $T\subseteq\mathbb N$ with
$T\cap D_n$ infinite for every $n$, by intersecting each $S_n$
with $T$ before selecting.

*From extensions to $\alpha_4$.* If $\alpha_4$ fails, take a
witnessing sequence of
infinite rows orthogonal to $\mathcal A$. Thin them to disjoint
infinite rows by choosing distinct points successively from each
row in a list repeating every row infinitely often. The thinned
rows themselves form the desired extension. An infinite orthogonal
subset of their union would meet each row finitely, hence meet
infinitely many rows, contradicting the failure. This also shows
that failure can always be witnessed by a pairwise disjoint
family of new members. $\blacksquare$

The role of the new members is important. A maximal almost disjoint
family admits no extension at all, and its compactification
[even has $\alpha_1$](alpha-4-psi-mad-deletion.md).
