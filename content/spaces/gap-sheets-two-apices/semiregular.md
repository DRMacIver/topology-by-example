---
value: true
status: lean
lean: instance
---
We show that every point has a neighbourhood base of open sets $W$ with $\operatorname{int}\overline W=W$. Every clopen set has this property.

If $x$ is isolated, then $\{x\}$ is clopen, since the space is [Hausdorff](t2.md). Let $x=e_\alpha$ with $\alpha>0$. Then
$$N(\beta,\alpha,F)=(D_\alpha\setminus D_\beta)\setminus F,$$
where the [initial segments $D_\alpha$ and $D_\beta$ are clopen](results/initial-segments-clopen.md) and $F$ is a finite set of isolated points. So the basic neighbourhoods of $x$ are clopen.

Let $x=\infty_l$ and $W=V_l(S)$. An isolated point lies in $\overline W$ only if it lies in $W$. Let $\alpha>0$. Every neighbourhood of $e_\alpha$ contains a set $N(\beta,\alpha,F)$, and hence a point $(n,1-l)$, since $A_\alpha\setminus A_\beta$ is infinite. This point is not in $\overline W$. So $e_\alpha\notin\operatorname{int}\overline W$. The sheet of the other apex is an open set disjoint from $W$, so this apex is not in $\overline W$. Hence $\operatorname{int}\overline W=W$. $\blacksquare$
