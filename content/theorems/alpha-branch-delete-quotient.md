---
name: 'Deleting countably many branches collapses a convergent sequence'
kind: general
concerns:
  properties: [compact, t2, alpha-2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.quotient_by_deletion
---
## Statement

Let $Y\subseteq T\subseteq 2^{\mathbb N}$, with $T\setminus Y$
countably infinite. Write $K(T)$ for the
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of the branches
of $T$, with tip $a_x$ for label $x$. There is a closed continuous
surjection
$$
q:K(T)\longrightarrow K(Y)
$$
fixing the ground set and all tips labelled by $Y$, and sending
$\{\infty\}\cup\{a_x:x\in T\setminus Y\}$ to $\infty$.
The exceptional fibre is homeomorphic to a convergent sequence
with its limit. All other fibres are singletons.

## Proof

The punctured space $U=K(Y)\setminus\{\infty\}$ embeds as an open
subspace of $K(T)$. In fact all nodes are isolated, and each
retained tip has exactly the same neighbourhood base consisting
of itself and a cofinite part of its own branch.

Collapse the complement of $U$ to $\infty$. An open set of $K(Y)$
missing $\infty$ has open preimage by the open embedding. An open
set containing $\infty$ has compact complement in $U$, and this
complement is still compact, hence closed, in $K(T)$. Thus $q$
is continuous. It is closed since its domain is compact and its
range Hausdorff.

The exceptional fibre is compact Hausdorff. Its tips are isolated
there, so any compact subset missing infinity is finite. Conversely
every finite set of tips is closed. Thus infinity has exactly the
cofinite neighbourhoods in this fibre. $\blacksquare$

Under $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
the [tower quotient](alpha-branch-tower.md) shows that even this
single fibre can destroy [$\alpha_2$](../properties/alpha-2.md).

For a version at the cardinality of any $\aleph_1$-generalised tower
see the [quotient for tower labels](alpha-branch-tower-quotient.md).
The [comparison at fixed cardinal values](alpha-branch-tower-comparison.md)
also tracks the two transversal dichotomies.
