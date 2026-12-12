---
name: Finite-dimensional T₁ spaces are sober
kind: implication
hypotheses: [finite-dimensional, t1]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_t1_finiteDimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[T₁](../properties/t1.md) space is [sober](../properties/sober.md).

## Proof

Let $F$ be a closed irreducible subset of $X$. The covering dimension
bound passes to $F$. Indeed, extend each member of a finite open cover
of $F$ to an open set of $X$ and add $X\setminus F$ to each extension.
Shrink the resulting cover of $X$ and restrict to $F$. The bound on
the number of sets containing each point still holds.

Thus $F$ is a finite-dimensional hyperconnected T₁ space, so it is
[finite](hyperconnected-t1-finite-dimensional-implies-finite.md).
A finite T₁ space is discrete. Since $F$ is nonempty and hyperconnected,
it consists of one point, which is its unique generic point.
$\blacksquare$
