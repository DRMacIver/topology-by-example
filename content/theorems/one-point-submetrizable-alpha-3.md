---
name: 'The property $\alpha_3$ at infinity for submetrizable spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.weakly-locally-compact, ~arg1.submetrizable, result.alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_submetrizable
lean_proof: "fun h k ↦ @TopologyByExample.Alpha.three_onePoint_submetrizable X _ h k"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [weakly locally compact](../properties/weakly-locally-compact.md)
[submetrizable](../properties/submetrizable.md) space has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

Choose a continuous injection $f:X\to M$ into a metric space. Then
$X$ is Hausdorff, so its compact neighbourhoods give local compactness.
It is also
[first countable](locally-compact-compression-first-countable.md).
At each point of the open copy of $X$ we can therefore use
[first countability](first-countable-implies-alpha-1.md).

Suppose $S_n$ are countably infinite sets converging to $\infty$.
Delete $\infty$ from each. The closure $C$ in $M$ of the images of
all these points is separable and metrizable, so it
[embeds in the Hilbert cube](../spaces/hilbert-cube/results/separable-metrizable-embeds.md)
$H$. Write $g:f^{-1}(C)\to H$ for the resulting continuous
injection. Its domain is closed in $X$.

Some $r\in H$ has the property that every neighbourhood of $r$ contains
infinitely many points of $g[S_n]$ for arbitrarily large $n$. Otherwise
finitely many neighbourhoods witnessing failure would cover $H$, making
$g[S_n]$ finite for all sufficiently large $n$.

The fibre over $r$ is empty or a singleton. Choose a compact $K\subseteq X$
containing it in its interior. For a decreasing neighbourhood base
$U_j$ at $r$, choose strictly increasing indices $n_j$ such that
$S_{n_j}\cap g^{-1}(U_j)$ is infinite. Removing $K$ from each leaves
an infinite set $T_j$, by convergence to $\infty$.

For any compact $L\subseteq X$, the image under $g$ of
$(L\setminus\operatorname{int}K)\cap f^{-1}(C)$ is compact and misses
$r$. Consequently all sufficiently late $T_j$ miss $L$, and each
earlier $T_j$ meets $L$ only finitely. Thus $\bigcup_j T_j$ converges
to $\infty$ and meets infinitely many $S_n$ in infinite sets.
$\blacksquare$
