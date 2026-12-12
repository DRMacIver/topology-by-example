# One real function and a scattered union of dispersion sets

This informal consequence of the [level representation](two-core-levels.md)
and [scattered graph construction](two-core-scattered.md) does not
require any dispersion sets at the outset. It is not formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point. Consider the equivalence relation given by agreement on all
continuous real functions having only countably many uncountable
fibres. Suppose no class contains a closed candidate, where a candidate
means a space of the same kind as $X$.

After at most one puncture there is **one** bounded continuous real
function having only countably many uncountable fibres, with **all**
fibres totally disconnected. Moreover we can find countably infinitely
many pairwise disjoint countable dispersion sets whose **union is
scattered**, avoiding any prescribed countable set. A finer Polish
topology preserving all connected sets makes the whole union closed
discrete. Thus any such $X$ would give a positive answer to the
two-core question.

## Combining the coordinates

Use the countable coordinates $h_n:X\to[0,1]$ of the representation.
Each has countable fibres off the dyadics, and at each point at most
one coordinate is nondyadic. The joint fibres are the equivalence
classes. They are closed. At most one has a nondegenerate component
by biconnectedness, and any such component must have a dispersion
point by hypothesis. Puncture there if necessary and restrict the
coordinates. Finite removal keeps the space a candidate. Thus all
joint fibres are totally disconnected. Number the coordinates from
one, repeating constant zero coordinates if necessary.

First suppose the first $m$ coordinates already have totally
disconnected joint fibres. Choose nonzero real
coefficients $w_1,\ldots,w_m$ and put
$$
g=\sum_{i=1}^m w_i h_i.
$$
For a fixed value of $g$, there are at most countably many possible
tuples. After choosing a possible nondyadic index and the other
dyadic entries, the remaining entry is forced. Thus the continuous
image of a connected subset of a level in the tuple space is a
singleton. This proves total disconnectedness of the level. Unless
the value is one of the countably many sums on dyadic tuples, each
possible tuple has a nondyadic entry, so its preimage is countable.


Otherwise for each $m$ choose a nondegenerate connected set $C_m$
on which the first $m$ coordinates are constant. Since these sets
meet pairwise, the constants agree on overlaps of the lists, giving
a sequence $(a_i)$. Set
$$
g(x)=\sup_{i\ge 1}2^{-i}|h_i(x)-a_i|.
$$
This is continuous by uniform approximation by finite maxima.
Every nondegenerate connected set meets every $C_m$, where $g$
is at most $2^{-m}$. Thus any level containing such a set would
have to be zero. But the zero level is a joint fibre of the whole
list, a contradiction. At a positive value the supremum is
attained. Except for the countably many values $2^{-i}|d-a_i|$
with $d$ dyadic, each attaining coordinate can have only two
possible values, both nondyadic, so the level is countable.

## Separating the level sets from their limit

For every nondegenerate connected subset $C$ the image $g(C)$ is
a nondegenerate interval. These intervals meet pairwise, so their
closures have a common point $c$ by compactness and the finite
intersection property for intervals. In the supremum case take
$c=0$.

Choose strictly monotone sequences approaching $c$ from each side,
omitting the exceptional levels and the images of a prescribed
countable set. Let $T$ be the inverse image of their union, **omitting
the limit level**. It is countable and scattered. Indeed each level
is relatively open in $T$ and is a closed countable subspace of
the punctured Polish space, hence scattered. Any nonempty subset
of $T$ therefore has a relatively isolated point.

Partition each sequence into countably many infinite subsequences
and pair them across the two sides. The inverse image of each pair
of subsequences is a dispersion set, since every nondegenerate
interval with $c$ in its closure contains a tail on at least one
side. Apply the scattered graph theorem to $T$. This avoids any
countability requirement at $c$ itself. The original topology
might have had uncountably many accumulation points on that level.

## What this leaves

If no two-core example exists, every candidate must contain a closed
subcandidate in one equivalence class computed in that candidate.
The [level argument](two-core-levels.md) then gives a set of size at
most $\aleph_1$ meeting every countable closed separator of the
**ambient** candidate that splits two points of that subcandidate.
This does not imply the same bound for the subcandidate's own cuts.
The alternative is conditional and supplies neither an example nor
an impossibility proof.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
