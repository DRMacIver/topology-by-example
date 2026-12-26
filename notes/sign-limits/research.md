# Separating signs at the first uncountable power

## A missing example

In the [cardinality question](../sequences-and-k-covers/research.md)
the continuum bound is compatible with an F-space in the zero-set sense
that is not strongly zero-dimensional only if $2^{\aleph_1}=\mathfrak c$.
Can that equality suffice? To address this, keep the two requirements
of connectedness and a nonconstant real function. Seek a witness of
cardinality exactly $2^{\aleph_1}$, independent of any cardinal arithmetic.
A second question is whether it can be normal.

There are two uses of the same construction.

* In the original twenty questions use the letter order in the research
  note linked above. The target has precisely $D,E,F,G,N,Q,R$ false
  under equality of the powers. Adjoining this example to the 27 spaces
  from Appendix B of *Sequences and Compact Covers* should give 48 more
  possibilities. All the remaining cases require normality.
* From the main study retain every property except weak infinite
  dimensionality. Put the bound $|X|\le\mathfrak c$ in its place, at
  letter $N$. Thus $P$ still denotes the zero-set condition and $T$
  strong zero-dimensionality. At commit 1917a777d a preliminary enumeration
  gives 15,744 candidates and 13,259 unconditional examples. Of the 24
  minimal sets of failed properties, all but one already have examples.
  The exception is $D,E,F,G,Q,R,T$. The other 23 and a point generate
  15,648 combinations under finite sums. The 96 remaining possibilities
  all have $N$ and $P$ true and $T$ false.

## A construction

Start with an ultrafilter $D$ on the product of the finite subsets
of $\omega_1$ and the natural numbers, extending the tail filter.
Give a set an operation specifying a limit for every family indexed
by this product. On $[0,1]$ use ordinary ultrafilter limits.
Functions preserving these limits can detect the interval coordinate.
Those going to the discrete two-point space are constant.

For each real function preserving limits introduce a new coordinate
taking values in the interval. It must be zero at negative values and
one at positive values. Start with one choice over each point.
Close the set of vectors under segments and coordinatewise limits,
then keep only pairs of points and vectors satisfying the sign
requirements. Limit operations are well defined since strict signs
persist on a member of the ultrafilter. The fibres are convex, so
binary functions preserving limits factor through the old set.
The closure has size at most $2^{\aleph_1}$ by coding a well-founded
expression by its labelled nodes at finite addresses.

Iterate this extension $\omega_1$ times, taking inverse limits.
At a limit ordinal, a binary function preserving limits must factor
through some earlier stage. Otherwise take pairs with different values
agreeing on the stages specified by the finite subset of the index.
Their limits agree in every coordinate, which is impossible. Apply
the same argument at each positive precision to a real function on
the final set. The supremum of countably many countable ordinals is
countable. Thus the function acquired its sign coordinate before the end.

To turn the operation into a topological space, use one root per
point and one copy of the single-ultrafilter space per indexed family,
with the ultrafilter point labelled by the specified limit. Link
each vertex to the root bearing its label by a private point that
specialises to both. Maps into a T₁ space are constant along each
link. The continuous real and binary functions therefore recover
exactly the functions preserving the operation. This gives connectedness,
a nonconstant real function, and the zero-set F-space condition.
The tree argument for strong zero-dimensionality below
$2^{\aleph_1}$ gives the opposite cardinal inequality.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
