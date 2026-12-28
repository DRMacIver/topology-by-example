---
name: The H-space property passes to each summand of a compact CW wedge
kind: general
concerns: {properties: [compact, cw-complex, path-connected, h-space]}
status: lean
lean: TopologyByExample.WedgeAt.cw_summands
---
## Statement

Let $X,Y$ be [path connected](../properties/path-connected.md)
[compact](../properties/compact.md) [CW-complexes](../properties/cw-complex.md)
and form the wedge $W$ by identifying any
$x_0\in X$ with any $y_0\in Y$ in their disjoint union.
If $W$ admits an
[H-space structure](../properties/h-space.md), then so do $X$ and $Y$.

## Proof

Let $\mu$ be a multiplication on $W$ with homotopy unit $e$.
Write $i\colon X\to W$ for the inclusion and $r\colon W\to X$
for the retraction collapsing $Y$ to $x_0$. Set $a=r(e)$.
We seek $j\colon X\to W$ with $j(a)=e$ and $rj$ homotopic to
the identity relative to $a$. If $e\in i(X)$ we can take $j=i$.

Otherwise $a=x_0$. Choose a path $\gamma$ in $Y$ from the identified
point to $e$. In $X$ take an [open neighbourhood contracting to
$x_0$](compact-cw-pointed-neighbourhood.md) with $x_0$ fixed. Run this
contraction with a continuous time parameter equal to one on a smaller
closed neighbourhood $A$ of $x_0$ and zero outside a closed set inside
the original neighbourhood. Such a parameter exists by
[normality](compact-t2-implies-normal.md). This gives a map $q$ collapsing
$A$ to $x_0$, homotopic to the identity relative to $x_0$ by scaling
the parameter from zero to its final value.

Choose $s\colon X\to[0,1]$ continuous with $s(x_0)=1$ and $s=0$ off
the interior of $A$. Put $j=iq$ off the interior of $A$ and
$j(x)=\gamma(s(x))$ on $A$. These prescriptions agree on the boundary,
$j(x_0)=e$ and $rj=q$.

Now use $r\mu(j(x),j(x'))$ as multiplication on $X$. At $(a,a)$
it takes the value $a$. The unit homotopies on $W$, composed with
$j$ and $r$, deform the translations by $a$ to $rj$ relative to $a$.
Follow these by the chosen homotopy to the identity. Interchanging
the two summands gives the result for $Y$. $\blacksquare$
