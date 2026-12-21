---
name: 'KC spaces with a σ-locally finite network are strongly KC'
kind: implication
hypotheses: [sigma-locally-finite-network, kc-space]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.StronglyKCCriteria.stronglyKC_of_sigmaLocallyFiniteNetwork_kc
---
## Statement

Every [KC](../properties/kc-space.md) space with a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md) is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $A \subseteq X$ be countably compact. Restricting a $\sigma$-locally finite network of $X$ to $A$ yields a $\sigma$-locally finite network $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ of $A$.

In each layer $\mathcal{B}_n$, only finitely many members can be nonempty: if infinitely many were nonempty, picking one point from each would give a sequence in $A$ with a cluster point $y \in A$, and any neighbourhood of $y$ meeting only finitely many members of $\mathcal{B}_n$ could contain only finitely many terms of the sequence, a contradiction. Hence the nonempty members of $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ form a countable network for $A$.

Given any open cover $\mathcal{U}$ of $A$, each point of $A$ lies in a member of this countable network contained in some element of $\mathcal{U}$; choosing one element of $\mathcal{U}$ for each such network member produces a countable subcover of $A$, and countable compactness yields a finite subcover. Thus $A$ is compact, and since $X$ is KC, $A$ is closed in $X$. $\blacksquare$
