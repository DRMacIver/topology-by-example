---
name: Every space admitting a topological group structure has abelian fundamental groups
kind: implication
hypotheses: [admits-topological-group-structure]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup
---
## Statement

Every topological space that [admits a topological group structure](../properties/admits-topological-group-structure.md) has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Fix a topological group structure on $X$ and a basepoint $x \in X$. By left translation by $x^{-1}$, every loop $p$ based at $x$ shifts to a loop $\tilde{p}(t) = x^{-1} p(t)$ based at the identity $1$. For any two loops $r, s$ based at $1$, the pointwise product $(r \cdot s)(t) = r(t) s(t)$ is homotopic relative to endpoints both to $r * s$ (via the homotopy $(r * c_1) \cdot (c_1 * s) \simeq r \cdot s$) and to $s * r$ (via $(c_1 * r) \cdot (s * c_1) \simeq r \cdot s$). Translating back by $x$ shows that $p * q \simeq q * p$ relative to endpoints for all loops $p, q$ based at $x$, so $\pi_1(X, x)$ is abelian. $\blacksquare$
