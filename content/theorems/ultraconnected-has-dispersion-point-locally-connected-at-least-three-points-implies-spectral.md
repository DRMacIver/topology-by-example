---
name: Ultraconnected locally connected spaces with a dispersion point and at least three points are spectral
kind: implication
hypotheses: [ultraconnected, has-dispersion-point, locally-connected, at-least-three-points]
conclusion: spectral
status: lean
lean: TopologyByExample.spectralSpace_of_ultraconnected_dispersion_locallyConnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md), [locally connected](../properties/locally-connected.md) space with a [dispersion point](../properties/has-dispersion-point.md) and [at least three points](../properties/at-least-three-points.md) is [spectral](../properties/spectral.md).

## Proof

By the [excluded point characterisation for such spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md), there is a point $p \in X$ such that the nonempty open sets of $X$ are $X$ itself and the subsets omitting $p$.

1. *T₀:* Any two distinct points include at least one point $y \neq p$, whose singleton $\{y\}$ is open and separates the two points, or alternatively $X$ is a [door space](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-implies-door.md) and every [door space is T₀](door-implies-t0.md).
2. *Compact:* In any open cover of $X$, the open set covering $p$ must be $X$ itself.
3. *Basis of compact open sets, closed under finite intersections:* Every open set omitting $p$ is discrete in the subspace topology, so it is compact if and only if it is finite. The sets $X$ and $\{x\}$ ($x \neq p$) form a basis of compact open sets, and if $U, V$ are compact open, then $U \cap V$ is either $V$ (when $U = X$) or a subset of the finite set $U$ omitting $p$, hence compact.
4. *Sober:* Let $F \subseteq X$ be nonempty, closed, and irreducible. If $F = \{p\}$, then $p$ is its generic point. Otherwise pick $y \in F$ with $y \neq p$. Since $\{y\}^\mathsf{c}$ is closed, $F \subseteq \overline{\{y\}} \cup \{y\}^\mathsf{c}$, and irreducibility forces $F \subseteq \overline{\{y\}}$. As $F$ is closed, $F = \overline{\{y\}}$, so $y$ is a generic point of $F$. $\blacksquare$
