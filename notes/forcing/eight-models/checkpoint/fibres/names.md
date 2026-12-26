# Indexing a family of names

Fix a countable transitive ground model, a ccc forcing P, a ground set
A, and an old index set Ω. The concrete case is Ω equal to the first
uncountable ordinal, A = Ω, CH, and |P| ≤ ℵ₁. The goal is one table
of names indexed by old tags. A tag at guide η always gives a member
of the corresponding named set W(η), and every name for such a member
has a single old tag, up to equality in all generics. This uniformity
is used when mixing along disjoint prefix regions.

## Entries of a named function on an old domain

Given a name F forced to be a function on an old domain D, there is
a ground table T of P-names with T(d) evaluating everywhere to F(d).
For each d, use the name of application F(d). Its required first-order
property in the ground is being a name τ such that the pair of d's
check name and τ is forced into F at the top condition. This suffices
by functionality in every generic. The predicate on d,τ is definable
by forcing definability. Internal collection and then choice give T.
The argument has no cardinal or ccc premise.

## A countable label for a name of a ground element

For a name a forced into the old set A, the conditions deciding it
are dense by the truth lemma. Take an internal maximal antichain of
these conditions. It is countable by ccc. Record each condition p of
the antichain together with the value x ∈ A to which it decides a.
This supplies an internal countable subset c of P × A. In every
generic G the selected labels {x | ∃ p ∈ G, (p,x) ∈ c} form exactly
the singleton {a[G]}. This argument needs only the covering statement
that each generic meets an internal predense antichain.

## The table

Let Ω be nonempty, and boundedly enumerate the countable subsets of
P × Ω by Ω. Under CH and |P| ≤ ℵ₁ this holds for Ω = ω₁. In each
extension choose a function F from Ω × Ω to the conditional targets,
mapping (η,γ) to a member of W(η), surjectively at every η. Existence
follows from nonemptiness and the size bound on each W(η) by old Ω.
The maximum principle chooses a single name F. In the extension
there is also a function K on Ω. For the tag ξ, look up the old
countable label c with index ξ. If exactly one γ is selected from c
by the generic set, put K(ξ) = γ. Otherwise take the fixed default
element of Ω. This too is a single named function. Now use the name
of the function (η,ξ) ↦ F(η,K(ξ)). The first lemma presents its
entries by an internal table T of names. Every entry has the correct
value at the prescribed guide in all generics. Conversely given η and
any name for a member of W(η), the maximum principle gives a name for
an ordinal-valued preimage under F(η,−). The second lemma supplies the
countable label for that name. Any tag indexing that label realizes
the original name simultaneously in all generics. The label K and its
property are independent of W,η and of the nature of the forcing at
the last coordinate.

In the cone application W is the indexed family of filters and the
elements in each W(η) are positive conditions. Their inclusion in the
configuration test family bounds their cardinality. Their nonemptiness
follows from possession of the cone base.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
