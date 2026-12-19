---
name: Lifting the Fréchet–Urysohn property with finitely many exceptions
kind: general
concerns:
  properties: [t2, compact, frechet-urysohn]
status: lean
lean: TopologyByExample.DeletedSquare.PsiCompact.frechet_of_finite_fibres
---
## Statement

Let $X,Y$ be [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) spaces with $Y$
[Fréchet–Urysohn](../properties/frechet-urysohn.md).
Suppose $f:X\to Y$ has finite fibres and its restriction to
$X\setminus E$ is continuous for some finite $E$. Then $X$ is
Fréchet–Urysohn.

## Proof

Let $x\in\overline S$. The closed sets
$\overline{f(S\cap U)}$, for neighbourhoods $U$ of $x$, have the
finite intersection property. Take $y$ in their intersection.
Choose a closed neighbourhood $U$ of $x$ missing every point of
$E\cup f^{-1}\{y\}$ other than $x$. Take a sequence from $f(S\cap U)$
converging to $y$ and lift it term by term to $S\cap U$.

For every open neighbourhood $V$ of $x$, the image of $U\setminus V$
is compact by continuity there and misses $y$. It is therefore closed
and the original sequence eventually misses it. The lifts eventually
lie in $V$, proving convergence to $x$. $\blacksquare$
