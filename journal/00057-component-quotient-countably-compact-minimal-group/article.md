A Hausdorff topological group is *minimal* if it admits no strictly coarser Hausdorff group topology. Minimality is a strong compactness-like rigidity property introduced by Stephenson (1971) and Doïtchinov (1972), yet unlike compactness it is notoriously fragile under standard group operations: products of minimal groups need not be minimal, and Hausdorff quotients of minimal groups need not remain minimal (the groups whose Hausdorff quotients are all minimal are the *totally minimal* groups).

One canonical quotient, however, is especially well behaved in the commutative setting. For any topological group $G$, the connected component of the identity $c(G)$ is a closed normal subgroup, and the quotient $G / c(G)$ is totally disconnected. In the structure theory of countably compact minimal abelian groups developed by Dikranjan and collaborators—recalled as Theorem 5.9(a) in the 2024 survey *Open questions on products of minimal groups* by D. Dikranjan, W. He, and D. Peng—if $G$ is a countably compact minimal abelian group, then $G / c(G)$ is always minimal. This reduces many structural questions about countably compact minimal abelian groups to the totally disconnected case.

In the same survey (*Questions and Answers in General Topology* 42(2), 2024, Question 5.10, p. 98), Dikranjan, He, and Peng asked whether commutativity is actually needed (TBE-OP-0681):

- **Question 5.10 (TBE-OP-0681):** If $G$ is a (not necessarily abelian) countably compact minimal Hausdorff topological group, must the quotient $G / c(G)$ by the connected component of the identity be minimal?

### The counterexample

In this paper we answer Question 5.10 in the negative in $\mathsf{ZFC}$ via an explicit semidirect product $W = A \rtimes B$:

- Let $F = \{1, -1\}$ be the discrete two-element group, and let $B$ be the $\Sigma$-product of $F$ indexed by $\mathbb{R}$, namely the subgroup of all functions $b \in F^{\mathbb{R}}$ with countable support, equipped with the subspace topology from the compact Boolean cube $F^{\mathbb{R}}$.
- Let $A = (\mathbb{T}^F)^{\mathbb{R}}$ be the compact connected torus assigning a pair of circles to each real coordinate $i \in \mathbb{R}$.
- Let $B$ act on $A$ by automorphisms that swap the two circle coordinates at every index $i$ in the support of $b$ and fix the remaining pairs, and form the topological semidirect product $W = A \rtimes B$ with the product topology on $A \times B$.

This single construction exhibits all four required features cleanly and without extra set-theoretic assumptions:

1. **Countable compactness.** Given any sequence $(f_n, b_n)$ in $W$, the union $S = \bigcup_{n} \operatorname{supp}(b_n)$ is countable. Truncating elements of $F^{\mathbb{R}}$ to $S$ maps the compact product $A \times F^{\mathbb{R}}$ continuously into $W$, so the entire sequence lies inside a compact subspace of $W$ and therefore has a cluster point.
2. **Minimality of $W$.** Let $\tau'$ be any coarser Hausdorff group topology on $W$. Because $A$ is compact, its inclusion into $(W, \tau')$ remains a topological embedding. Consider the fixed marker element $m \in A$ placing $(-1, 1)$ in every circle pair. Conjugating $(m, 1)$ by an arbitrary element $w = (f, b) \in W$ annihilates $f$ (since $A$ is abelian) and swaps the pair at index $i$ precisely when $b(i) = -1$. Continuity of conjugation in $(W, \tau')$, combined with the fact that $A$ keeps its topology, recovers the second coordinate $w \mapsto b$ continuously from $(W, \tau')$ to $B$. Multiplying $w$ by $(1, b)^{-1}$ then recovers the first coordinate $w \mapsto f$ continuously into $A$. Thus $\tau'$ must coincide with the product topology on $W$.
3. **Identity component.** Since $A$ is connected and $B$ is totally disconnected, the connected component of the identity in $W$ is precisely the compact normal subgroup $A$, so the quotient $W / c(W)$ is topologically isomorphic to $B$.
4. **Non-minimality of the quotient $B$.** The $\Sigma$-product $B$ is dense in $F^{\mathbb{R}}$, yet it intersects the nontrivial two-element closed diagonal subgroup $\Delta$ of constant functions in $F^{\mathbb{R}}$ trivially because $\mathbb{R}$ is uncountable. Pulling back the Hausdorff quotient topology of $F^{\mathbb{R}} / \Delta$ along the inclusion $B \hookrightarrow F^{\mathbb{R}}$ therefore produces a strictly coarser Hausdorff group topology on $B$.

The mechanism behind the failure is transparent: in a non-abelian semidirect product $A \rtimes B$, the compact connected normal subgroup $A$ can act as a rigid detector that locks down the topology of a non-minimal quotient $B$ via conjugation—an avenue that is completely unavailable when the group is abelian.
