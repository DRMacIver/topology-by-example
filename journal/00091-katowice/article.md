## How many points did we remove?

Take a discrete space $X$, form its Stone–Čech compactification and
delete all the original points. Could two infinite sets of different
sizes leave homeomorphic spaces behind?

This is Marian Turzański’s Katowice problem. The crucial pair is the
natural numbers $\omega$ and the first uncountable ordinal $\omega_1$,
both discrete. Could their remainders be homeomorphic? This is the
question associated with A. Szymański in *Open Problems in Topology II*
(Chapters 10 and 24, TBE-OP-0068).
Vinicius de Oliveira Rodrigues obtained a negative answer in ZFC by
prompting Astra 6.3. We give a self-contained account of the proof and
look at what it says about maps that are homeomorphisms only locally.

## Why the first two cardinals?

The points of the remainder $X^*$ are free ultrafilters on $X$.
For $A\subseteq X$, the set $A^*$ of those containing $A$ is clopen,
and every clopen arises this way. Inclusion among clopens is
inclusion among sets up to finitely many exceptions. So a homeomorphism
identifies two orders of subsets modulo finite sets. Moreover the
interval below the class of $A$ is exactly the corresponding order
on $A$.

Suppose such orders could be isomorphic at different infinite cardinals
$\kappa<\lambda$, and choose $\kappa$ as small as possible. Each proper
initial segment of $\kappa$ corresponds to a set in $\lambda$ of size
less than $\kappa$, by restricting to the interval below that segment.
Even after removing all these sets from $\lambda$, there are still
$\lambda$ points left. What corresponds to this large set on the other
side?

It must be an infinite subset of $\kappa$ meeting each proper initial
segment in only finitely many points. Each of its points has a different
finite number of predecessors in the subset. So it is countable.
We now have a countable set corresponding to an uncountable one.
Restrict once more, choosing a subset of size $\aleph_1$ on the larger
side, and we have reached the crucial pair.

## Testing one set at a time

The proof arranges the uncountable side as a grid with countably many
rows and $\omega_1$ columns. A set that meets each row only finitely
often is countable. All its points therefore occur before some column.

This observation helps with an awkward feature of the order. Each of
countably many sets can change at finitely many points when we choose
representatives. We have no guarantee that their union changes at
only finitely many points. On the grid, however, all these errors
disappear beyond some column. This allows us to compare the ranges of
two functions on corresponding sets by asking, for a fixed set $S$ of
numbers, whether all but finitely many values lie in $S$.

The catch is that the starting column can depend on $S$. To prove that
one range is almost included in the other, we would like to use the
other range itself as the test, changing $S$ at every column. The key
step turns arbitrarily late failures of this comparison into failures
for a **single** test. Back on the grid, we can make uncountably many
disjoint pieces by taking the union of the two grid representatives
in each offending pair and trimming finitely many points from each
union. Within each piece the test includes just the part from the
first representative. The resulting comparison is strong enough for
a diagonal choice of one of the functions to give a contradiction.

## What a neighbourhood knows

For a free ultrafilter $p$, take the smallest size of a set belonging
to $p$. If $A$ attains that minimum, then every neighbourhood of $p$
contains a clopen neighbourhood homeomorphic to $A^*$. Indeed we can
intersect any member of $p$ with $A$ and still have a member of the
same minimum size. The Katowice theorem makes this size recoverable
from the homeomorphism types of the clopen neighbourhoods.

A local homeomorphism preserves that minimum at every point. On the
clopen $B^*$ of an infinite set $B$, the largest minimum is $|B|$,
attained by a uniform ultrafilter on $B$. Since a local homeomorphism
from $X^*$ has compact open image, we can identify its possible images
exactly. For infinite $X$ they are the clopens $B^*$ with $|B|=|X|$.
A bijection of $X$ with $B$ realises the same image by an open embedding.
