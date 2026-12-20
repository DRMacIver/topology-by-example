---
name: Directed suprema as values of maps from Cantor cubes
kind: general
concerns:
  properties: [d-space, scott, k2-space, pseudoradial]
status: lean
lean: TopologyByExample.ScottCube.exists_map
---
## Statement

Let $D$ be a nonempty directed subset of a [$d$-space](../properties/d-space.md)
$X$, ordered by specialisation, and put $s=\sup D$. Identify subsets of
$D$ with their characteristic functions in the Cantor cube $\{0,1\}^D$,
with each factor discrete. There is a continuous map
$f:\{0,1\}^D\to X$ such that $f(D)=s$ and $f(F)\in D$ for every
finite $F\subseteq D$, including $\varnothing$.

## Proof

*Monotone finite bounds.* For each finite $F\subseteq D$ choose a
bound $b(F)\in D$ above every point of $F$ and above every $b(G)$
for $G\subsetneq F$. Choose in order of increasing finite cardinality.
Only finitely many earlier values enter any one choice. Directedness
gives the bound, with any element of $D$ serving for the empty set.

*Extension to the cube.* Put
$$
 f(A)=\sup\{b(F):F\subseteq A,\ F\text{ finite}\}.
$$
This family is nonempty and directed, since $b(F\cup G)$ bounds
$b(F)$ and $b(G)$. The $d$-space property gives the supremum and
puts it in the closure of the family. For finite $A$ its greatest
element is $b(A)$. For $A=D$ it is cofinal in $D$, because
$x\leq b(\{x\})$ for every $x\in D$.

*Continuity.* If $U$ is open and contains $f(A)$, choose a finite
$F\subseteq A$ with $b(F)\in U$ by the closure assertion. The
condition $F\subseteq A'$ defines an open neighbourhood of $A$ in
the cube. Throughout this neighbourhood $f(A')\geq b(F)$, so
$f(A')\in U$. $\blacksquare$
