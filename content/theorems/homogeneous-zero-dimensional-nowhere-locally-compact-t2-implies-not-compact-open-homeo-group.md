---
name: Nonempty homogeneous zero-dimensional nowhere locally compact Hausdorff spaces lack a compact-open topological homeomorphism group
kind: implication
hypotheses: [t2, zero-dimensional, homogeneous, nowhere-locally-compact]
conditions: [nonempty]
conclusion: ~compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
---
## Statement

No nonempty [homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md),
[nowhere locally compact](../properties/nowhere-locally-compact.md) Hausdorff space
has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

*Moving points inside an open set.* Given $a,b$ in an open set $W \subseteq X$,
there is a homeomorphism of $X$ taking $a$ to $b$ and fixing every point outside $W$.
For $a=b$ take the identity. Otherwise choose a homeomorphism $t$ taking $a$ to $b$
and disjoint open neighbourhoods $P,Q$ of $a,b$ respectively inside $W$. Take a
clopen neighbourhood $A$ of $a$ contained in $P \cap t^{-1}(Q)$. The sets $A$ and
$t(A)$ are disjoint and clopen. Use $t$ on $A$, $t^{-1}$ on $t(A)$ and the identity
elsewhere. The resulting map is continuous on a clopen partition and is its own inverse.

*Failure of continuity at the identity pair.* Choose $x \in X$. Since the compact set
$\{x\}$ has empty interior, there is another point. Choose disjoint nonempty open
sets $U,W$ with $x \in U$. If composition were continuous, the neighbourhood
$S(\{x\},U)$ of the identity would admit a basic neighbourhood
$$
N = \bigcap_{i=1}^n S(K_i,U_i)
$$
of the identity such that $g(f(x)) \in U$ for all $f,g \in N$. Indeed, intersect
the two identity neighbourhoods supplied by continuity and take a basic neighbourhood
inside the intersection.

Put $K = \bigcup_{i=1}^n K_i$. Each $K_i$ is closed by Hausdorffness and lies in
$U_i$. Choose an open neighbourhood $V$ of $x$ contained in every $U_i$ for which
$x \in K_i$ and disjoint from every $K_i$ missing $x$. Every homeomorphism fixing
$X \setminus V$ pointwise belongs to $N$, since it maps $V$ onto itself. Every
homeomorphism fixing $K$ pointwise also belongs to $N$.

The compact set $K$ has empty interior, so choose $y \in V \setminus K$ and
$w \in W \setminus K$. Using the first part in $V$, move $x$ to $y$ by a
homeomorphism $f$ fixing $X \setminus V$ pointwise. Using it in the open set
$X \setminus K$, move $y$ to $w$ by a homeomorphism $g$ fixing $K$ pointwise.
Then $f,g \in N$ but $g(f(x)) = w \notin U$, a contradiction. $\blacksquare$
