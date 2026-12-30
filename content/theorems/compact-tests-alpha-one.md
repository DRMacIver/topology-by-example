---
name: The $\alpha_1$ property passes along bijections continuous on compact sets in both directions
kind: general
concerns: {properties: [alpha-1, compact]}
status: lean
lean: TopologyByExample.Alpha.one_of_compact_tests
---
## Statement

Let $e:X\to Y$ be a bijection such that $e$ and $e^{-1}$ are continuous on every [compact](../properties/compact.md) subset of their respective domains. If $Y$ has the [$\alpha_1$ property](../properties/alpha-1.md), so does $X$.

## Proof

If $A$ converges to $x$ in the sense that every neighbourhood of $x$ contains all but finitely many points of $A$, then $A\cup\{x\}$ is compact. Indeed one member of any open cover contains $x$ and only finitely many points still need covering. Thus $e[A]$ converges to $e(x)$. The same argument applies to $e^{-1}$.

Apply $e$ to a countable family of infinite countable sets converging to $x$. Use $\alpha_1$ in $Y$ to find a convergent set in the union of their images that contains all but finitely many points of each image. Its inverse image is the required set in $X$. $\blacksquare$
