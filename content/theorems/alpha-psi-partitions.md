---
name: 'Partitioners split all five $\alpha$-properties of a compactified Ψ-space'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, pseudonormal, normal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.PsiPartitions.Data.alpha_partition_iff
---
## Statement

Write $K(\mathcal A)$ for the one-point compactification of the
[Ψ-space](../families/psi-spaces/index.md) of an almost disjoint
family of infinite subsets of $\mathbb N$. Partition $\mathcal A$
into $\mathcal B$ and $\mathcal D$. Suppose there is a partitioner
$Z\subseteq\mathbb N$ with
$$
 d\subseteq^* Z\quad(d\in\mathcal D),\qquad
 |b\cap Z|<\infty\quad(b\in\mathcal B).
$$

For each of the five $\alpha$-properties, $K(\mathcal A)$ has the
property exactly when both $K(\mathcal B)$ and $K(\mathcal D)$ do.

## Proof

Use the [integer test](compact-psi-alpha-correspondence.md),
with zero as the selected limit. For the two pieces
$Z\cup\{0\}$ and $(\mathbb N\setminus Z)\cup\{0\}$,
[local finite covers](alpha-finite-local-cover.md) reduce each
selection problem to the conjunction of its restrictions. On
the first piece the convergent sets are determined entirely by
$\mathcal D$, since every subset already meets every $b\in\mathcal B$
finitely. Adding zero makes no difference to this argument.
On the second piece it is $\mathcal B$ that determines convergence.

For the integer test of $\mathcal D$ alone, the first piece is
unchanged and on the other every set converges. The latter piece
satisfies all five conditions by taking the whole union of the rows.
Thus the first piece gives exactly the profile of $K(\mathcal D)$.
Likewise the second gives the profile of $K(\mathcal B)$.
$\blacksquare$

If the Ψ-space is
[normal](../families/psi-spaces/results/normality.md), then a
partitioner exists for every split, so every $\alpha$-property
of its compactification persists on the compactification of
every subfamily.

For a [pseudonormal puncture](alpha-1-psi-deletion.md) the same
argument applies to every countable deletion.
