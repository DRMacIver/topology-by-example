---
name: 'Displaying a sequence of triples with every common $\alpha$-property'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Triple.UniversalOptimal.together
---
## Statement

Assume [universal optimal realisation](alpha-scheduled-realization.md).
For each $i\in\mathbb N$ let $B_i\subseteq H_i\subseteq T_i$
be [ideals](transversal-single-ideal.md) on $\mathbb N$ containing
all finite sets, possibly full.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
unique nonisolated point $x$ [displays](alpha-triple-tests.md)
all the triples $(B_i,H_i,T_i)$ on arrays $(s_{i,n})_{n\in\mathbb N}$.
Rows $s_{i,n}$ and $s_{j,m}$ are disjoint whenever $(i,n)\ne(j,m)$.
At $x$, each of the five $\alpha$-properties holds if and only if
every prescribed triple passes its test.

## Proof

*Obtaining the arrays.* Identify $\mathbb N^2$ with $\mathbb N$
by a fixed bijection. For a sequence of ideals $I_i$ let
$$
 \prod_i I_i=\{E\subseteq\mathbb N^2\mid
   \{n\mid(i,n)\in E\}\in I_i\text{ for all }i\}.
$$
These are ideals since the sections respect inclusions, unions
and finiteness. The products for $B_i,H_i,T_i$ are nested.
Take an [optimal realisation](alpha-scheduled-timing.md) of this
product triple in a space of the required kind.

Write its disjoint array as $(s_{i,n})_{(i,n)\in\mathbb N^2}$.
For any of the three row requirements, a set $A$ of indices
succeeds on $(s_{i,n})_{n\in\mathbb N}$ exactly when
$\{i\}\times A$ succeeds on the whole array. The same converging
set works in both directions. All other sections are empty,
so membership of $\{i\}\times A$ in the product is just $A\in I_i$.
Thus the $i$th array displays the $i$th triple.

*Passing all tests gives the property.* If every triple passes
the test for a given property, then so does the product triple
by [preservation under countable products of ideals](alpha-triple-columns.md).
Optimality gives the property at $x$.

*The property forces all the tests.* Every triple in the sequence
is displayed at $x$, so each must pass the
[corresponding test](alpha-triple-tests.md). $\blacksquare$
