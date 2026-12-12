---
name: Normal finite-dimensional spaces are weakly infinite-dimensional
kind: implication
hypotheses: [normal, finite-dimensional]
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional
---
## Statement

Every [normal](../properties/normal.md) [finite-dimensional](../properties/finite-dimensional.md) space is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Suppose $\dim X\le n$, and let $(A_i,B_i)$ be a sequence of pairs of disjoint closed sets. It suffices to find partitions with empty intersection for the first $n+1$ pairs. Normality supplies individual partitions for all remaining pairs.

Take the common refinement of the first $n+1$ covers $\{X\setminus A_i,X\setminus B_i\}$ by intersecting one member from each. Shrink this finite open cover to an open cover $(V_j)$ of multiplicity at most $n+1$. Choose a continuous partition of unity $(\phi_j)$ with $\{\phi_j>0\}\subseteq V_j$. Indeed, by normality we can shrink the cover once more to sets whose closures lie in the respective $V_j$, by [shrinking one member at a time](normal-less-than-continuum-implies-dim-at-most-one.md). Use Urysohn functions equal to one on these closures and zero off the corresponding $V_j$, and divide by their sum.

For each $j$ choose $v_j\in\mathbb R^{n+1}$ whose $i$th coordinate is negative if $V_j$ meets $A_i$ and positive if $V_j$ meets $B_i$. These conditions are compatible by the choice of the refinement. Choose the vectors so that any at most $n+1$ are linearly independent. At each step the sign conditions define a nonempty open set, and the spans of at most $n$ previously chosen vectors form a finite union of proper subspaces with empty interior.

Then $g(x)=\sum_j\phi_j(x)v_j$ never vanishes, since at each point at most $n+1$ coefficients are positive and their sum is one. Its $i$th coordinate is negative on $A_i$ and positive on $B_i$. Thus the sets $\{g_i=0\}$ are the desired partitions. $\blacksquare$
