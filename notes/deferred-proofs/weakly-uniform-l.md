# L-spaces with a weakly uniform base

Peregudov's second Oxford question is TBE-OP-3725. Diamond gives such an L-space, while
Martin's axiom at ℵ₁ excludes one.
Pearl's list credits the exclusion under MA and the failure of CH to Peregudov. Both hypotheses have consistency
certificates in the library.

## Nonexistence

In a hereditarily Lindelöf T₁ space puncture the members of the star of
a point by deleting that point. For a weakly uniform base this is a
point-finite indexed open family. Only countably many members are nonempty,
since on the subspace of multiplicity exactly n the sets of active indices
label a partition into open pieces. Restore at most one singleton. Thus the
original base is point-countable. Szentmiklóssy's theorem gives separability
under Martin's axiom at ℵ₁.

## Existence

Use functional diamond on ω₁. We construct a space on ω₁ by specifying the
sets of basic neighbourhoods to which each point belongs. A label is a
pair (α,n) in ω₁ × ℕ. Its height is α. The row Rγ contains all labels of
height γ and none above γ. The basic open U(α,n) consists of the points
whose rows contain that label. The intersection of any two distinct rows
will be finite.

### Guessing finite sets

A query consists of two finite sets of labels H and W and a height b.
Functional diamond guesses any map F from queries to finite sets of labels
on the queries below a nonzero cut δ, with all the corresponding
answers below δ. Indeed the query and answer sets have size ℵ₁. Code the
map as a function on ω₁ and intersect its stationary set of correct guesses
with a club closed under the codes and the heights of the answers. Each
bounded initial segment involves only countably many queries.

At each nonzero δ, number the queries below δ and the heights below δ with
natural numbers, using injective numberings. For the query numbered n,
raise b so that it is at least every height numbered at most n. This
is possible because only finitely many heights are involved. The list
at δ consists of all guessed answers to queries below δ. From the
answer to the raised query take those labels above the raised bound
but below δ as a petal. Write Dδ for the union of these petals. For
each i < δ, only queries numbered below the index of i can contribute
labels of height at most i. Thus each such initial part of Dδ is finite,
and the sets Dδ are pairwise almost disjoint.

### Keeping complements open

For each β choose a set Aβ of labels below β containing almost all of each
Dδ for δ ≤ β, with just finitely many labels of any one height. To see this,
give the δ ≤ β and the heights i < β injective natural-number indices. Keep
a label of height i from Dδ when the index of δ is at most the index of i.

Prescribe increasing finite tests L(β,n) exhausting all labels below β.
If a row contains (β,n), require that it contain (β,k) for k ≤ n, agree with
Rβ on L(β,n), and have every lower label in Rβ or Aβ. The last condition
ensures that sufficiently high levels at any earlier point exclude every
point in U(β,n), since Rβ too is finite at each lower height. Agreement on
the tests gives the required neighbourhoods at later points. Thus each
U(β,n) is clopen, and the U(β,n) form a local base at β. A countable set
of points is bounded and misses some basic open, so the space is nonseparable.

Call a set of labels valid if it satisfies the three requirements for its
members. Validity is preserved by increasing unions. It only uses rows at
the heights of labels in the set.

### Building a row

At stage γ, build its lower part by increasing finite valid extensions,
starting from the empty set. Require finite intersection with every earlier
row and with every Dδ for δ ≤ γ. Enumerate these countably many restrictions
and impose them one at a time, from then on forbidding new entries from
the indicated set, with the exception below.

Visit every δ ≤ γ infinitely often. Once a nonempty answer P from that
list is contained in the current finite set s, do nothing at its visits.
Otherwise try to add such a P, adding only labels from its petal, leaving
a valid set and respecting all current restrictions except the one for Dδ.
Make an extension if possible. There is at most one exceptional extension
per δ, so all the finite-intersection requirements hold. Adjoin all labels
of height γ at the end. Every label (γ,n) now lies in a finite valid subset
of Rγ. Take the labels of height γ up to level n together with any finite
stage covering the positive part of its test.

### Why every subspace is Lindelöf

For each element α of the subspace choose a basic neighbourhood U(α,n)
refining the cover, and a finite valid Pα in Rα containing that label.
Use the following answer function F. For (H,W,b), seek a point α of the
subspace such that H is contained in Rα and the part of Pα up to height b
is exactly W. Return any such Pα, or the empty set if there is none.

Fix a correct δ. Every γ ≥ δ in the subspace belongs to one of the chosen
neighbourhoods at points below δ. To see this, take W to be the part of
Pγ below δ. At a visit to δ after W has entered the finite set s, let H
be the part of s below δ. Choose b high enough below δ to bound W.
At every such query, including the raised one, γ itself witnesses
existence of an answer. The answer lies below δ and includes its
point's own label. Hence it is some Pα with α < δ. All its new labels are in its petal.

The petal can avoid all currently forbidden sets other than Dδ. Each has
finite intersection with Dδ, by the construction and the induction
hypotheses. The part of s below δ and Pα are compatible because they lie
in the same row Rα and are valid. For the finitely many labels of s at
height β ≥ δ it suffices to avoid their finite tests and the finitely many
labels of Dδ outside Aβ. Such a late petal is therefore a legal extension.
At this visit or earlier the row acquires an entire nonempty answer from
the guessed list. This proves the assertion for γ. The chosen neighbourhoods
at points below δ thus give a countable subcover.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
