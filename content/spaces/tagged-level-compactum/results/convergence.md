---
name: 'Convergence at infinity'
order: 1
status: lean
lean: TopologyByExample.TaggedLevels.Compactum.converges
---
## Statement

For $A\subseteq X$, every neighbourhood of $\infty$ contains all but
finitely many points of $A$ if and only if $A\cap C_f$ is finite for
every $f\in S$.

## Proof

*Finite intersections suffice.* Any compact $K\subseteq Y$ is covered
by finitely many sets of the form $\{p_f\}\cup C_f$ and finitely many
isolated singletons. Indeed, all these open sets together cover $Y$.
Each of them meets $A$ in a finite set, so $A\cap K$ is finite.

*Convergence forces finite intersections.* The set $\{p_f\}\cup C_f$
is [compact](../../../families/psi-spaces/values/compact-open-basis.md)
and hence closed in the [Hausdorff](../../../families/psi-spaces/values/t2.md)
space $Y$. Its complement in $X$ is a neighbourhood of $\infty$, so
$A$ meets $C_f$ only finitely. $\blacksquare$
