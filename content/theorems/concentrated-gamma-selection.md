---
name: Gamma selections from concentration
kind: general
status: lean
lean: TopologyByExample.ScaleSets.sOne_gamma_open_of_concentrated
references:
- source: tsaban-2017-selection
  locator: Corollary 1.14
---
## Statement

Let $Q\subseteq A\subseteq2^{\mathbb N}$, where $Q$ is nonempty and countable.
If $A$ is [$\mathfrak d$-concentrated](bounding-scale-concentration.md) on $Q$, then $A$ satisfies [$S_1(\Gamma,\mathcal O)$](selection-principles.md).

## Proof

Given a sequence of open $\gamma$-covers, divide its indices into two infinite parts.
Enumerate $Q$ with repetitions.
From the successive covers in the first part, choose members containing the corresponding enumerated points.
Their union is open in $A$ and contains $Q$; write it as $A\cap W$, where $W$ is open in Cantor space and contains $Q$.
The remainder $R=A\setminus W$ has cardinality less than $\mathfrak d$.

From each cover in the second part choose an infinite sequence of distinct members $U_{n,m}$.
For each $x\in R$, let $f_x(n)$ be a threshold beyond which all $U_{n,m}$ contain $x$.
There are fewer than $\mathfrak d$ such functions, so choose $g$ not eventually below any $f_x$.
For each $x$ some $n$ has $f_x(n)\leq g(n)$, and therefore $x\in U_{n,g(n)}$.
These choices cover $R$.
Combined with the first part they give one member from each original cover, and their family is an open cover of $A$. $\blacksquare$
