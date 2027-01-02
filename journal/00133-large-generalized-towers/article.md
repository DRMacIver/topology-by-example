Haberl, Szewczak, and Zdomskyy ask in
[Problem 4.1](https://arxiv.org/abs/2310.03864v2) whether it is consistent
that some family of more than $\aleph_1$ strictly increasing sequences of
integers satisfies two requirements for every strictly increasing $f$. Only
countably many members are eventually bounded by $f$, and the integers can
be partitioned into consecutive finite intervals so that every other member
exceeds $f$ somewhere in every sufficiently late interval, where the
starting interval may depend on the member. We give an affirmative
consistency answer.

### From missed intervals to hits

The construction rests on the
[row bounds hypothesis](https://topologybyexample.com/journal/00132/),
which produces an $\aleph_1$-generalised tower of size $\aleph_2$: a
family of increasing sequences such that for every partition of
$\mathbb N$ into finite intervals, infinitely many intervals are
eventually missed by all but countably many members of the family.

Missing long intervals forces a strictly increasing sequence to jump.
Choosing intervals adapted to $f$ yields a single sequence acting as a
cofinite lower bound outside a countable exceptional set, which in turn
provides the uniform partition required by Problem 4.1. The same
cofinite scales also allow prescribing the three
[row ideals](https://topologybyexample.com/journal/00122/) of an array
of convergent sequences whenever the first two ideals are analytic or
coanalytic, provided they are nested and the first ideal is closed under
double orthogonals of subfamilies of size below $\mathfrak b$.

### Quotient maps and the finite sets

Viewing the ranges as binary sequences with a one at each occupied
position and adjoining the finite subsets of $\mathbb N$ gives a
labelled family in Cantor space. For each label, declaring its
successive finite prefixes to converge to a new point produces a locally
compact Hausdorff branch space whose one-point compactification retains
all control over convergence at infinity.

Collapsing the tips corresponding to finite sets onto infinity yields a
closed continuous surjection whose only nonsingleton fibre is a
convergent sequence together with its limit. The table below summarises
how this quotient changes the convergence and separation properties of
the spaces.

| | Before | After |
| --- | --- | --- |
| Strongest $\alpha$-property | $\alpha_2$ | $\alpha_3$ |
| Full transversal dichotomy | Fails | Fails |
| Partial transversal dichotomy | Holds | Holds |
| Pseudonormal after removing infinity | No | Yes |

A single disjoint array, whose $n$th row consists of all finite binary
words ending in their $(n+1)$st one, witnesses both failures of the
full dichotomy, even when only some finite labels are collapsed, while
the omitted-interval property yields a convergent transversal after any
thinning.

The [row bounds hypothesis](https://topologybyexample.com/journal/00132/) can
be forced together with
$\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$ for
the meagre ideal $\mathcal M$. A second forcible hypothesis, based on the
[countable trace condition](https://topologybyexample.com/journal/00124/),
gives the same values throughout Cichoń's diagram. Under it, every family
satisfying both interval requirements, as well as every label set giving an
$\alpha_2$ compactification or a pseudonormal branch space, has cardinality
at most $\aleph_1$.
