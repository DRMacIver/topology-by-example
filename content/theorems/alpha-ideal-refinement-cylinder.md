---
name: 'Recovering $\alpha$-properties from a cylinder in an ideal refinement'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, has-nontrivial-convergent-sequence]
  operators: [finite-blade-fan]
status: lean
lean: TopologyByExample.Alpha.Refinement.reflect
---
## Statement

Let $Z_{\mathcal J}$ be the
[refinement by an ideal](alpha-ideal-refinement.md) of $Z$.
Suppose $f:X\times Y\to Z$ is an embedding, $Y$ admits a
[convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md)
and for each $E\in\mathcal J$ the projection of $f^{-1}(E)$ on $Y$
is finite.

For $k=1,1.5,2,3,4$, if $Z_{\mathcal J}$ has $\alpha_k$, then so
does $X$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

Take eligible sets $S_n$ converging to $x$ in $X$. Label the points
of $\bigcup_n S_n$ injectively with terms of a sequence of distinct
points of $Y$ converging to $y$. Write $\ell(a)$ for the label of $a$.
In each row, the pairs $(a,\ell(a))$ converge to $(x,y)$, since a
neighbourhood of $y$ excludes only finitely many labels.

The images $f(a,\ell(a))$ in each row therefore converge to $f(x,y)$
in $Z$. Each $E\in\mathcal J$ can contain only finitely many of the
images, since it meets the cylinder at only finitely many heights.
Thus the rows converge in $Z_{\mathcal J}$ as well. Choose an
$\alpha_k$-amalgamation there. It still converges in $Z$. Pulling it
back through the embedding and projecting to $X$ gives a set
converging to $x$. This projection recovers the original points
bijectively from their labelled copies, preserving all the required
intersections and differences. $\blacksquare$
