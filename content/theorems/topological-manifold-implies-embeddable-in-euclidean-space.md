---
name: 'Euclidean embeddings of topological manifolds'
kind: implication
hypotheses: [topological-manifold]
conclusion: embeddable-in-euclidean-space
status: lean
lean: TopologyByExample.LocalModels.Manifold.euclideanEmbeddable
cross_ids:
  pi-base: [T000461]
---
## Statement

Every topological manifold embeds in a finite-dimensional Euclidean space.

## Proof

Let $X$ be an $n$-manifold and let $Y$ be its one-point compactification.
The charts give local compactness, so $Y$ is compact Hausdorff. From a
countable base of $X$ take the closures in $X$ of those members whose
closures are compact and lie in a chart. Adjoin the singleton at infinity.
Each of these compact sets admits a continuous injection into $\mathbb R^n$.
Every neighbourhood of a point contains one of the sets containing that
point, since in $X$ we can first shrink the neighbourhood to a compact
neighbourhood inside a chart.

Write $E=\mathbb R^{2n+1}$. For two disjoint members $A,B$ of the family,
the maps in $C(Y,E)$ taking $A$ and $B$ to disjoint sets form an open set
in the uniform metric. Indeed, disjoint compact images have disjoint open
neighbourhoods.

To see density, fix $f\in C(Y,E)$ and $\varepsilon>0$. Identify $A$ and $B$
separately with compact subsets of $\mathbb R^n$ by the injections above.
Extend the two restrictions of $f$ to all of $\mathbb R^n$ by Tietze's theorem
and approximate the extensions within $\varepsilon/2$ by continuously differentiable maps $g,h$.
The image of
$$
(u,v)\longmapsto h(v)-g(u)
$$
has Hausdorff dimension at most $2n$, since the map is locally Lipschitz.
Thus the image has empty interior. Choose a vector $w$ outside it with
$\lVert w\rVert<\varepsilon/2$. The maps $g+w$ and $h$ have disjoint images.

On $A$ and $B$ replace $f$ by these two maps in their respective coordinates.
The change on $A\cup B$ is continuous and takes values in the open
$\varepsilon$-ball about zero. This ball is homeomorphic to $E$, so Tietze's
theorem extends the change to all of $Y$ within the same ball. Adding it to
$f$ gives the desired approximation.

The uniform metric is complete. By the Baire category theorem some map
separates every disjoint pair in the countable family. Any two distinct
points of $Y$ lie in disjoint members, so the map is injective. Compactness
makes it an embedding, which we restrict to $X$.
$\blacksquare$
