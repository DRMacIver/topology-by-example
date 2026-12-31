---
name: Zero-dimensional spaces with finitely generated homology have finitely many open sets
kind: implication
hypotheses: [zero-dimensional, finitely-generated-homology]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.finite_opens_of_zeroDimensional_of_finitelyGeneratedHomology
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space with [finitely generated total homology](../properties/finitely-generated-homology.md) has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Because $H_0(X; \mathbb{Z}) \cong \mathbb{Z}^{(\pi_0(X))}$ is finitely generated as an abelian group, the set of path components $\pi_0(X)$ is finite.

Any two points joined by a path have the exact same open neighbourhoods. Indeed, let $\gamma : [0, 1] \to X$ be a continuous path and let $U$ be an open set containing $\gamma(0)$. Since $X$ is zero-dimensional, there is a clopen set $C$ with $\gamma(0) \in C \subseteq U$. The preimage $\gamma^{-1}(C)$ is a clopen subset of the connected space $[0, 1]$ containing $0$, so $\gamma^{-1}(C) = [0, 1]$ and hence $\gamma(1) \in C \subseteq U$. By symmetry (reversing $\gamma$), $\gamma(0)$ and $\gamma(1)$ belong to the same open sets.

Thus the family of open neighbourhoods of a point depends only on its path component, giving a map from $\pi_0(X)$ to families of open sets whose image has size at most $|\pi_0(X)|$. Each open set $U$ is uniquely determined by the subset of those image families to which it belongs, so $X$ has at most $2^{|\pi_0(X)|}$ open sets, which is finite. $\blacksquare$
