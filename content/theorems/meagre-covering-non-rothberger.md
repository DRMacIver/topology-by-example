---
name: A non-Rothberger subspace of Baire space of least possible size
kind: general
status: lean
lean: TopologyByExample.exists_not_rothberger_at_meagreCoveringNumber
concerns:
  properties: [rothberger, lindelof]
---
## Statement

Baire space has a subspace of size [$\operatorname{cov}(\mathcal M)$](../axioms/meagre-covering-aleph-one.md) that fails to be [Rothberger](../properties/rothberger.md).

## Proof

By the [agreement characterization](meagre-covering-agreement.md), there is a family $A\subseteq\mathbb N^{\mathbb N}$ of size at most $\operatorname{cov}(\mathcal M)$ with no function agreeing somewhere with every member. Every smaller family admits such a function, so $|A|=\operatorname{cov}(\mathcal M)$.

For each $n$ cover $A$ by the relatively clopen sets
$$
U_{n,k}=\{f\in A:f(n)=k\},\qquad k\in\mathbb N.
$$
Choosing one set per cover gives a function $g$ with choices $U_{n,g(n)}$. Some $f\in A$ differs from $g$ everywhere, so the choices miss $f$.

To see minimality, let $X$ be any [Lindelöf](../properties/lindelof.md) space of smaller size. From each of a sequence of nonempty open covers take a countable subcover $(V_{n,k})_{k\in\mathbb N}$, repeating members as needed. For $x\in X$ choose $f_x$ with $x\in V_{n,f_x(n)}$ for every $n$. A function $g$ agreeing somewhere with each $f_x$ gives a cover by the $V_{n,g(n)}$. Every subspace of Baire space is second countable and hence Lindelöf. $\blacksquare$
