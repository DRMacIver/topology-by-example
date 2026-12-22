# Homeomorphism groups and minimal existence questions

## What the classification measures

Fix the ambient axiom $T_0$ and the order of the 23 properties in
[the study](../../content/slices/homeomorphism-groups.md).
There are $2^{23}=8,388,608$ possible binary words. Most violate theorems.
Projecting the implication theory onto those bits gives an upper bound.
A construction for which the full signed word has been checked gives a
lower bound. There are two checks on the projection. Each reported word
must extend to a model of the full theory. Adding clauses excluding all
of them must leave no model. Neither check infers a space from a model.

The remaining count can look disproportionate to the number of distinct
mathematical issues. A single unsolved three-condition existence question
may be necessary for over a hundred words. A single positive answer need
not settle all those words, since the witness may choose just one value
of each unmentioned property. A negative answer excludes every extension.

## What counts as minimal

Keep the ambient condition fixed. For a property outside the requirements
neither value is prescribed. Omit **one** signed requirement at a time.
Each resulting list must have a verified ZFC witness. Every proper sublist
is contained in one such deletion. Consequently no proper sublist can itself
serve as an unresolved obstruction.

This tests minimality by inclusion. There is no claim that the chosen
family has the least possible cardinality, or that one question cannot
be reduced to another by changing spaces.

## Results for version 0.23.0

The projection retains 2,962 candidates. Of the 2,080 complete profiles,
1,245 use named spaces and operators alone, 227 use an existence theorem
directly and 608 use existence theorems inside constructions. Each of
the 882 remaining profiles contains at least one of 72 minimal questions.

Compared with version 0.21.0, the product of the double arrow space with
the rationals supplies one additional profile. The Boolean groups with
periodic homeomorphisms supply fourteen more, counting punctures, finer
topologies and sums with isolated points. These examples settle ten
of the previous seventy existence questions. The sixty remaining
questions cover 792 of the 882 profiles. The twelve [further
questions](../../content/problems/homeomorphism-groups-after-punctures.md)
cover the other ninety, with overlaps. They are questions for this study
and do not introduce numbered bounties.

| Full homeomorphism group | Candidates | Examples | Remaining |
| --- | ---: | ---: | ---: |
| Trivial | 34 | 34 | 0 |
| Nontrivial finite abelian | 65 | 63 | 2 |
| Finite nonabelian | 65 | 63 | 2 |
| Countably infinite | 821 | 674 | 147 |
| Uncountable, abelian or torsion | 1,221 | 691 | 530 |
| Other uncountable | 756 | 555 | 201 |

The largest remaining class illustrates the repeated difficulty.
For example, a single question asking for a connected space with open
orbits, uncountably many periodic homeomorphisms, no homeomorphism of
infinite order and a nontrivial stabiliser occurs in 170 profiles.
Connectedness forces transitivity. A regular action of a Boolean group
ensures periodicity but cannot have a nontrivial stabiliser.

## Refinement after TBE-OP-11560

The countable branching tree answers TBE-OP-11560 positively. Its existence
statement does not specify the homeomorphism fixed-point property. Of the
seven remaining profiles extending its four requirements, four require a
fixed-point-free homeomorphism and three require every homeomorphism to
have a fixed point.

The two further questions split these profiles by that property. Deleting
the fixed-point requirement in either case leaves exactly TBE-OP-11560.
For the other deletions the existing complete examples suffice. The list
now has 59 numbered questions and 14 unnumbered refinements covering the
same 882 profiles.

## Refinement after products with recognisable fibres

If one factor has only constant paths and the other is path connected, every
homeomorphism of the product permutes the fibres. When the first factor is
compact Hausdorff and the second locally compact, locally connected and
Hausdorff, the homeomorphism group is topological in the compact-open topology.
The products of the pseudo-arc with the long line, the open long ray and the
integer-punctured plane are such spaces. The cube with $2^{\mathfrak c}$
coordinates is bihomogeneous, has the fixed-point property and has a
homeomorphism of infinite order. Its products with the pseudo-arc and with
earlier homogeneous examples supply three more profiles, and the products of the
free ultrafilter topology with the long line and the open long ray another two.
With the other laws added at the same time, 2,960 candidates remain, with 2,098
complete examples and 862 profiles without one.

These examples have the combinations of TBE-OP-11509, TBE-OP-11523, TBE-OP-11537
and TBE-OP-11539, which had already been answered. Without those four questions
twenty profiles were not covered. The seven questions TBE-OP-11739 to TBE-OP-11745
cover them. For five of the seven the
catalogue names an example that is expected to give a positive answer. None of
these five answers has been formalised. The list now has 73 questions.

## What was tried

We tested the recorded constructions and their partial property lists,
including combinations with the spaces supplied by proved existence
theorems. The search included sums with invariant summands, products
with topologically recognisable fibres, point extensions and suspensions.
It was not exhaustive. The final questions were selected from lists
minimal against more than 56,000 distinct complete or partial descriptions.
The check of each deletion below is independent of the search and of the
choice of cover.

* Prescribing the group by attaching rigid squares to labelled edges
  works for many finite, countable and profinite actions. One can change
  the weight by attaching large rigid continua. An obstruction to using
  these examples for transitivity questions is that the vertex sets are
  recognisable and interior points on the rigid edges have very small
  orbits. Even the compact versions can have infinitely many orbits.
* For countable groups we used order automorphisms, restricted
  translations and compactifications of group actions. Under strong local
  homogeneity the countably infinite case reduces to a countable
  hyperconnected space. The diagonal argument with a countable π-base
  excludes an entire class of proposed examples. It gives no such
  contradiction at uncountable π-weight.
* In the compact-open topology the metric hedgehog and suspension let
  one change a different arm at each step while making the forward
  maps converge to the identity. The inverse maps fail one compact
  test. Such reparametrisations also have infinite order. Rigid arms
  prevent them but remove this source of discontinuity. The branching
  rays show how two compact tests can instead force equality at a
  branch point, even without the first separation axiom.
* On the compact metric side, reducing to homogeneous pieces and
  analysing their components gives strong 2-homogeneity in the
  connected CDH case. Prescribing the support of a motion requires
  more. For a totally disconnected homogeneous compact metric piece
  one can exchange two disjoint clopen neighbourhoods directly.
* Candidate constructions involving restricted projective collineations,
  shears and coupled rotations of rigid components still require a check
  of the full group or topology. Checking a subgroup alone can give the
  wrong answer for periodicity or fixed points. The individual problem
  pages describe what remains to verify. In particular Kuperberg's
  continuum gives a published answer to the question about a homogeneous
  non-bihomogeneous compact Hausdorff space. Its verification here is
  outstanding. An open entry does not assert a gap in the literature.

## How to check the index

In [the index](obstructions.json) a question specifies its catalogue
identifier, the study problem page and a pattern in study order.
The [further questions](refinements.json) use the same patterns and
deletion witnesses, all on a single page. A
question mark leaves the corresponding property free. The entries of
`deletions` follow the specified positions in order. A binary word
points to a full example in the [certificate](../../content/certificates/homeomorphism-groups/witnesses.json).
Four deletions use recipes directly because only the shorter list is
needed. Two of these use the same solution of TBE-OP-11560, once for
each fixed-point requirement. These recipes have no bearing on the
count of complete profiles.
The test in [test_sparse_study_data.py](../../tests/test_sparse_study_data.py)
checks all 369 deletions, the match with the problem pages, the catalogue
statements for numbered questions, and equality of the union with the complement of the witnesses
inside the projection. The ordinary study replay checks the projection
and complete recipes. No exception allowing unassigned profiles is needed.

The [reduction for TBE-OP-5091](../../lean/TopologyByExample/Theorems/HomeomorphismQuestions.lean)
takes an infinite strongly locally homogeneous space with periodic
homeomorphisms to an example that is not bihomogeneous. In the case
of the infinite Boolean group, translations act transitively and there
are no isolated points. Adjoining a single isolated point suffices.

For TBE-OP-5793 the indexed existence question is the **negation** of
the original universal assertion. The latter can be tested on all
compact metrizable CDH spaces. Their orbits are clopen homogeneous CDH
spaces. Each is either totally disconnected or has open components
which themselves are CDH. Local motions on the pieces suffice.

For reproduction, sort each set of distinct binary strings
lexicographically and append a line feed to each word before hashing.
The SHA-256 digests are

* candidates `d86155b5789c58d1f82e104ff82628a36de11e7afbdebe37de362c806ca0ba6e`
* complete witnesses `3983454d5deeddb960ffa364677f717078bc27833138b70093c99bba72663821`

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The update for version 0.23.0 was written by Codex under the direction of Deklan Webster.
The refinement after TBE-OP-11560 was written by Codex under the direction of Deklan Webster.
The refinement after products with recognisable fibres was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
