---
name: Compact subsets of inverse limits are determined by projections
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.mem_compact_iff_projections
references:
- source: nadler-continuum-theory
  locator: 2.6, pp. 20–21
---
## Statement

Let $L$ be the inverse limit of a sequence $(X_n)_{n \in \mathbb{N}}$ of Hausdorff spaces with continuous bonding maps $f_n : X_{n+1} \to X_n$, and let $\pi_n : L \to X_n$ be its coordinate projections. For every compact subset $A \subseteq L$ and every $x \in L$,
$$x \in A \quad \Longleftrightarrow \quad \pi_n(x) \in \pi_n(A) \text{ for every } n \in \mathbb{N}.$$

## Proof

*If $x \in A$.* Then $\pi_n(x) \in \pi_n(A)$ for every $n \in \mathbb{N}$ by definition of the image.

*If $\pi_n(x) \in \pi_n(A)$ for every $n \in \mathbb{N}$.* For each $n \in \mathbb{N}$, set
$$F_n = \{y \in A : \pi_n(y) = \pi_n(x)\}.$$
Each $F_n$ is nonempty by assumption. Because $X_n$ is Hausdorff, the singleton $\{\pi_n(x)\}$ is closed in $X_n$; by continuity of $\pi_n$, $F_n$ is closed in the compact set $A$ and hence compact. If $y \in F_{n+1}$, then $\pi_n(y) = f_n(\pi_{n+1}(y)) = f_n(\pi_{n+1}(x)) = \pi_n(x)$, so $F_{n+1} \subseteq F_n$. Since $(F_n)_{n \in \mathbb{N}}$ is a decreasing sequence of nonempty closed subsets of the compact space $A$, there exists $y \in \bigcap_{n \in \mathbb{N}} F_n$. Then $\pi_n(y) = \pi_n(x)$ for all $n \in \mathbb{N}$, so $y = x$, and therefore $x \in A$. $\blacksquare$

Consequently, two compact subsets of $L$ with the same coordinate images under every $\pi_n$ are equal.
