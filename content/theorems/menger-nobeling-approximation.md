---
name: "The Menger–Nöbeling approximation theorem"
kind: general
concerns: {properties: [finite-dimensional, metrizable, second-countable, embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.EuclideanRecognition.dense
---
## Statement

Let $X$ be a second countable metrizable space of covering dimension
at most $n$. If $d\geq 2n+1$, the bounded embeddings $X\to\mathbb R^d$ are dense
among bounded continuous maps in the uniform metric.

## Proof

Fix disjoint closed sets $A,B\subseteq X$. We first approximate any
bounded continuous $f$ by a bounded continuous map sending $A$ and $B$
a positive distance apart. Use the maximum norm. Given $\varepsilon>0$,
cover the closure of the bounded range by finitely many open balls of
radius $\varepsilon/4$. Intersect their inverse images with each of
$X\setminus A$ and $X\setminus B$. This finite open cover has an open
shrinking of multiplicity at most $n+1$. Take a subordinate partition
of unity $(u_i)$, and let $v_i$ be the corresponding ball centres.

Move each $v_i$ by less than $\varepsilon/4$ to a point $w_i$, so that
every set of at most $d+1$ of the new vertices is affinely independent.
At each step only finitely many proper affine spans need be avoided.
The map
$$
g(x)=\sum_i u_i(x)w_i
$$
lies within $\varepsilon/2$ of $f$ at every point by convexity.
Each of $g(A)$ and $g(B)$ lies in a finite union of closed simplices with
at most $n+1$ vertices apiece. No vertex index is used on both sides.
A simplex from each side uses at most $2n+2\leq d+1$ vertices in total,
so affine independence makes the two simplices disjoint. Compactness
gives the desired positive separation.

This separation condition is open in the uniform metric. Take a countable
base and impose it for $A=\overline U$ and $B=X\setminus V$ whenever
$U,V$ are basic and $\overline U\subseteq V$. The space of bounded
continuous maps is complete, so Baire's theorem gives a dense set of maps
satisfying all the conditions at once. For each $x$ and neighbourhood
$W$ choose $x\in U\subseteq\overline U\subseteq V\subseteq W$ by regularity.
A ball about the image of $x$ then has inverse image contained in $W$.
This proves both injectivity and continuity of the inverse on the image. $\blacksquare$
