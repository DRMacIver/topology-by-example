---
name: 'The full transversal dichotomy with $\alpha_4$ and failure of $\alpha_3$'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, countable-strong-fan-tightness, strictly-frechet-urysohn, alpha-4, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sparse.ThinFamily.fourth_model
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Suppose a family $\mathcal F$ of subsets of $\mathbb N\times\mathbb N$
satisfies the [four conditions on generators](transversal-sparse-cofinite.md).
Thus it contains all the fibres $\{i\}\times\mathbb N$, its distinct
members intersect finitely and every infinite set meets some member
infinitely. In addition, given infinite subsets of distinct members,
one for each $n\in\mathbb N$, we can thin each to an infinite set
so that every finite union of members misses some thinned set entirely.

There is a countably infinite Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$
with unique nonisolated point $x$ such that all the following hold.

* Both $X$ and its [countable power](../operators/countable-power.md)
  are [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
  The space $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  and is [not strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).
* The space satisfies [$\alpha_4$](../properties/alpha-4.md) and
  the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
  It [fails $\alpha_3$](../properties/alpha-3.md) and
  [fails the partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

A *row* is a countably infinite set converging to $x$ in the sense
that each neighbourhood of $x$ misses only finitely many of its points.
The space also has the following two properties at $x$.

* For each sequence of rows $S_n$, possibly overlapping, some
  converging set contains all but finitely many points of every
  $S_n$ if and only if every thinning to infinite $T_n\subseteq S_n$
  admits a converging set meeting all the $T_n$.
* There is a sequence of disjoint rows on which both the
  [cofinite ideal](alpha-triple-tails.md) and the
  [infinite-intersection ideal](alpha-triple-infinite.md)
  consist exactly of the finite sets of indices. Thus a set
  converging to $x$ can meet only finitely many of these rows
  in infinite sets, while any finite union of the rows converges
  to $x$.

## Proof

*Choosing the ideal.* Write $D=\mathbb N\times\mathbb N$ and
$R_i=\{i\}\times\mathbb N$. Let $\mathcal I$ consist of all subsets
of finite unions of members of $\mathcal F$. This ideal contains
each $R_i$. We verify the [matrix requirements](../families/alpha-matrices/index.md)
for positive property $\alpha_4$ and negative property $\alpha_3$.

Given any sequence of infinite subsets of $D$, select one fresh
point from each in order. By condition 3 some generator contains
infinitely many of the chosen points. Those points form a member
of $\mathcal I$ meeting infinitely many input sets. On the other
hand, every generator meets each standard fibre in a finite set
unless it equals that fibre, by conditions 1 and 2. Thus every
member of $\mathcal I$ meets only finitely many standard fibres
in infinite sets. This rules out an $\alpha_3$ selection for
$(R_i)$ in the ideal.

*Realising the space.* Apply the [matrix construction with extra
selections](alpha-timing-matrix.md), using $\mathfrak p=\mathfrak c$.
Take the extra condition to hold for every set. To verify its
hypothesis, let $U$ contain almost all of each input set. Intersect
the inputs with $U$ before choosing the fresh points above. They
remain infinite, so the same argument gives the required selection
inside $U$.

The construction gives $X$ on $D$ with corner $x=(0,0)$ and the
additional cofinite amalgamation required in the
[criterion for this ideal](transversal-sparse-cofinite.md).
It gives Hausdorffness, the Fréchet–Urysohn property, isolation
of every point other than $x$ and strong Fréchet–Urysohn selection
in the countable power. The standard fibres converge to $x$, so
$x$ is nonisolated. The positive requirement gives $\alpha_4$.

*The two dichotomies.* The [criterion for full selection](transversal-sparse-full.md)
gives the asserted equivalence on arbitrary rows. For disjoint
rows, choosing one point of each intersection with a converging
set gives a convergent full transversal. The equivalence therefore
gives the full dichotomy at $x$. It holds vacuously at isolated
points.

The standard fibres are pairwise disjoint. The only generator
meeting $R_i$ infinitely is $R_i$ itself. By the
[infinite intersection criterion](transversal-sparse-infinite.md),
a converging set can meet only finitely many standard fibres in
infinite sets. Conversely the union of finitely many fibres converges
to $x$. Hence both ideals on the standard fibres consist of the
finite sets of indices. In particular $\alpha_3$ fails. The partial
dichotomy would
[upgrade $\alpha_4$ to $\alpha_3$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).

*Further selection properties.* In a Fréchet–Urysohn space,
$\alpha_4$ gives both [strong Fréchet–Urysohn selection](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
and [countable strong fan tightness](frechet-urysohn-alpha-4-implies-countable-strong-fan-tightness.md).
Strict Fréchet–Urysohn selection would give
[$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md) and hence
[$\alpha_3$](alpha-2-implies-alpha-3.md), which is impossible.
$\blacksquare$
