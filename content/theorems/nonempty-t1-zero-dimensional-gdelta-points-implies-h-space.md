---
name: Nonempty zero-dimensional T₁ spaces with $G_\delta$ points admit H-space structures
kind: implication
hypotheses: [t1, zero-dimensional, gdelta-points]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.QuotientImplications.admitsHSpace_of_gdelta_point
---
## Statement

Every nonempty [zero-dimensional](../properties/zero-dimensional.md) [T₁](../properties/t1.md) space [whose points are $G_\delta$](../properties/gdelta-points.md) admits an [H-space structure](../properties/h-space.md).

## Proof

Fix a point $e$. Write $\{e\}=\bigcap_nV_n$ with each $V_n$ open, and choose a clopen
neighbourhood $U_n\subseteq V_n$ of $e$ for each $n$, so $\bigcap_nU_n=\{e\}$. For $x\ne e$ let $r(x)$ be the first $n$ with
$x\notin U_n$, and put $r(e)=\infty$. Define $xy$ to be the argument of smaller rank, choosing $x$
in a tie. Then $ex=xe=x$. For each finite $n$ the sets on which $r=n$ and $r>n$ are clopen, so at
every pair other than $(e,e)$ the multiplication agrees on a neighbourhood with a projection. It
is continuous at $(e,e)$ because the product of two points is one of them. Thus $X$ is an
H-space with strict unit $e$. $\blacksquare$
