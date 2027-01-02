---
name: 'Exactly which triples of row ideals can occur'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Triple.realize
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $B\subseteq H\subseteq T$ be ideals on $\mathbb N$ containing
the finite sets. Full ideals are allowed. There is a
[countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space.
Its unique nonisolated point is an *optimal realisation* of
$(B,H,T)$. This means it [displays](alpha-triple-tests.md) the
triple on a disjoint array. Each of the five $\alpha$-properties and
each [rule on tails or infinite intersections](alpha-triple-timing.md)
holds there exactly when the prescribed triple passes its test.

## Proof

*Sufficiency for tall $T$.* For proper $B$ take the
[matrix with the three bounds](alpha-triple-construction.md).
It satisfies $\alpha_4$ and all the
[compatible timing rules](alpha-triple-timing.md).
For all rows or infinitely many rows the tail rule gives
$\alpha_1$ or $\alpha_{1.5}$ respectively. Infinite intersections
on all rows give $\alpha_2$, and on infinitely many give $\alpha_3$.
For $\alpha_2$, fullness of $H$ makes $T$ full, so the mixed test
allows $M=L=\mathbb N$. These are exactly the tests in the table.

If $B$ is full, all three ideals are full. On $\mathbb N^2$ make
all points isolated except the corner, where the neighbourhoods
are the cofinite sets containing it. This is a metrizable
converging sequence. Every set converges to the corner, so each
nonempty timing family works. The standard fibres are a disjoint
array, ruling out the empty family. The countable power is metrizable.

*Sufficiency for non-tall $T$.* Work on $D=\mathbb N^2$ with the
same standard fibres $R_i$. Write $\pi(i,j)=i$. Let
$$
 T^\perp=\{Z:|Z\cap L|<\infty\text{ for every }L\in T\},
 \qquad
 T'=\{S:S\subseteq L\cup Z\text{ for some }L\in T,\ Z\in T^\perp\}.
$$
Then $T'$ is a tall ideal. An infinite set either contains an infinite
member of $T$ or belongs to $T^\perp$. Since $T$ is proper, so is
$B$. Use the matrix for $(B,H,T')$.

Refine its topology by adding as tests all sets $C$ meeting every
$R_i$ finitely and satisfying $\pi[C]\in T^\perp$. As in the
[matrix topology](../families/power-alpha-matrices/index.md), call
a set admissible if it meets every test finitely. A neighbourhood
of the corner contains it and almost contains each admissible set.
All other points remain isolated. Admissibility is precisely
convergence to the corner $o=(0,0)$, since
$D\setminus(C\setminus\{o\})$ is a neighbourhood for every test $C$.
The standard fibres stay admissible. They make the corner nonisolated,
and the complement of every other singleton is a neighbourhood of $o$.
The resulting space is Hausdorff. If the corner
is in the closure of a set omitting it, that set must meet some
admissible set infinitely, or its complement would be a neighbourhood.
Enumerating the intersection proves the Fréchet–Urysohn property.

A set $A$ now converges exactly when it converged before and
$\pi[A]\in T$. Indeed if $\pi[A]\in T$, any additional test shares
only finitely many labels with $A$ and meets each fibre finitely.
Conversely old convergence gives $\pi[A]\subseteq L\cup Z$ with
$L\in T$ and $Z\in T^\perp$. If $\pi[A]\setminus L$ were infinite,
one point of $A$ over each such label would give a new test meeting
$A$ infinitely. Thus $\pi[A]\in T$.

On the standard array each ideal is therefore intersected with $T$.
Every successful set of indices lies in the projection of its witness.
Conversely, for a set of indices in $T$, restrict an old witness to
the union of the indicated fibres. This preserves the requirement on
each requested row and yields a witness in the refined topology.
The three ideals are now $B,H,T$.

Finally, non-tallness of $T$ excludes $\alpha_4$ and every stronger
property. A timing family containing a finite set always works.
For any other family the tail test fails because $H$ is proper.
The mixed test fails by taking all $b_n$ empty and letting $g$
enumerate without repetitions an infinite set having no infinite
subset in $T$.
This gives the asserted optimality in the last case. $\blacksquare$

## Necessity and the countable power

The nesting and ideal conditions are necessary even without a
cardinal assumption. The requirements weaken in the indicated order.
Finite unions of converging sets converge, giving the ideal laws
including membership of finite sets of indices.

Under $\mathfrak p=\mathfrak c$, if $T$ is tall the realisation can
also have [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md). For proper $B$
the matrix construction in the first case gives this directly.
For full $B$ it follows from metrizability of the power. $\blacksquare$

## Related criteria

[Universal display](alpha-triple-universal.md) reduces to a question about
the cofinite ideal alone. The requirement that a display achieve all
the compatible selections is discussed in the
[necessary conditions for optimal realisation](alpha-triple-obstruction.md).

For optimality at the given point alone,
[another construction](alpha-scheduled-realization.md) works with
$\mathfrak p<\mathfrak c$.
