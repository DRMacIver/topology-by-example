# Transport of the choice rule across a larger preparation

Suppose that V is the extension by a prepared prefix and its iteration, and
W is the extension by the whole preparation and the same iteration. By
CaptureWide.ClosedOver.after, the inclusion is accurate. There are no new
countable subsets of V sets and old ccc orders stay ccc.

Two elementary observations suffice to move a decision taken in V into W.

* Whenever two models agree on countable subsets of old sets and an old
  order P remains ccc in W, the two extensions by the same P-generic still
  agree on such subsets. It suffices to prove this for countable subsets of
  old ordinals. Each is contained in a W-countable subset B of the ordinal
  by the ccc covering theorem, so B is in V. A nice name over B has a
  countable relation in W, hence its relation is also in V. Its interpretation
  in the two extensions is identical. In particular, if a condition of P
  forced an old order Q to be non-ccc, that condition still does so in W.
  For any generic containing that condition an antichain in V[G] cannot
  become countable in W[G].
* Conversely if an old ccc order P preserved ccc of another old order Q in
  every V-generic extension and V ⊆ W is accurate, then the product P × Q
  is ccc in V, hence also in W. Thus P preserves ccc of Q over W. This
  requires no extra names or antichain comparison. Apply this to the tree
  forcing P and the positive trace order Q on each finite power. At a tree
  step neither the V nor W versions of the forcing add countable sets,
  so the positive orders are exactly the lifted old orders. Thus preservation
  of TraceCCC by P in V gives preservation in W as well. Use the first
  observation with the cone order and the tree in the opposite case.

For the prefix axioms themselves Full is absolute under Accurate, by
agreement on Borel tests, positivity, countable supports and all three
transport lemmas. Localization using bounds in a fixed old submodel is
absolute already under FixedCounts.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Earlier iterations

The smaller preparation through i has exactly the same conditions on every
j ⊆ i. A graph from the full preparation at such a cut has countable domain,
so it belongs to the smaller model by agreement on countable subsets of old
sets. Its guide is one of the projected anchors because its support lies in
i. The converse is immediate by projection of anchors. Hence the order
relations, computed by separation on the same sets using the same rows, are
equal. For the laws of a row only the condition set, the two index sets
(they agree by preservation of ω₁) and the row comparisons matter.
Consequently an iteration can be truncated and then moved between either
preparation whenever the comparison book of that truncation is present in
the smaller model. The resulting forcing posets are equal after lifting.
In particular this is enough to use ClosedOver.after directly at a jointly
chosen prefix generic.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Producing earlier rows

A sequence B in the original ground model assigns to each i a relation
on preparation conditions and a common old set T of labels. For the
preparation G on D read its i-th row by including x when a condition in
G supported in i relates to x via B(i). This is simply the Boolean
readRelation operation on the projected generic. It does not require
a uniform internal definition of arbitrary name valuation. Selection
on the powerset of T in the extension gives the entire function f, and
running the same operation in any restricted preparation through j
gives exactly f restricted to j. Thus EarlierRows holds automatically.
The table B may be chosen by recursion on preparation names before any
preparation generic is fixed. Every actual comparison row fits a common
old T, taking the triples over countable partial functions on the full
domain. That reservoir and the index sets agree by countable closure.
Any given preparation name for a comparison row then yields a relation
working for all generics by exists_readRelation_of_name.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## A ground recursion for a definable family of orders

A family Q(i), indexed by i less than an ordinal D, is given by a
definable graph of the two sets coding each order, a common top o and
a common set of conditions N. These orders need not have any coherence.
Let T be an old set of labels and L an old parameter. A uniform predicate
in the Q(i)-extension accepts an output y, the pair (i,L), a table B of
earlier relations from the ground, and the new generic as a set.

The recursion returns an internal B on D with values in P(N × T). Its
invariant at j is that in every Q(j)-extension, the interpretation of
B(j) is accepted with B restricted to j in the third position. Suppose
the invariant holds below i. We require only that in every Q(i)-extension
some subset y of T is accepted. This assertion is uniform, so choose a
single name by the maximum principle. Its nice relation is a subset
of Q(i) × T, hence an admissible value for B(i), with the same value
as the witness in every generic extension. In particular one need not
select definably among choices of local orders, generic filters or
candidate witnesses.

The invariant at i itself is definable over the ground by writing
down the sets coding Q(i), the name for the generic and the name
for the value of the relation. For each name it suffices to write a
membership condition on pairs of a check-name and a condition. The
remaining statement is a single uniform formula forced by the common
top. Thus definable ordinal recursion with choice applies without
external selection. In the preparation application Q(i) is the
restriction of the full preparation to the conditions supported on i,
so the graph is definable from the full set of conditions. The earlier
readings of B in the restricted preparation are exactly the earlier
rows consumed by the local predicate.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## The local construction interface

The local predicate takes a proposed row y, a fixed parameter Z, an
actual initial function f, and the current generic filter as a set.
Compile that predicate to a ground test by interpreting the earlier
table on the corresponding restricted filters. This interpretation is
uniform and unique, since we only ask for the bounded graph of a
function and its membership tests on all labels. Restriction of the
function agrees with that interpretation over the smaller preparation,
entry by entry. Thus readiness is needed only for initial sequences
whose earlier rows belong to the corresponding smaller extensions and
pass their tests in those extensions. The same property is inherited
by every cut of an accepted sequence.

In the wide case, legality of the comparison book needs a local argument
only over the preparation through j. Assume the prefix through j is
already an iteration; move it to that smaller preparation. Verify the
law of the new comparison row there, on the function obtained by
appending this row. This law concerns only the prefix conditions and
the two index sets. Move it back to the full preparation and replace
the appended function by the entire book, using equality on all
entries through j. This proves the law for the actual row. Induction
on initial segments now gives all the iteration laws.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Transfer of the local comparison table

Let M ⊆ N be a pair of transitive models, and P an order in M. A basic
condition lies below an old Boolean value in the completion over M iff
every generic over N containing that condition sees the corresponding
point of the old value. Indeed the old algebra maps into the new one by
the ground homomorphism. It reflects inequalities and sends each
condition to itself. In particular checking a uniform predicate of
named parameters in the smaller extensions only requires testing the
filters generic over N. Any such predicate absolute between the paired
extensions therefore gives the same forcing relation on the old names
and conditions. This needs no hypothesis about closure or ccc.

Suppose now N is a countably closed extension and P is ccc. The paired
extensions have accuracy, so they agree on the first uncountable
ordinal, on countable subsets of old sets and on old chain conditions.
For a fan step, the old family of filters is still a family since both
extensions have the same subsets of the naturals. Goodness at one stem
is a bounded test on the tree, stem and filter codes, so its forcing
relation agrees. Nice names for subsets of the tree of finite sequences
are countable by ccc, so N has exactly the old nice names. This proves
that every table of the small model still exhausts the names it needs in
the larger one.

For a tree step, accuracy preserves the tall system, and no new subsets
of the naturals preserves each guiding ultrafilter. The pullback,
positivity and measurability requirements persist, since they are
external statements in the fixed parameters. Regions are the same in
both extensions, by the existing description as sections over a single
level. Both validity and the property of interpreting a label therefore
transfer. All countable labels in N are old. The arbitrary entries in
the table need only remain members of the pool, which follows from
inclusion. The same table works in N.

In either case the comparison row is literally unchanged. It records the
forcing of inclusion of the named sets. That test is absolute by the
first paragraph, applied to the fixed names at each pair of indices.
Hence the semantic link at the new coordinate follows from the choice
of that row in the earlier preparation. No definable choice of a
particular enumeration commuting with enlargement of the ground is
needed.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Universal name catalogs and old subsets

A uniform enumeration of names for elements of an old name σ persists
in the larger model whenever P stays ccc, the two grounds agree on
countable subsets of P × ω, and σ always admits an injection into the
reals in the old generic extensions. First, every name in the larger
ground for a subset of the naturals is equivalent there to an old one.
Indeed take a nice name, whose countable relation is old, and use its
relation name. Second, choose a name for an injection of σ into the
reals over the old model. Given a new name μ for a member of σ, the
injection applied to μ is such a real name and descends to an old one.
Choose a preimage over the old model whenever one exists, otherwise
a fixed member of σ. Since all larger generics are smaller generics and
the injection is the same set, this old name agrees with μ everywhere
over the larger model. The completeness of the old table follows at
once, with the old entries. The proof works with any countable set of
labels in place of the naturals. If the index set is inhabited its
catalog also ensures that σ is everywhere nonempty.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Generic guide covers and the four models

Write M ⊆ N for the old and new grounds, and V ⊆ W for their extensions
by the common filter. Both inclusions preserve countable data, and the
second is accurate. A name for an indexed family of guides evaluates
to exactly the same array. A guide cover for the old inclusion order
is also a cover for that lifted order. The catalog transfer above and
absoluteness of the forced comparisons give the same guide table and
comparison row. When checking the individual types of iterands in W,
one needs that the actual order computed there matches this lift.

For fan forcing this follows since a tree on finite strings is coded by
a countable subset of a fixed set, and the filters at the nodes have
the same members. The assignment to the nodes may be carried as a graph
in V. The configuration tests in W are generated by the old tests by
the section property, and closure under countable unions adds nothing
when countable subsets are preserved. The new ground's numerical
budgets and bounds are already in M, so every discrepancy list for a
matrix of the test algebra still works. This transfers NodeFilter at
each stem. For tree forcing use the guide and accuracy results above,
and transfer AllLists by the same argument for each guiding filter.

For a positive cone, positivity and the Borel algebra of a finite power
are absolute, hence the order is exactly the old one. Every old
substitution remains a substitution and the inverse images of joint
tests are unchanged, so joint Borelness in W suffices for joint
Borelness in V. Joint positivity is absolute. Thus each guide decides
the relevant Borel sets in W and has Borel limits there, and coverage
and positive responses are preserved.

For the cone's discrepancy lists, initially keep the alphabet in M.
Every family of jointly Borel tests on a countable old index set has
an old table of graphs. Each graph is old by joint Borelness and the
table is formed in W by definable choice, so descends to V by its
countable domain. Membership in that table is definable over V and
agrees with the given tests on all relevant tuples. Apply the old
list property to this presentation. To handle a bounded alphabet in
N, use a numbering at each position in W by an old numerical bound.
Reindex the partial array with that numbering and leave numbers not
attained empty. Each numbered fibre is either empty or a single old
fibre, so is jointly Borel. The numbered alphabet is old, and pulling
its list back through the numbering keeps the budget. No absoluteness
of arbitrary newly definable predicates or of existence of ultrafilter
witnesses is required.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Induction from the local rule

A certificate for a single row over a prefix I consists of the law on
the appended row, and the following implication for a second iteration
ending one step later. If the second prefix is the lift of I over a
closed ground extension, is ccc and has the earlier localization
conclusions, and if the row in the second iteration is the same row,
then the successor has preservation and the local estimate. In that
implication the presentation of the new cut may also be assumed. For
guide rows a local guide table with small rows gives the law
immediately. The implication reduces to the successor theorem for a
guide link, since the guide table and actual code of its row are
preserved in every comparison of prefixes. The named cover is evaluated
in the two extensions by the same prefix generic.

Assume a uniform test for the row satisfies two clauses over each
preparation restricted to the proper initial segment ending at that
row. Given a prepared sequence already known to be an iteration with
the full prefix conclusions, a row passing the test exists. Any such
row has a certificate in the sense above. In both clauses the test is
evaluated over the restricted preparation.

Induct on the domain of the preparation to prove that *every*
prepared sequence is an iteration with the full prefix conclusions.
For a fixed domain and a fixed sequence, each restriction is a prepared
sequence for the corresponding smaller domain, so has those
conclusions by induction. Thus each actual row has its certificate
over the appropriate smaller preparation. Its law transfers to the
ambient preparation by equality of the condition pools and the
index sets. Restricting the book before appending this row has no
effect on that law. These laws make the sequence an iteration. The
presentation at every cut follows from the preparation assumptions.
Apply the localization induction within this fixed preparation. At a
successor it provides the prefix conclusions including ccc, so the
prefix does compare to the earlier one over the smaller preparation.
Now use the second part of the certificate. The order of the two
inductions avoids assuming ccc at a cut before proving its law.

Consequently the local existence clause discharges the universal
readiness hypothesis of the ground recursion. The resulting single
ground table works for *all* preparations, and their readings are
iterations with the localization and trace properties above.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Discharging the tree request

One may retain the smaller prefix extension V as the origin of the
request when verifying the final absence of a Souslin tree. Given the
same iterand in V and W, ccc in W, a generic over W is generic over V
and the extended models still agree on countable subsets. In particular
their first uncountable ordinals agree, so a resolution of a request
from V remains a resolution after this change of ground. This applies
uniformly to either alternative. For an actual tree step the trace
chain condition after this step also transfers. Apply the preservation
theorem for accurate models to the tree order, which adds no countable
subsets in either model. The old calculation of the tree remains valid
because the region order is the same.

For a family of fan guides, a test recognized by a given guide is
membership in the order together with a prescribed stem. This is
absolute by the comparison of fans. To detect positive events it is
enough to apply countable detection to the set of stems themselves.
Once a stem has detected a positive event, at least one of its
conditions is recognized by the cover. Uniqueness of the stem shows
that the corresponding guide recognizes all conditions at that stem.
For the tree, recognition is membership in the fixed region order
and a mark, hence absolute. At the cone, the named rows are precisely
the panel, so the named-guide relation is unchanged.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## A discrete row

A discrete dense family in a fixed countable order remains discrete
and dense after a change of model with the same first uncountable
ordinal. Its comparison row only mentions the alphabet and the
condition pool of the previous iteration, both fixed in a prefix
comparison. Thus the discrete localization lemma applies verbatim
in the larger model. This gives a certificate for an optional initial
choice, and for a countable discrete step at any later cut.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
