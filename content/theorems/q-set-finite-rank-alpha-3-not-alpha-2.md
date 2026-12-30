---
name: 'A large $Q$-set separates $\alpha_3$ from $\alpha_2$ in a completely normal compactum'
kind: general
concerns:
  properties: [compact, t2, completely-normal, finite-cantor-bendixson-rank, alpha-3, alpha-2]
status: lean
lean: TopologyByExample.Alpha.exists_three_not_two_of_qSet
---
## Statement

Suppose there is a [$Q$-set](../axioms/uncountable-q-set.md) in Cantor
space of cardinality at least the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
Then there is a [completely normal](../properties/completely-normal.md)
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space with empty third [Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
that has [$\alpha_3$](../properties/alpha-3.md) and fails
[$\alpha_2$](../properties/alpha-2.md).

## Proof

*The almost disjoint family.* Let $T$ be such a $Q$-set. Take an
unbounded family $(f_x)_{x\in T}$ in $\mathbb N^{\mathbb N}$ under
eventual domination, repeating functions if necessary. Use the
countable set of pairs $(s,k)$ of a finite binary string and a natural
number. For $x\in T$ let
$$
A_x=\{(x\mathbin{\upharpoonright} n,k):n\in\mathbb N,\ k\le f_x(n)\}.
$$
These sets are infinite and pairwise almost disjoint. Distinct branches
have only finitely many common prefixes, and each prefix contributes
finitely many pairs to $A_x$.

*The space.* Form the [Ψ-space](../families/psi-spaces/index.md) of
these sets. For each $S\subseteq T$ there is a
[partitioner of the branches](psi-branch-partitioners.md), a set $Z$
of strings containing all but finitely many prefixes of every $x\in S$
and only finitely many of each $x\in T\setminus S$. Then $Z\times
\mathbb N$ is a partitioner for the new traces. The
[normality criterion](../families/psi-spaces/results/normality.md)
gives normality. The Ψ-space is developable, so its closed sets
[are $G_\delta$](developable-implies-gdelta-space.md). It is therefore
[perfectly normal](normal-gdelta-space-implies-perfectly-normal.md),
hence [completely normal](perfectly-normal-implies-completely-normal.md).

The Ψ-space is [Hausdorff](../families/psi-spaces/values/t2.md) and has
a [compact open base](../families/psi-spaces/values/compact-open-basis.md).
A tip together with its trace is a compact open neighbourhood of that tip.
Its [one-point compactification](../operators/one-point-compactification.md)
is compact Hausdorff and
[completely normal](one-point-compactification-completely-normal-of-t2.md).
The pairs are isolated. After removing them the tips are isolated, and
only the point $\infty$ can remain after two derivatives. The third
derivative is therefore empty. Finite rank implies
[weak $\sigma$-discreteness](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md)
and hence [$\sigma$-discreteness](weakly-sigma-discrete-implies-sigma-discrete.md).
The [core-compact case](completely-normal-sigma-discrete-core-compact-implies-alpha-3.md)
gives $\alpha_3$.

*The obstruction.* For every string $s$ the set
$C_s=\{(s,k):k\in\mathbb N\}$ is closed discrete in the Ψ-space, since
it meets each $A_x$ in a finite set. It therefore meets each compact
subset in a finite set and converges to $\infty$.

Suppose a set converging to $\infty$ met every $C_s$. Choose a point
$(s,k_s)$ from each intersection. For each $x\in T$ the compact set
consisting of $A_x$ and its tip contains only finitely many chosen
points. Thus $f_x(n)<k_{x\mathbin{\upharpoonright} n}$ for all
sufficiently large $n$. The function
$$
g(n)=\max\{k_s:s\in 2^n\}
$$
eventually dominates every $f_x$, a contradiction. In particular
$\alpha_2$ fails for an enumeration of the sets $C_s$. $\blacksquare$

The example also fails
[strict Fréchet–Urysohn selection](strictly-frechet-urysohn-implies-alpha-2.md).
