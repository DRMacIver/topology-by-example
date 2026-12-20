---
name: Order complex and beat points
aliases: [order complex, McCord equivalence, beat point, up-beat point, down-beat point, Stong's theorem]
topics: [algebraic-and-finite, order-and-domain]
summary: The simplicial complex of chains of a finite poset (modelling the weak homotopy type of a finite $T_0$ space) and beat points whose removal gives strong deformation retracts.
---
## Order complex and McCord's theorem

Every finite [T₀](../properties/t0.md) space $X$ corresponds bijectively to a finite partially ordered set $(X, \le)$ via its [specialisation order](specialisation-preorder.md) and [Alexandrov topology](alexandrov-topology.md). The **order complex** $\mathcal{K}(X)$ of $(X, \le)$ is the abstract simplicial complex whose simplices are the nonempty finite strictly increasing chains $x_0 < x_1 < \dots < x_n$ in $X$.

McCord's theorem constructs a continuous [weak homotopy equivalence](homotopy-and-retract.md) $|\mathcal{K}(X)| \to X$ from the geometric realisation of the order complex onto the finite T₀ space $X$. Consequently, $X$ and $|\mathcal{K}(X)|$ have isomorphic [fundamental groups](fundamental-group.md), higher homotopy groups, and [singular homology](singular-homology.md); in particular, the [pseudocircle](../spaces/pseudocircle/index.md) (a four-point T₀ space) is weakly homotopy equivalent to the [circle](../spaces/circle/index.md).

## Beat points and Stong's theorem

In a finite poset $(X, \le)$, a point $x \in X$ is:

- an **up-beat point** if the set $\{y \in X : y > x\}$ of elements strictly above $x$ has a unique minimum;
- a **down-beat point** if the set $\{y \in X : y < x\}$ of elements strictly below $x$ has a unique maximum.

A **beat point** is either an up-beat point or a down-beat point. Removing any beat point $x$ leaves $X \setminus \{x\}$ as a strong [deformation retract](homotopy-and-retract.md) of $X$. Stong's theorem states that repeatedly deleting beat points until none remain reaches a *minimal finite space* (a *core*) that is unique up to homeomorphism, and two finite T₀ spaces are homotopy equivalent if and only if their cores are homeomorphic.
