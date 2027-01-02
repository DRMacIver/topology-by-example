---
name: 'Countably many deleted tips detect every failure of $\alpha_2$, $\alpha_3$ or $\alpha_4$'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4, pseudonormal]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.PsiPartitions.Data.alpha_delete_of_countable_parts
---
## Statement

Let $k=2,3$ or $4$, and let $K(\mathcal A)$ be the compactified
[Ψ-space](../families/psi-spaces/index.md) of an almost disjoint
family of infinite subsets of $\mathbb N$.

If $K(\mathcal A\setminus\mathcal D)$ fails $\alpha_k$, it already
fails after deleting some countable $\mathcal E\subseteq\mathcal D$.

## Proof

Use the [integer test](compact-psi-alpha-correspondence.md). Take
witnessing rows $S_n$ meeting each member of
$\mathcal A\setminus\mathcal D$ finitely.

For each $n$ such that some $d\in\mathcal D$ meets $S_n$ infinitely,
pick one such $d_n$ and retain the infinite row $S_n\cap d_n$.
Leave all other rows unchanged. The retained rows converge after
deleting just the family $\mathcal E$ of picked $d_n$, since
$d_n$ has finite intersection with each different member of
$\mathcal A$.

Any successful selection for this smaller deletion also converges
after the full deletion. Its required intersections with the original
rows follow by inclusion, since only infinite or nonempty
intersections are required. This contradicts failure for the full
deletion. $\blacksquare$

Thus testing all countable deletions, including the empty one,
suffices to test all subfamilies. If the puncture
$\Psi(\mathcal A)$ is [pseudonormal](../properties/pseudonormal.md)
and $K(\mathcal A)$ has $\alpha_k$, then
[invariance under countable deletions](alpha-1-psi-deletion.md)
ensures that the compactification of every subfamily has
$\alpha_k$.

For [families of branches](alpha-branch-lambda.md) the countable
deletion test for $\alpha_2$ has a further description by the
$\lambda'$ property of the labels.
