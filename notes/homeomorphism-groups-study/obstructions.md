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

## Results for version 0.22.0

The projection retains 2,962 candidates. Its complement has 8,385,646
words. Compared with version 0.19.0, the new implications exclude 37 more
and the constructions give 1,041 additional complete ZFC profiles.
Of the 2,066 complete profiles, 1,245 use named spaces and operators
alone, 213 use an existence theorem directly and 608 use existence
theorems inside constructions. The 896 remaining candidates all extend
at least one of 69 questions. The families overlap. Each has at least
one candidate outside the other 68 families.

| Full homeomorphism group | Candidates | Examples | Remaining |
| --- | ---: | ---: | ---: |
| Trivial | 34 | 34 | 0 |
| Nontrivial finite abelian | 65 | 63 | 2 |
| Finite nonabelian | 65 | 63 | 2 |
| Countably infinite | 821 | 674 | 147 |
| Uncountable, abelian or torsion | 1,221 | 677 | 544 |
| Other uncountable | 756 | 555 | 201 |

The product of the double arrow space with the rationals answers
TBE-OP-11542. Of the 18 candidates that required this question, one
was covered by no other question. The product realises precisely that
profile, `00000011101101001100000`.

The largest remaining class illustrates the repeated difficulty.
For example, a single question asking for a connected space with open
orbits, uncountably many periodic homeomorphisms, no homeomorphism of
infinite order and a nontrivial stabiliser occurs in 170 profiles.
Connectedness forces transitivity. A regular action of a Boolean group
ensures periodicity but cannot have a nontrivial stabiliser.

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
identifier, the study problem page and a pattern in study order. A
question mark leaves the corresponding property free. The entries of
`deletions` follow the specified positions in order. A binary word
points to a full example in the [certificate](../../content/certificates/homeomorphism-groups/witnesses.json).
Two deletions use a recipe directly because only the shorter list is
needed. These recipes have no bearing on the count of complete profiles.
The test in [test_sparse_study_data.py](../../tests/test_sparse_study_data.py)
checks the 352 deletions, the match with the problem pages and the
catalogue, and equality of the union with the complement of the witnesses
inside the projection. The ordinary study replay checks the projection
and complete recipes. No exception allowing unassigned profiles is needed.

The index retains three existing questions. TBE-OP-5110 is used directly.
Two changes of formulation are proved in
[HomeomorphismQuestions](../../lean/TopologyByExample/Theorems/HomeomorphismQuestions.lean).

* For TBE-OP-5091, a finite example would be discrete and hence
  bihomogeneous. Conversely, an infinite example to the shorter question
  either already fails bihomogeneity or is homogeneous and has no isolated
  point. In the latter case adjoining one isolated point preserves strong
  local homogeneity and torsion but destroys transitivity.
* For TBE-OP-5793 the indexed existence question is the **negation** of
  the original universal assertion. The latter can be tested on all
  compact metrizable CDH spaces. Their orbits are clopen homogeneous CDH
  spaces. Each is either totally disconnected or has open components
  which themselves are CDH. Local motions on the pieces suffice.

The other 66 questions have individual Lean statements and 10 points
each. These include the earlier question about strong local homogeneity
and countably infinitely many symmetries, now TBE-OP-11501. Only a
proof or refutation settles a question in the catalogue. An entry in the
index confers no credit for solving it.

For reproduction, sort each set of distinct binary strings
lexicographically and append a line feed to each word before hashing.
The SHA-256 digests are

* candidates `35ce00a4554e2a2f406f00d18ca85fcdabd061fb319bd1926dc2876ce0d665e7`
* complete witnesses `02be94f46adfd2838c9054beb299b0472948cd87d9ad5d31097c6f1ee1e699c8`

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The update for version 0.22.0 was written by Codex under the direction of Deklan Webster.
