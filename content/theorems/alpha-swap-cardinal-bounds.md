---
name: 'The least numbers of swaps destroying $\alpha_2$ and $\alpha_4$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, compact, metrizable]
status: lean
lean: TopologyByExample.Alpha.Swaps.four_threshold
---
## Statement

Take the [common refinement of two convergent sequences by swaps](alpha-swapped-sequences.md).
Among almost disjoint families $\mathcal A$ of infinite subsets
of $\mathbb N$ whose swaps destroy
[$\alpha_4$](../properties/alpha-4.md), the minimum size is
the [almost disjointness number](alpha-4-psi-mad-number.md)
$\mathfrak a$.

## Proof

The [swap computation](alpha-swapped-sequences.md) and the
[compactified Ψ-space correspondence](compact-psi-alpha-correspondence.md)
identify the five properties with those of the compactified
Ψ-space of $\mathcal A$. Fewer than $\mathfrak a$ tips
[ensure strong Fréchet selection](alpha-4-psi-mad-number.md),
hence $\alpha_4$. The [deletion example](alpha-4-psi-mad-deletion.md)
has exactly $\mathfrak a$ remaining tips and fails $\alpha_4$.
$\blacksquare$

## Related thresholds

Here $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

| Restriction on $\mathcal A$ | Property to destroy | Minimum size |
| --- | --- | --- |
| None | Any one of the five | $\mathfrak b$ |
| Almost disjoint, all members infinite | $\alpha_1$, $\alpha_{1.5}$ or $\alpha_2$ | $\mathfrak b$ |
| Almost disjoint, all members infinite | $\alpha_4$ | $\mathfrak a$ |

*Lower bound.* Each $a\in\mathcal A$ tests convergence of a set
of levels by requiring finite intersection with $a$. Suppose
$|\mathcal A|<\mathfrak b$. Given convergent rows $S_n$,
simultaneously bound the functions
$n\mapsto\max(\{0\}\cup(S_n\cap a))$ in eventual domination.
Deleting from each row all levels up to that bound gives a union
which passes all tests and almost contains every row.

*Unrestricted swaps.* Identify the levels with $\mathbb N^2$.
For $f$ in an unbounded family of size $\mathfrak b$ take the test
$$
 a_f=\{(n,k): k\le \max_{i\le n} f(i)\}.
$$
Each vertical row $\{n\}\times\mathbb N$ passes every test.
An $\alpha_4$ selection would give pairs $(n_j,k_j)$ in it with
strictly increasing $n_j$. For each $f$ we eventually have
$k_j>f(j)$ since $n_j\ge j$, contrary to unboundedness. The lower
bound forces $\mathfrak b$ distinct tests even if some running
maxima coincide.

*Almost disjoint swaps.* There is a
[third-gap branch compactum](alpha-branch-normal-size.md)
on $\mathfrak b$ labels. Its branches give an almost disjoint
family of that size retaining $\alpha_3$ while destroying
$\alpha_2$, hence also $\alpha_1$ and $\alpha_{1.5}$.
$\blacksquare$

The first row also gives the exact threshold for a common
refinement of arbitrary $\alpha_1$ topologies to fail any of the
five properties. Every topology used by the swaps, including
the original one, is metrizable and
[has $\alpha_1$](first-countable-implies-alpha-1.md).
The lower bound follows from
[preservation under common refinements](alpha-common-refinements.md).
