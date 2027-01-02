---
name: 'Fréchet selection on a compactified Ψ-space is $\alpha_4$ after every countable deletion'
kind: general
concerns:
  properties: [alpha-4, frechet-urysohn, strongly-frechet-urysohn, compact, t2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Psi.frechet_iff_countable_deletion
---
## Statement

Let $K(\mathcal A)$ be the compactified
[Ψ-space](../families/psi-spaces/index.md) of an almost disjoint
family of infinite subsets of $\mathbb N$. The following are equivalent.

1. $K(\mathcal A)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).
2. $K(\mathcal A\setminus\mathcal D)$ has
   [$\alpha_4$](../properties/alpha-4.md) whenever
   $\mathcal D\subseteq\mathcal A$ is countably infinite.

In condition 2 the compactification is taken after deletion. The
result is a [quotient by a single convergent sequence](alpha-4-psi-mad-deletion.md).

## Proof

*An infinite trace criterion.* Condition 1 is equivalent to the
following requirement. For every $T\subseteq\mathbb N$ on which
infinitely many members of $\mathcal A$ have infinite intersection,
there is an infinite subset of $T$ meeting each member of
$\mathcal A$ finitely.

Indeed, a set with infinitely many infinite traces cannot be
covered modulo finite by finitely many members, by almost
disjointness. Thus the [Fréchet test](compact-psi-frechet-test.md)
implies the criterion. If there are only finitely many infinite
traces, remove the corresponding members. Whenever $T$ was
unbounded in the sense of that test, its remainder is infinite
and already meets all members finitely. This proves equivalence.

*From Fréchet selection to deletions.* The infinite trace
criterion passes to every subfamily $\mathcal B\subseteq\mathcal A$.
Since $K(\mathcal B)$ is compact Hausdorff, Fréchet selection there
[implies strong selection](regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md),
hence [$\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
This gives condition 2.

*From deletions to Fréchet selection.* Suppose condition 2 holds.
Given $T$ with infinitely many infinite traces, choose distinct
$D_n\in\mathcal A$ meeting $T$ infinitely and delete those
members. In the [extension argument](alpha-4-psi-extensions.md)
for the remaining family, take the $D_n$ as the new members and
work inside $T$. The assumed $\alpha_4$ yields an infinite subset
of $T$ meeting every member of the original family finitely,
as required. $\blacksquare$

The proof shows that both conditions are equivalent to requiring
$\alpha_4$ on every subfamily compactification, and even to
requiring strong Fréchet selection on every such compactification.
On the original compactification alone,
[$\alpha_1$ can hold without Fréchet selection](alpha-4-psi-mad-deletion.md).
