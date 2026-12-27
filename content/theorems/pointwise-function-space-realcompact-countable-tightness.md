---
name: Realcompactness of pointwise functions on a countably tight domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.countable-tightness, ~arg2.completely-regular, ~arg2.t1, ~arg2.second-countable, result.realcompact]
status: lean
lean: TopologyByExample.PrueferFunction.realcompact_transfer
---
## Statement

Let $X$ have [countable tightness](../properties/countable-tightness.md)
and let $Y$ be second countable, completely regular and $T_1$.
Then the [pointwise function space](../operators/pointwise-function-space.md)
$Z=C_p(X,Y)$ is [realcompact](../properties/realcompact.md).

## Proof

*Testing realcompactness.* The space $Z$ is completely regular and
$T_1$ as a subspace of $Y^X$. By the
[evaluation criterion](realcompact-evaluation-criterion.md) it
suffices to show that every ultrafilter $\mathcal F$ on $Z$ along
which all continuous real functions converge in $\mathbb R$ has
a limit in $Z$. Indeed, a point in the closure of the evaluation
image is the limit of the image of some ultrafilter, and convergence
of each coordinate is just the hypothesis on $\mathcal F$.

*Countable restrictions.* Every continuous map from $Z$ to a
realcompact space has a limit along $\mathcal F$. Embed that space
as a closed subspace of a product of real lines and take the
coordinate limits. In particular $Y$ is
[realcompact](completely-regular-t0-lindelof-implies-realcompact.md),
so evaluation at each $x\in X$ gives a limit $f(x)\in Y$.

For each countable $C\subseteq X$ the space $C_p(C,Y)$ is second
countable, completely regular and $T_1$ as a subspace of $Y^C$.
It too is realcompact. Restriction $Z\to C_p(C,Y)$ is continuous,
so it has a limit there. Uniqueness of limits in $Y$ identifies
that limit with $f|_C$, proving that $f|_C$ is continuous.

*Continuity on the domain.* Given $P$ closed in $Y$ and
$x\in\overline{f^{-1}(P)}$, take a countable set $C\subseteq f^{-1}(P)$
with $x\in\overline C$. By continuity on $C\cup\{x\}$ we have
$f(x)\in P$. Thus $f$ is continuous, and $\mathcal F$ converges to
$f$ in $Z$. $\blacksquare$
