---
name: Menger, Rothberger and Lindelöf Bernstein extensions
kind: transfer
operator: bernstein-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.menger, arg1.menger]
  - [~result.menger, arg2.menger]
  - [~arg1.menger, ~arg2.menger, result.menger]
  - [~result.rothberger, arg1.rothberger]
  - [~result.rothberger, arg2.rothberger]
  - [~arg1.rothberger, ~arg2.rothberger, result.rothberger]
  - [~result.lindelof, arg1.lindelof]
  - [~result.lindelof, arg2.lindelof]
  - [~arg1.lindelof, ~arg2.lindelof, result.lindelof]
status: lean
lean: TopologyByExample.BernsteinExtension.wins_point_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.BernsteinExtension.wins_point_iff.mp h).1, fun h ↦ (TopologyByExample.BernsteinExtension.wins_point_iff.mp h).2,
  fun h k ↦ TopologyByExample.BernsteinExtension.wins_point_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.BernsteinExtension.wins_point_iff.mp h).1, fun h ↦ (TopologyByExample.BernsteinExtension.wins_point_iff.mp h).2,
  fun h k ↦ TopologyByExample.BernsteinExtension.wins_point_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.BernsteinExtension.lindelofSpace_iff.mp h).1, fun h ↦ (TopologyByExample.BernsteinExtension.lindelofSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.BernsteinExtension.lindelofSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ and $N$ be nonempty. The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [Menger](../properties/menger.md) if and only if $X$ and $N$ are. The same holds for the [Rothberger](../properties/rothberger.md) property and for the [Lindelöf](../properties/lindelof.md) property.

## Proof

The space $X$ and the copies of $N$ are closed subspaces of the extension, and all three properties pass to closed subspaces, by
adding the complement of the subspace to the open sets.

Conversely, let $X$ and $N$ be Menger, and let an open cover $\mathcal U_{i,n}$ of the extension be given for all
$i,n\in\mathbb N$. Let $\mathcal V_n$ be the family of all open sets $W\subseteq X$ for which some $u_n(W)\in\mathcal U_{0,n}$
contains $W$ and misses only countably many shared copies and only countably many private copies of points of $W$. By the definition
of open sets, $\mathcal V_n$ covers $X$. Choose finite sets $\mathcal F_n\subseteq\mathcal V_n$ such that $\bigcup_n\mathcal F_n$
covers $X$. Select the sets $u_n(W)$ with $W\in\mathcal F_n$ from $\mathcal U_{0,n}$. They cover $X$.

Let $\mathcal J$ be the set of copies that are missed by all these sets $u_n(W)$. A private copy of a point $x$ in $\mathcal J$ is one
of the countably many private copies of points of $W$ missed by $u_n(W)$, where $n$ and $W\in\mathcal F_n$ are such that $x\in W$. Every shared copy in
$\mathcal J$ is missed by one fixed set $u_n(W)$, which exists as $X$ is nonempty. There are countably many pairs $(n,W)$, so
$\mathcal J$ is countable. List the members of $\mathcal J$ as $N_{j_1},N_{j_2},\dots$, with repetitions if
necessary. As $N$ is Menger, for each $i\ge1$ finite subsets of the covers $\mathcal U_{i,n}$, $n\in\mathbb N$, can be selected
that together cover $N_{j_i}$. All selected sets together cover the extension. If $\mathcal J$ is empty, select arbitrary members
for $i\ge1$.

For the Rothberger property select a single set from each cover throughout. For the Lindelöf property all covers $\mathcal U_{i,n}$
are the same cover, and the finite sets are replaced by countable sets. $\blacksquare$
