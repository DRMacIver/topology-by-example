# The nonnormal subproduct in the real box power

The grid proof rules out complete normality via Katětov's theorem. The
separate subspace mentioned in Appendix note 109 can also be treated
directly. I checked §2, pp. 128–129, of E. K. van Douwen, *The box
product of countably many metrizable spaces need not be normal*,
Fundamenta Mathematicae 88 (1975), DOI 10.4064/fm-88-2-127-132. The
argument below uses a countable dense set in the first factor.

## A projection test

Let Y be a nonempty separable space. If Y × X is normal and a closed
set C in the product has open projection A on X, then A is a countable
union of closed sets. Indeed, take an open neighbourhood of C whose
closure K lies in Y × A. The closed sections of K at a countable dense
set in Y cover A. Every vertical section of the neighbourhood over A
is open and nonempty. In particular, use the equaliser of two maps
from the two spaces into a common Hausdorff space.

## The diagonal in the box topology

Let D be an open subset of a Hausdorff space T, and suppose p belongs
to its closure and lies outside D. In the countable box power of T the
open box with all coordinates in D cannot be the union of a sequence
of closed sets Fₙ. Keep a box in which the first n entries are fixed
in D and the remaining factors are neighbourhoods of p. Its point with
constant tail p misses Fₙ. Intersect with an open box about that point
avoiding Fₙ and fix coordinate n at a member of D in the intersection.
The successive fixed entries give a point of every retained box. This
point belongs to the open box and misses all Fₙ.

Take T to be a convergent sequence with its limit, and D its isolated
terms. Map the ordinary countable power of the natural numbers to the
ordinary power of T by enumerating the terms, and map the box power to
the ordinary power by the identity. The equaliser is closed, and its
projection is just the box above. This proves nonnormality by the
projection test. The argument uses only the ordinary separability of
the first power.

To put this product inside the real box power, use the irrational
numbers for the first factor and the reciprocal sequence with zero for
the other coordinates. Split off one coordinate, then take the product
of the two subspace embeddings. No conclusion about normality of the
whole real box power follows from this subspace alone.

## Necessity for completely metrizable factors

Closed embeddings pass to box powers by restricting each coordinate.
If T is nondiscrete, sequential and Hausdorff, it has a sequence
converging to p without ever taking that value. Otherwise every point
complement would be sequentially closed, hence closed. The sequence
and p form a compact closed subspace, to which the preceding test
applies even if some terms repeat. Thus the product of Baire space
with the box power of T fails normality.

Consequently any complete metric Y whose product with that box power
is normal must be σ-locally compact. Otherwise the Hurewicz theorem
for complete metric spaces would place a closed Baire space inside Y,
contradicting closed heredity of normality. For Polish Y the countably
many locally compact pieces are second countable and hence σ-compact.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
