---
name: Sequentially compact weakly infinite-dimensional spaces are collectionwise normal
kind: implication
hypotheses:
  - sequentially-compact
  - weakly-infinite-dimensional
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormalSpace_of_seqCompact_of_weaklyInfiniteDimensional
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) space is [collectionwise normal](../properties/collectionwise-normal.md).

## Proof

A [weakly infinite-dimensional space is normal](weakly-infinite-dimensional-implies-normal.md). Let $\mathcal{F}$ be a discrete family of closed sets in $X$. Because $\mathcal{F}$ is discrete, every point has an open neighbourhood meeting at most one member of $\mathcal{F}$, so the nonempty members of $\mathcal{F}$ are pairwise disjoint. We show that $\mathcal{F}$ admits a pairwise disjoint open expansion.

*Claim: only finitely many members of $\mathcal{F}$ are nonempty.* Suppose to the contrary that infinitely many members of $\mathcal{F}$ are nonempty, and pick a sequence $(F_n)_{n \in \mathbb{N}}$ of pairwise distinct nonempty members together with points $x_n \in F_n$. By sequential compactness, $(x_n)$ has a subsequence $(x_{\varphi(k)})$ (with $\varphi : \mathbb{N} \to \mathbb{N}$ strictly increasing) converging to some point $a \in X$. Because $\mathcal{F}$ is discrete, $a$ has an open neighbourhood $W$ meeting at most one member of $\mathcal{F}$. Eventually $x_{\varphi(k)} \in W$, so $F_{\varphi(N)}$ and $F_{\varphi(N+1)}$ both meet $W$ for some $N$, forcing $F_{\varphi(N)} = F_{\varphi(N+1)}$ and contradicting $\varphi(N) \neq \varphi(N+1)$.

We expand any finite pairwise disjoint family of $m$ closed sets in a normal space to pairwise disjoint open sets by induction on $m$. For $m = 0$ there is nothing to do. For the inductive step from $m$ sets to $m + 1$ sets $F_0, F_1, \dots, F_m$, separate $F_0$ from the closed union $F = \bigcup_{i=1}^m F_i$ by disjoint open sets $U_0 \supseteq F_0$ and $V \supseteq F$ using normality, and apply the induction hypothesis to $F_1, \dots, F_m$ to obtain pairwise disjoint open sets $W_i \supseteq F_i$. Replacing each $W_i$ by $W_i \cap V$ yields pairwise disjoint open sets expanding $F_0, F_1, \dots, F_m$, since $U_0$ is disjoint from $V$. Applying this to the finitely many nonempty members of $\mathcal{F}$ and assigning $\emptyset$ to every empty member completes the proof. $\blacksquare$
