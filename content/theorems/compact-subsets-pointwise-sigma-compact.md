---
name: Compact subspaces of pointwise function spaces on σ-compact domains
kind: general
concerns: {properties: [sigma-compact, metrizable, compact, frechet-urysohn]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_compact_subspace
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md) and $Y$
[metrizable](../properties/metrizable.md). Every [compact](../properties/compact.md)
subspace of the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $C\subseteq C_p(X,Y)$ be compact, $A\subseteq C$ and $f\in\overline A$.
Every finite power of $X$ is σ-compact, hence Lindelöf. Thus $X$ is
[$\omega$-Lindelöf](omega-lindelof-finite-powers.md) and $C_p(X,Y)$ has
[countable tightness](pointwise-function-space-countable-tightness.md).
Choose a countable $B\subseteq A$ with $f\in\overline B$. Its closure
is compact, since $C$ is closed in the Hausdorff function space.

Write $X=\bigcup_n K_n$ with each $K_n$ compact. On $K_n$ consider
$$
q_n\colon K_n\longrightarrow Y^B,\qquad x\longmapsto (g(x))_{g\in B}.
$$
This is a quotient map onto its compact metrizable image $M_n$. Each
$g\in B$ restricts on $K_n$ to a coordinate function composed with $q_n$.
By continuity of restriction and the [closed image of pullback](pointwise-function-space-quotient.md),
each $h\in\overline B$ likewise restricts to a continuous function on
$M_n$ composed with $q_n$.

Lift a countable dense subset of each $M_n$ to a countable set $D_n$
in $K_n$. Values on $D_n$ distinguish the restrictions to $K_n$ by
continuity on $M_n$. Thus restriction to $D=\bigcup_n D_n$ injects
$\overline B$ continuously into $Y^D$. Compactness makes this an
embedding. Since $Y^D$ is metrizable, some sequence from $B$ converges
to $f$. $\blacksquare$
