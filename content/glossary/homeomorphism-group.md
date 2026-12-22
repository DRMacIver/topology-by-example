---
name: Homeomorphism group
aliases: [autohomeomorphism group, orbit, stabiliser, stabilizer]
topics: [symmetry-and-groups]
summary: The group $\operatorname{Homeo}(X)$ of self-homeomorphisms of a space $X$ under composition, together with its orbits and point stabilisers.
---
## Definition

For a topological space $X$, the **homeomorphism group** (or *autohomeomorphism group*) $\operatorname{Homeo}(X)$ is the group of all homeomorphisms $h : X \to X$ under composition.

The group $\operatorname{Homeo}(X)$ acts naturally on $X$ by evaluation:

- The **orbit** of a point $x \in X$ is $\{h(x) : h \in \operatorname{Homeo}(X)\}$. The orbits partition $X$ into equivalence classes of topologically indistinguishable roles.
- The **stabiliser** of a point $x \in X$ (or a subset $A \subseteq X$) is $\{h \in \operatorname{Homeo}(X) : h(x) = x\}$ (respectively $\{h \in \operatorname{Homeo}(X) : h(A) = A\}$).

## Symmetry and topological group structure

The algebraic and dynamical structure of $\operatorname{Homeo}(X)$ captures the symmetry of $X$:

- $X$ is [homogeneous](../properties/homogeneous.md) if $\operatorname{Homeo}(X)$ acts transitively (a single orbit), and [rigid](../properties/rigid.md) if $\operatorname{Homeo}(X)$ is trivial (every orbit is a singleton).
- Stronger transitivity conditions define [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), [bihomogeneous](../properties/bihomogeneous.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), and [countable dense homogeneous](../properties/countable-dense-homogeneous.md) spaces.
- Algebraic properties of $\operatorname{Homeo}(X)$ define [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), [finite homeomorphism group](../properties/finite-homeomorphism-group.md), [countable homeomorphism group](../properties/countable-homeomorphism-group.md), and [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
- Whether the [compact-open topology](compact-open-topology.md) turns $\operatorname{Homeo}(X)$ into a [topological group](topological-group.md) is recorded by the property [compact-open homeomorphism group](../properties/compact-open-homeo-group.md) (which can fail even for compact $T_1$ spaces, such as the [compact $T_1$ space with non-topological compact-open homeomorphism group](../spaces/compact-t1-non-compact-open-homeo-space/index.md)).
