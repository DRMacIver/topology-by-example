---
value: true
status: lean
lean: TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_hereditarilyLindelof
---
Otherwise, recursively choosing points outside the previously chosen
members of a subspace cover with no countable subcover gives a sequence
$(\beta_\xi)_{\xi<\omega_1}$ with basic neighbourhoods $U_\xi$
missing every later point. Take the coordinate restrictions from a
countable basis of the circle.

Adjoin $\beta_\xi$ to each finite set of restricted coordinates.
By the $\Delta$-system lemma and thinning, the resulting sets have
a common root, with identical restrictions on the root, and disjoint
remainders of a common size. Discard the finitely many indices with
$\beta_\xi$ in the root. Thin further so that each remainder lies
entirely above all preceding remainders, which is possible because
only countably many remainders meet any bounded initial segment.

For each remainder the corresponding generators are linearly
independent over $\mathbb Z$. By the uniform Kronecker theorem,
a bounded number of simultaneous steps along these generators
from any starting tuple suffices to meet the neighbourhood
restrictions on the remainder. Pass to an uncountable subfamily
with a common bound $N$.

Apply Moore's oscillation theorem to the increasing enumerations
of these remainders and the ordinals $\beta_\eta$ retained.
It gives a remainder at $\xi$ and $N+1$ ordinals $\beta_\eta$
above it whose oscillations at every coordinate in this remainder
increase by one at each step. These are later points, and their
coordinate tuples follow exactly the simultaneous translation
just described. One therefore satisfies all restrictions on the
remainder. It also satisfies the common root restrictions, contrary
to the choice of $U_\xi$. $\blacksquare$
