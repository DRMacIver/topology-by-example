---
name: A delayed enumeration of countable ordinal-strip subsets
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
references:
- {source: nyikos-1999-dowker, locator: "p. 265"}
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a family $(A_\lambda)$, indexed by all nonzero countable limit ordinals $\lambda < \omega_1$, such that every countable subset of $\omega_1 \times \mathbb{N}$ occurs as $A_\lambda$ for some $\lambda$, and each $A_\lambda$ is contained in $\beta \times \mathbb{N}$ for some $\beta < \lambda$.

## Proof

Fix a bijection $\varphi : \omega_1 \times \mathbb{N} \to \omega_1$ and a $\diamondsuit$-sequence $(D_\alpha)_{\alpha < \omega_1}$. For each nonzero countable limit ordinal $\lambda < \omega_1$, let $B_\lambda = \varphi^{-1}(D_\lambda) \subseteq \omega_1 \times \mathbb{N}$. Put $A_\lambda = B_\lambda$ if there exists $\beta < \lambda$ such that $B_\lambda \subseteq \beta \times \mathbb{N}$, and put $A_\lambda = \emptyset$ otherwise (in which case $A_\lambda \subseteq 0 \times \mathbb{N}$ with $0 < \lambda$). By construction, every $A_\lambda$ lies in $\beta \times \mathbb{N}$ for some $\beta < \lambda$.

Now let $A \subseteq \omega_1 \times \mathbb{N}$ be countable. Because $\omega_1$ is regular and uncountable, the countable set of first coordinates of elements of $A$ has a strict upper bound $\beta < \omega_1$ (so $A \subseteq \beta \times \mathbb{N}$), and the countable image $\varphi(A) \subseteq \omega_1$ has a strict upper bound $\gamma < \omega_1$ (so $\varphi(A) \subseteq \gamma$). The set of nonzero countable limit ordinals $\lambda < \omega_1$ strictly greater than $\max(\beta, \gamma)$ is club in $\omega_1$. By $\diamondsuit$, the stationary set $\{\alpha < \omega_1 : D_\alpha = \varphi(A) \cap \alpha\}$ meets this club at some nonzero limit ordinal $\lambda > \max(\beta, \gamma)$. Then $D_\lambda = \varphi(A) \cap \lambda = \varphi(A)$, so $B_\lambda = \varphi^{-1}(D_\lambda) = A \subseteq \beta \times \mathbb{N}$ with $\beta < \lambda$, giving $A_\lambda = A$. $\blacksquare$
