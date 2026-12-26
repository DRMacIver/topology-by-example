# Exceptional profiles for arrays on a cone

Assume CH and localization on the configuration domain. For the cone
alphabet the ideal of thin sets is closed under internal countable
unions. In the form needed below, any positive test covered by a
binary test indexed by natural numbers has a positive piece. Indeed
restrict the first test to the alphabet, use its internal code and
the internal code of the binary test, and apply Positive.cover.

Given an array e and an admissible width c choose a budget r with
r⁴ ≤ c. Use localization on pairs (u,l) of configuration and letter
to find one width-r list L₀ eventually covering e(u,l) at every pair.
The matrix is partial, so use Localizes.many on its singleton or empty
sets of answers. Discard finitely many early coordinates of L₀ so that
one can always add an arbitrary second width-r list without exceeding c.
This is possible since r tends to infinity and 2r ≤ r⁴ for r ≥ 2.
Let e' consist of the entries of e outside the truncated L₀. Each
pair (u,l) now has only finitely many entries of e'.

Fix finite old requests t, a finite set s of parameters at which
discrepancy is to be controlled, and an initial cutoff q. Require all
the requests t and agreement with the installed answers for e at
each u in s below q. The resulting set of letters is positive. Each
such letter has a finite profile on s, namely the set of triples
(u,j,x) with u in s and e'(u,l,j)=x. Its support is contained in that
of s because j and x are natural numbers. The frame's uniform listing
therefore enumerates every possible profile with input s. This also
handles empty s, partial arrays and arbitrary repetitions. The test
that a listed set encodes the profile of l is first-order in the
configuration algebra. The positive pattern is covered by these
countably many tests. Choose the first index giving a positive piece.
Its dependence on the parameters and q is measurable by the uniform
positivity test and minimization over natural numbers.

Take this whole positive piece as a sample for e'. It meets the old
requirements and agrees below q, since e' is contained in e. At every
coordinate each u contributes at most one answer across the sample:
all letters have the same exceptional profile, and the original
matrix is single-valued. The existing Samples.lists argument, with
the letter alphabet allowed to be any test, supplies a second width-r
list L₁ working for e' with positive finite intersections. In that
argument the union of answers for q ≤ j and u in a fixed finite
pattern fits every budget eventually, since every budget dominates
j+1 eventually and admits fourth roots. Thus one localization handles
all patterns. The list L₀ ∪ L₁ now meets the original requests for e.
The conditional agreement when a limit bit is true is inherited
unchanged. No countable closure property of the final filter is used.

This gives the dense list tasks for the same decision recursion used by
ordinary and coding guides. All arrays are representation-independent
binary tests, and all positive-cover selections are made inside the
model. The only change to the general array API is the alphabet
parameter, with ω as the default.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
