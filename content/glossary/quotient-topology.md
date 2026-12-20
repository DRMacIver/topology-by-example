---
name: Quotient topology
aliases: [quotient space, quotient map, identification topology, identification map]
topics: [basics]
summary: The finest topology on a quotient set or codomain making a surjection continuous.
---
## Definition

Let $X$ be a topological space, $Y$ a set, and $q : X \to Y$ a surjection. The **quotient topology** (or *identification topology*) on $Y$ induced by $q$ is the [final topology](initial-and-final-topologies.md) for the single map $q$: a subset $U \subseteq Y$ is open if and only if $q^{-1}(U)$ is open in $X$. Equivalently, $F \subseteq Y$ is closed if and only if $q^{-1}(F)$ is closed in $X$.

When $Y$ already carries a topology, a surjective map $q : X \to Y$ is a **quotient map** (or *identification map*) if $Y$'s topology equals the quotient topology induced by $q$. Given an equivalence relation $\sim$ on $X$, the **quotient space** $X / {\sim}$ is the set of equivalence classes equipped with the quotient topology of the canonical projection $X \to X / {\sim}$.

## Universal property

A map $f : Y \to Z$ from a quotient space $Y$ (via $q : X \to Y$) into any topological space $Z$ is continuous if and only if the composite $f \circ q : X \to Z$ is continuous. Every continuous surjection that is an [open map or closed map](perfect-and-proper-maps.md) is automatically a quotient map, though a quotient map need be neither open nor closed. Common quotient constructions include the [wedge sum](../operators/wedge.md) and collapsing a subspace to a point.
