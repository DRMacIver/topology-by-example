---
name: Dyadic spaces of weight at most $\mathfrak{c}$ are separable
kind: implication
hypotheses:
- dyadic
- weight-at-most-c
conclusion: separable
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable
---
## Statement

Every [dyadic](../properties/dyadic.md) space of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) is [separable](../properties/separable.md).

## Proof

Let $f : \{0,1\}^\kappa \to X$ be a continuous surjection and let $\mathcal{B}$ be a basis for $X$ of size at most $\mathfrak{c}$. For every pair $(U, V) \in \mathcal{B}^2$ with $\overline{U} \subseteq V$, compactness separates $f^{-1}(\overline{U})$ from $f^{-1}(X \setminus V)$ by a clopen union of cylinders depending on a finite set of coordinates $F(U, V)$. Collecting all $F(U, V)$ produces a subset $J \subseteq \kappa$ of cardinality at most $\mathfrak{c}$ through which $f$ factors continuously. Embedding $J$ into $[0,1]$ realizes $\{0,1\}^J$ as a continuous image of $\{0,1\}^{[0,1]}$, which is separable (finite unions of rational open intervals give a countable dense family of indicator functions). Hence $X$ is separable. $\blacksquare$
