# The finite-label refinement of the real line

For every finite subset F of the real line and every uncountable closed
K ⊆ ℝ, choose a different point x(F,K) ∈ K. There are continuum many
requests, since the real line has a countable base, and each K has size
continuum by the perfect set theorem. Recursing along the initial ordinal
of size continuum works even at a singular continuum. At each stage
strictly fewer than continuum many points have been used.

Label x(F,K) by F, and label all other reals by the empty set. In particular
the empty-label set meets every uncountable closed subset. Each nonempty
ordinary open set contains an uncountable closed interval, so it has points
of every label.

For each point x let L(x) be its label. Take as basic neighbourhoods of x
the intersections of ordinary neighbourhoods with {y : L(x) ⊆ L(y)}.
Transitivity of inclusion gives a topology. It refines the ordinary line,
so it is Hausdorff, and a countable ordinary base supplies countable local
bases. Each nonempty open set contains a cone of labels above some finite
F restricted to some nonempty ordinary basic interval. Two such cones
restricted to the same interval meet at any point labelled by the union
of their two finite sets there. Thus any disjoint family of nonempty open
sets injects into a countable ordinary base.

Given an open cover, all empty-label points have ordinary neighbourhoods
subordinate to the cover. Take countably many covering these points by
second countability. Their union leaves an ordinary closed set disjoint
from all empty-label points, hence countable. Choosing a cover member
for each remaining point proves Lindelöfness.

Every dense set meets all the nonempty open cones {y : a ∈ L(y)} indexed
by a ∈ ℝ. The finite labels on a dense set must therefore cover ℝ, so its
size is at least the continuum. Both density and size are continuum, and
the countable local bases give weight at most continuum. Thus the Classic
Six values are (ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠) in ZFC.

The existing TopologyByExample.BernsteinRecursion supplies the fresh-point
choice. Only the first-coordinate injection is needed.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
