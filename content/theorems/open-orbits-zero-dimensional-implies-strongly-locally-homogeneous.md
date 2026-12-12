---
name: Zero-dimensional spaces with open homeomorphism orbits are strongly locally homogeneous
kind: implication
hypotheses: [zero-dimensional, open-orbits]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.openOrbits_zeroDimensional_slh
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Let $x$ belong to an open set $W$. Choose a clopen neighbourhood $U$ of $x$
inside the intersection of $W$ with the orbit of $x$. Given $a,b\in U$,
there is a homeomorphism $h$ of the space taking $a$ to $b$.

Suppose some clopen set $A$ contains $a$ and misses $b$. Put
$$
B=U\cap A\cap h^{-1}(U\setminus A).
$$
Then $B$ and $h(B)$ are disjoint clopen subsets of $U$ containing $a$ and
$b$ respectively. Use $h$ on $B$, $h^{-1}$ on $h(B)$ and the identity
elsewhere. This gives an involution continuous on each of three clopen
pieces, hence a homeomorphism fixing every point outside $U$.

Otherwise $a$ and $b$ belong to the same clopen sets, by taking complements.
Since the clopen sets form a base, interchanging $a$ and $b$ and fixing all
other points preserves every open set. This again gives the required
homeomorphism. $\blacksquare$

In particular, a disconnected [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md)
space is strongly locally homogeneous if it is
[weakly locally compact](../properties/weakly-locally-compact.md).
Indeed, it is [totally separated](strongly-2-homogeneous-not-connected-implies-totally-separated.md),
hence Hausdorff and totally disconnected, so weak local compactness gives
[zero-dimensionality](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
The space has just one orbit by strong 2-homogeneity.
