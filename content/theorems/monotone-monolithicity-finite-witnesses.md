---
name: 'Finite witnesses for monotone κ-monolithicity'
kind: general
concerns: {properties: [countable-network]}
status: lean
lean: TopologyByExample.WeakProduct.selector_iff
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Definitions 4.3–4.5, pp. 8–9, and Theorem 4.26, p. 15'
    note: 'The theorem gives the finite-set formulation without a cardinal restriction. The same argument works with the bound κ.'
---
## Statement

An **external network** for $B\subseteq X$ is a family of subsets
of $X$ such that whenever $x\in B$ and $x\in U$ with $U$ open in
$X$, some member $P$ satisfies $x\in P\subseteq U$.

For an infinite cardinal $\kappa$, call $X$ **monotonically
$\kappa$-monolithic** if each $A\subseteq X$ of size at most
$\kappa$ can be assigned an external network $\mathcal O(A)$
for $\overline A$ satisfying the following conditions.

- $|\mathcal O(A)|\le |A|\cdot\aleph_0$.
- The assignment is increasing under inclusion.
- For an increasing family $(A_\alpha)_{\alpha<\mu}$ indexed by
  a cardinal $\mu\le\kappa$, with union $A$ of size at most
  $\kappa$, one has
  $\mathcal O(A)=\bigcup_{\alpha<\mu}\mathcal O(A_\alpha)$.

Equivalently, one can assign to every finite $F\subseteq X$ a
countable family $\mathcal N(F)$ of subsets of $X$ such that
$\bigcup_{F\subseteq A,\ F\text{ finite}}\mathcal N(F)$ is an
external network for $\overline A$ whenever $|A|\le\kappa$.

## Proof

*Finite witnesses give the operator.* Use the indicated union as
$\mathcal O(A)$ for nonempty $A$, and put $\mathcal O(\varnothing)
=\varnothing$. The number of finite subsets of a nonempty $A$ is
at most $|A|\cdot\aleph_0$, giving the required bound. The operator
is increasing. Every finite subset of a nonempty increasing union
is contained in one nonempty stage, so the operator commutes with
the stated unions.

*The operator gives finite witnesses.* Take $\mathcal N(F)=
\mathcal O(F)$, which is countable. For any $P\in\mathcal O(A)$
we show by induction on $|A|$ that $P$ already belongs to
$\mathcal O(F)$ for some finite $F\subseteq A$. This holds
immediately for finite $A$. Otherwise enumerate $A$ in order
type $|A|$ and take the initial segments through each index.
Each has smaller cardinality. Their union is $A$, so one segment
already supplies $P$ and induction gives the finite witness. $\blacksquare$
