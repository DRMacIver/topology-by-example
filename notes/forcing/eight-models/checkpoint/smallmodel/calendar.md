# Calendar before the preparation

The new recursion needs its requests already in the original ground.
An arbitrary choice of a schedule after the preparation is insufficient.
A single ground table can encode all requests of any fixed size at most
the first uncountable cardinal, including tagged combinations of speeds,
sets and trees.

## Small relation reading for two successive forcings

For an infinite ground cardinal μ and an order with antichains of size
at most μ, every subset A of a ground set X which has size at most μ
in the extension has a ground cover Y inside X of size at most μ. The
bound uses the old μ and need not assume that it remains a cardinal.
Use a surjection from μ onto A when nonempty. Approximate it by a
ground family of sets of possible values using the successor chain
condition. The union of the μ sets of μ candidates is the desired Y.
This generalizes the first-uncountable-cardinal instance in CutHelpers.

For a nice name on Y, its relation is small: the union of all the
antichains is a union of at most μ sets of at most μ conditions, and
the relation lies inside the product of that union with Y. Therefore
A is read by one relation of size at most μ inside P × X.

Now let W be the extension by an order Q with the second uncountable
chain condition preserving the first uncountable cardinal. Let P be a
ccc order in W with all conditions in a fixed ground set R. For any
ground T of size at most the first uncountable cardinal and any actual
subset X of T after P, take a nice P-name. Its relation B is a small
subset of R × T in W. Apply the preceding reading theorem to B over Q.
Thus X is read in two steps from a single small ground relation C inside
Q × (R × T), with B read from C by Q and X read from B by P.

## Ground timing and bounded supports

For the wide preparation Q on the second uncountable ordinal take R
to be all its old countable partial functions into the set of entries.
Every P-condition belongs to R by countable closure. CH bounds both Q
and R by the second uncountable cardinal. Assuming the next power as
well, the small subsets of Q × (R × T) have the same bound. Schedule
all of them cofinally in the ground model.

For any such C, a proper cut bounds all supports on both sides. Indeed
the preparation conditions occurring in dom C form a small family, and
each has countable support. The partial functions in dom (ran C) also
form a small family and each has countable domain. Take a common bound
on the two unions. At any later repetition of C the preparation reading
using only the projected generic gives exactly B. The filter for the
iteration prefix then gives exactly X, since all conditions in B belong
to the prefix. Equalities of the prefix orders after lifting give the
same conclusion for the earlier preparation's actual name for X. Thus
the local rule in that earlier model is supplied with every task, at
arbitrarily late stages, without needing a calendar from a larger model.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## A marker for tree requests

Let the calendar domain include the tree slot space and also an element
τ outside that space. To schedule a particular tree code A, request
A ∪ {τ}. It is still a subset of the calendar domain and it is read
at a nonzero stage. At that stage the code A belongs to the earlier
prefix extension because deleting τ recovers A.

Assume the local comparison row uses a guide table for a ccc order and
that every interpretation of the marked request has a witness amongst
those orders resolving A. In any larger preparation with the same ccc
prefix the old table is still complete. Transfer the guide cover of the
witness order to its lift. The successor extension is the extension by
a generic for this lifted order. The old calculation of the resolution
thus applies by the transport observation in transport.md. In particular
this successor has an intermediate model containing A, with the same
first uncountable ordinal, from which A was resolved.

In the full extension take any subset A of the tree slot space.
The space is unchanged since the first uncountable ordinal survives the
closed preparation and the ccc iteration. The calendar supplies the
stage above, and composition of the projections of the full generic
identifies the actual request there with the one read by the earlier
prefix. Resolution passes from the successor to the full extension by
inclusion and preservation of the first uncountable ordinal. The
criterion in CaptureBranch.Requests excludes a binary Souslin tree.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Ordinary requests and the cardinal consequences

Use τ = slots(ω₁) ∪ (ω × ω ∪ ω₁) and T = τ ∪ {τ}.
The entire set of requests has size at most ω₁. The marker τ cannot
belong to either component, by foundation. Both sets are unchanged
when ω₁ is preserved.

Two general observations about the earlier proof give the ordinary
requests. At a comparison of ccc prefixes, for any given realization
of a guide table in the smaller prefix extension by a ccc order Q,
the successor model contains the extension by some generic for Q.
Indeed lift Q and its cover and take the final generic from the guide
link. Its extension is the successor model. Restricting that generic
to the original ground gives the desired intermediate extension with
the same ω₁. Secondly any request in the full extension can be read
through a nonzero successor cut. Its extension is intermediate and has
the final ω₁. The same two observations apply to the marked requests.

In particular every ordinary request A is contained in some prefix
model N, with a fan F satisfying the desired conditions all the way
up to a generic for F whose extension lies in the final model. These
facts suffice without requiring that the order/conditions be computed
again in the larger model. For the stage formula use a constant filter
and the ordinary requests of CaptureSchedule. Keep a separate abstract
statement about availability of fan generics, since bounding and
predictions also work with different filters at different nodes.

All members of any final family of size at most ω₁ of subsets of a
fixed small ground set D lie in one such prefix. Code them as sections
of a relation E on ω₁ × D in the final model. Use a ground injection
from this product to ω₁, and as request take the image of E. All those
sections are recovered by separation in every model containing the
ground and the request. Applying this with D = ω × ω to a purportedly
unbounded family gives a contradiction by domination by the generic
branch. Applying it with D = ω to a splitting family gives a
contradiction in the constant-filter case by the unsplit generic
range. For each prescribed speed the stage's node predictions imply
capture by a generic branch and hence the failure of Borel's conjecture.
For each prescribed set of graph indices the coding request implies
the pseudointersection required by the Q-set criterion. The final
cardinal profile follows from these conclusions, the absence of a
Souslin tree and the ground-list small meagre covering theorem.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

#### Variant with different node filters

For the small-splitting target the ordinary request still gives a fan
over N with the original V inside N and N[G] inside W. Since V and W
have the same first uncountable ordinal, so does N, by monotonicity
under inclusion. For each speed the proof only uses prediction by each
node filter separately. For a set Y of column indices, each node
filter instead satisfies the two letter obligations for Y. The branch
then reads those columns by CaptureSmall.run. Its correctness persists
in W, since it only refers to the fixed letter and column dictionaries,
the request, the branch, and the first uncountable ordinal. All
subsets of the indices are scheduled, so CaptureSmall.qset applies.
These deductions are independent of how the splitting family itself
is preserved.

For the final profile the local recursion chooses an accepted sequence
in each preparation. Through each nonzero coordinate, use the earlier
prefix induction to supply both the fan and the tree conclusions for
the accepted row. The common calendar witnesses every ordinary request
and resolves each tree code. At the last cut, simultaneous localization
in the prepared ground implies ordinary localization by the existing
zeroth-power argument. The continuum hypothesis survives preparation,
so the small meagre covering theorem applies. For constant nodes this
completes all required characteristics, including the large splitting
number. For varying nodes it remains to verify splitting separately.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

#### Ground parameters

Choose the countable constructible model, so that diamond supplies
the vertex set with fresh sections and the power bound gives the
calendar. A bijection with the vertices gives the injection needed
for their recoding. The configuration base determines the generators
in the original model and CH supplies the graph parameters. At each
prefix, the ordinary localization theorem obtained from the zeroth
power applies in the prepared ground. Its slalom for an alphabet
from the original ground is countable and therefore belongs to that
ground as well. Consequently the same graph parameters are valid
at every prefix. No iteration of parameter choices is necessary.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
