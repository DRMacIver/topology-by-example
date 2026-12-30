---
name: KC Fréchet–Urysohn spaces with dense isolated points and a compact-open topological homeomorphism group are Hausdorff
kind: implication
hypotheses: [kc-space, frechet-urysohn, compact-open-homeo-group, dense-isolated-points]
conclusion: t2
status: lean
lean: TopologyByExample.CompactOpenTests.t2_of_group
---
## Statement

Let $X$ be a [KC](../properties/kc-space.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[dense isolated points](../properties/dense-isolated-points.md).
If the homeomorphism group is a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
then $X$ is [Hausdorff](../properties/t2.md).

## Proof

Write $[K,U]=\{h:h(K)\subseteq U\}$ for a compact-open test.
Given a neighbourhood $M$ of the identity and $p\in X$, there is
an open neighbourhood $P$ of $p$ such that every transposition
of two isolated points of $P$ belongs to $M$. These transpositions
are homeomorphisms since isolated points are clopen by the KC property.
For each of finitely many tests $[K,U]$ defining a basic neighbourhood
inside $M$, require $P\subseteq U$ if $p\in K$ and
$P\subseteq X\setminus K$ otherwise. This is possible since every
$K$ is closed.

Fix distinct points $p,q$. Choose a sequence of isolated points
converging to $p$ in $X\setminus\{q\}$. Its range together with $p$
is a compact set $A$, hence closed. Similarly choose a sequence of
isolated points converging to $q$ in $X\setminus A$, giving a compact
set $B$ disjoint from $A$.

By continuity of composition take identity neighbourhoods $M,N$
such that $g\circ f\in[A,X\setminus B]$ whenever $f\in M$ and
$g\in N$. Choose $P$ at $p$ for $M$ and $Q$ at $q$ for $N$ as above.
Shrink $P$ to miss $B$ and $Q$ to miss $A$. If $P$ and $Q$ meet,
choose an isolated point $y$ in their intersection, a term $x$ of
the first sequence in $P$ and a term $z$ of the second in $Q$.
The transpositions $(x\,y)$ and $(y\,z)$ then give a composite
carrying $x\in A$ to $z\in B$, a contradiction. $\blacksquare$

The proof uses only the continuity of composition.
