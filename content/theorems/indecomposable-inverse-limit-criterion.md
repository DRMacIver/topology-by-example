---
name: An indecomposability criterion for inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.indecomposableSpace
references:
- source: nadler-continuum-theory
  locator: 2.7, p. 21
---
## Statement

Let $L$ be the inverse limit of a sequence of nonempty Hausdorff spaces
$(X_n)_{n \in \mathbb{N}}$ with continuous surjections
$f_n : X_{n+1} \to X_n$. Suppose that for every $n \in \mathbb{N}$, whenever
two compact connected subsets $A, B \subseteq X_{n+1}$ cover $X_{n+1}$, either
$f_n(A) = X_n$ or $f_n(B) = X_n$. Then $L$ cannot be covered by two proper
compact connected subsets.

## Proof

Suppose compact connected subsets $A, B \subseteq L$ satisfy $A \cup B = L$.
Because the
[coordinate projections $\pi_n : L \to X_n$ are surjective](sequential-inverse-limit-projections.md),
the compact connected images $\pi_{n+1}(A)$ and $\pi_{n+1}(B)$ cover $X_{n+1}$
for every $n$. By hypothesis and the bonding relation
$\pi_n = f_n \circ \pi_{n+1}$, either $\pi_n(A) = X_n$ or $\pi_n(B) = X_n$ for
every $n \in \mathbb{N}$.

If $\pi_m(A) = X_m$ for arbitrarily large $m$, then for every $n \in \mathbb{N}$
we can choose $m \ge n$ with $\pi_m(A) = X_m$; applying the surjective
composite bonding map $X_m \to X_n$ shows that $\pi_n(A) = X_n$ for every $n$.
By the
[compact-subset criterion](compact-subsets-inverse-limit-projections.md), it
follows that $A = L$. Otherwise $\pi_m(A) \ne X_m$ for all sufficiently large
$m$, so $\pi_m(B) = X_m$ for all sufficiently large $m$, and the same argument
gives $B = L$. $\blacksquare$
