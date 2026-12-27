# A cardinal restriction on coherent Alexandrov spaces

Take a T₀ Alexandrov space with a torsion homeomorphism group, finitely
many orbits, a dense set of size at most κ, and a base of regular open sets.
Assume that intersections of compact saturated subsets are compact.
For κ infinite such that κ^ℵ₀ = κ (in particular κ = 𝔠), the space has at
most κ points.

Order points by specialization so opens are upper sets. A strictly increasing
step does not stay in an orbit. Otherwise iterating a homeomorphism would
give a strictly increasing finite cycle. The number of orbits above a point
(strictly or weakly, here we use weakly) thus strictly decreases at every
strict step. This is a finite rank. Each nonmaximal x has immediate successors,
and each strict successor lies above one. Indeed, between x and any strict
successor choose a strict successor maximizing that rank.

Write C for the immediate successors of x. If C is finite then x is its
greatest lower bound. If y is a lower bound, the principal open set at y
contains all points strictly above x, hence its closure contains the principal
open set at x. Since a regular open basis makes every principal open regular,
y ≤ x. If C is infinite choose any countably infinite subset B of C. A lower
bound y of B which is not below x gives a compact saturated intersection
↑x ∩ ↑y contained in the strict successors of x. Cover it by the principal
open sets of its points. Each contains at most one member of B, and a finite
subcover cannot cover B. Thus x is again the greatest lower bound, now of B.

The maximal points are isolated so they belong to the specified dense set.
Inductively each nonmaximal point of rank n + 1 is determined by a nonempty
countable set of points of rank ≤ n, or equivalently by a sequence of them.
There are at most κ such sequences. This settles the bound by finite induction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
