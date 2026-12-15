---
name: σ-compact weakly locally compact topological groups satisfy the countable chain condition
kind: implication
hypotheses: [admits-topological-group-structure, sigma-compact, weakly-locally-compact]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group
lean_proof: "by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact fun S hSo hSdisj => TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj"
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [weakly locally compact](../properties/weakly-locally-compact.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $G$ be the space with a compatible group structure, and let $N$ be the closure of the identity. It is a closed normal subgroup, and every open set is a union of cosets of $N$, since $xN = \overline{\{x\}}$, and $y \in \overline{\{x\}}$ holds exactly when $x^{-1}y \in N$, which as $N$ is a subgroup is equivalent to $x \in \overline{\{y\}}$; so an open set containing $x$ contains every $y \in xN$. The quotient $Q = G/N$ is a $T_0$ topological group, hence Hausdorff, and the quotient map is continuous, open and surjective, so $Q$ is locally compact and $\sigma$-compact.

Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of $G$. Each member is a union of cosets of $N$, so the images of distinct members are disjoint, and they are nonempty and open. Thus $\mathcal{S}$ corresponds one-to-one to a family of pairwise disjoint nonempty open subsets of $Q$. A left Haar measure $\mu$ on $Q$ gives every nonempty open set positive measure and every compact set finite measure. Write $Q = \bigcup_n K_n$ with each $K_n$ compact. For each $n$ and $k$, at most $k \mu(K_n)$ members $V$ of the image family have $\mu(V \cap K_n) \ge 1/k$. Every member $V$ has $\mu(V \cap K_n) > 0$ for some $n$, since $\mu(V) > 0$. So the family is a countable union of finite families, and $\mathcal{S}$ is countable. $\blacksquare$
