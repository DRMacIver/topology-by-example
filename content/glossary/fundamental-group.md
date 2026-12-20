---
name: Fundamental group and covering space
aliases: [fundamental group, covering space, universal cover, loop]
topics: [algebraic-and-finite]
summary: The group $\pi_1(X, x_0)$ of homotopy classes of based loops in a space, together with covering maps and universal covers.
---
## Fundamental group

Let $X$ be a topological space and $x_0 \in X$ a basepoint. A **loop** at $x_0$ is a continuous map $\gamma : [0, 1] \to X$ with $\gamma(0) = \gamma(1) = x_0$. Two loops $\gamma_0, \gamma_1$ at $x_0$ are *path-homotopic* if there is a [homotopy](homotopy-and-retract.md) $H : [0, 1] \times [0, 1] \to X$ from $\gamma_0$ to $\gamma_1$ fixing the endpoints ($H(0, t) = H(1, t) = x_0$ for all $t \in [0, 1]$).

The **fundamental group** $\pi_1(X, x_0)$ is the group of path-homotopy classes of loops at $x_0$ under concatenation of loops, with the constant loop at $x_0$ as identity and reversal $s \mapsto \gamma(1 - s)$ as inverse. In a [path-connected](../properties/path-connected.md) space, $\pi_1(X, x_0)$ is independent of $x_0$ up to isomorphism.

A path-connected space with trivial fundamental group is [simply connected](../properties/simply-connected.md). Other fundamental-group properties on the site include [abelian fundamental group](../properties/abelian-fundamental-group.md), [finite fundamental group](../properties/finite-fundamental-group.md), [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md), [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md), and [aspherical](../properties/aspherical.md) (all higher homotopy groups $\pi_n$, $n \ge 2$, trivial).

## Covering spaces

A continuous surjection $p : \widetilde{X} \to X$ is a **covering map** (and $\widetilde{X}$ a **covering space** of $X$) if every $x \in X$ has an open neighbourhood $U$ whose preimage $p^{-1}(U)$ is a disjoint union of open subsets of $\widetilde{X}$, each mapped homeomorphically onto $U$ by $p$. A simply connected covering space $\widetilde{X} \to X$ is a **universal cover** of $X$; a path-connected and [locally path-connected](../properties/locally-path-connected.md) space admits a universal cover if and only if it is [semilocally simply connected](../properties/semilocally-simply-connected.md).
