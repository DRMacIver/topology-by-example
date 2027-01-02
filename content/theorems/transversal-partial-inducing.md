---
name: The partial transversal dichotomy lifts to induced topologies
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.PartialAt.of_inducing
---
## Statement

Suppose $f:X\to Y$ [induces the topology](transversal-row-lift.md)
of $X$. If the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
holds at $f(x)$, then it holds at $x$.

## Proof

Let $(S_i)$ be pairwise disjoint countably infinite sets converging
to $x$. Suppose every thinning admits an infinite partial transversal
converging to $x$. We seek one set converging to $x$ that meets
infinitely many $S_i$ in infinite sets.

*Finite images.* Put $F=\{i:f[S_i]\text{ is finite}\}$. If $F$ is
infinite, apply the [lifting lemma](transversal-row-lift.md) with
$A=\emptyset$. The resulting set contains all but finitely many
points of $S_i$ for every $i\in F$.

*Disjoint rows in $Y$.* Suppose $F$ is finite. For each $i\notin F$
choose an infinite $R_i\subseteq f[S_i]$ so that the $R_i$ are
pairwise disjoint. To do this, enumerate the pairs
$(i,k)\in(\mathbb N\setminus F)\times\mathbb N$, choosing a fresh
point of $f[S_i]$ for each pair. Each $R_i$ converges to $f(x)$ by
continuity of $f$.

For any thinning $T_i\subseteq R_i$, thin $S_i$ to
$S_i\cap f^{-1}(T_i)$ for $i\notin F$ and keep the other rows
unchanged. The new rows are infinite since they map onto the $T_i$
outside $F$. Take a converging infinite partial transversal. Its
domain still contains infinitely many indices outside $F$. Project
those choices to obtain an infinite partial transversal of the $T_i$
converging to $f(x)$.

Apply the dichotomy at $f(x)$ to the $R_i$, indexed in increasing
order of $i\notin F$. Some $A$ converging to $f(x)$ meets infinitely
many $R_i$ in infinite sets. It therefore meets the corresponding
$f[S_i]$ in infinite sets. The lifting lemma gives the required
set in $X$. $\blacksquare$

If $f$ is onto, the converse holds at each $x$. Choose a section
$s:Y\to X$ with $s(f(x))=x$. The identity $s^{-1}(f^{-1}(V))=V$
for open $V\subseteq Y$ shows that $s$ is an embedding. Apply the
[subspace argument](subspace-partial-transversal.md) at $x$.
