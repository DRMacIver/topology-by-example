---
name: Hausdorff separation in countable coherent semiregular locally compact T₁ spaces
kind: implication
hypotheses: [countable, t1, coherent, semiregular, locally-compact]
conclusion: t2
status: lean
lean: TopologyByExample.CountableCoherentCore.t2Space_of_semiregular
---
## Statement

Every [countable](../properties/countable.md) [$T_1$](../properties/t1.md)
space that is [coherent](../properties/coherent.md),
[semiregular](../properties/semiregular.md) and
[locally compact](../properties/locally-compact.md) is Hausdorff.

## Proof

Suppose $x$ and $y$ are distinct points with no disjoint neighbourhoods.
Enumerate the space as $(z_n)_{n\geq 0}$. For each $n$ choose one of
$x,y$ distinct from $z_n$. This point has a compact neighbourhood $K_n$
missing $z_n$, since $\{z_n\}$ is closed. Choose a regular open
neighbourhood $R_n$ of the same point inside $K_n$.

The open set $A_n=R_0\cap\cdots\cap R_n$ is nonempty, since it is the
intersection of a neighbourhood of $x$ and one of $y$. Pick $z_j\in A_n$.
Then $A_n$ cannot lie in $\overline{R_j}$, for otherwise
$A_n\subseteq\operatorname{int}\overline{R_j}=R_j$, contrary to
$z_j\notin K_j$. Choose $s_n\in A_n\setminus\overline{R_j}$.
The sequence is eventually in $R_j$, so $s_n$ is not a cluster point
of the sequence. This holds for every $n$.

[Pass to a subsequence](countable-coherent-core-compact-d-space-implies-locally-compact.md)
that converges to each of its cluster points. Compactness of $K_0$
gives such a limit $z_i$. The range of the subsequence together with
$z_i$ is compact. Since all subsets are saturated in a $T_1$ space,
coherence makes its intersection with $K_i$ compact as well.

This intersection contains a tail of the subsequence, so contains
a cluster point. It omits $z_i$, leaving only terms of the original
sequence, none of which can be a cluster point. $\blacksquare$
