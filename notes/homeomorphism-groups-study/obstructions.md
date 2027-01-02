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
then had 59 numbered questions and 14 unnumbered refinements covering the
same 882 profiles.

## Refresh for version 0.26.0

The product of the free ultrafilter topology with the long line supplies one
additional complete profile (`00000011001110101001000`), bringing the count of
verified ZFC witnesses from 2,090 to 2,091 and the remaining profiles among the
2,960 candidates from 870 to 869. That profile also satisfies the six
conditions of TBE-OP-11509.

Twenty-five previously listed questions (21 in `obstructions.json` and 4 in
`refinements.json`) now have verified Lean solutions in
`data/open-problems/solutions/`. Retiring all twenty-five leaves 37 questions in
`obstructions.json` (36 open plus TBE-OP-5793, equivalent to open TBE-OP-1777)
and 8 funded follow-up questions in `refinements.json`, covering 635 of the 869
remaining profiles. Twenty-seven new inclusion-minimal study refinements in
`refinements.json` cover the other 234 profiles, with every refinement disjoint
from all 2,091 complete witnesses and from the partial ZFC witnesses in the
library and solved catalogue. Of the latter, 26 are not contained in another
partial or complete witness: `van-mill-remainder`, `continuum-cube` and the
solutions of the retired questions other than TBE-OP-11509, whose conclusions
all hold in the new product. Each of the 385 deletions across the 72
active questions is verified by a complete witness in the certificate or by an
explicit ZFC recipe (17 recipe deletions using the solved subproblems and
`van-mill-remainder`).

## Refinement after products with recognisable fibres

If one factor has only constant paths and the other is path connected, every
homeomorphism of the product permutes the fibres. When the first factor is
compact Hausdorff and the second locally compact, locally connected and
Hausdorff, the homeomorphism group is topological in the compact-open topology.
The products of the pseudo-arc with the long line, the open long ray and the
integer-punctured plane are such spaces. The cube with $2^{\mathfrak c}$
coordinates is bihomogeneous, has the fixed-point property and has a
homeomorphism of infinite order. Its products with the pseudo-arc and with
two earlier homogeneous examples supply three more profiles, and the product of
the free ultrafilter topology with the open long ray another. There are now 2,098
complete examples and 862 remaining profiles.

These seven examples answer five of the study refinements. Seven refinements
replace them. As before, each is minimal and is disjoint from the complete
examples and from the partial lists of properties of the library and of the
solved catalogue. We also tested the products of the solutions with the six
spaces just mentioned. The list has 74 questions with 392 deletions, 16 of
them verified by recipes.

The splitting Bernstein subgroup of the plane and the additive Jones graph
bring the complete examples to 2,100 and leave 854 profiles. The list now has
76 questions with 403 deletions.

The Cantor cube and the split Cantor power with $\mathfrak c$ factors
realise both profiles of the compact disconnected question. Two products of
incomparable Bernstein groups answer the question about noncompact connected
nonmetrizable groups. The two stronger patterns with strong $2$-homogeneity
remain covered by other questions. There are now 2,104 complete examples and
850 remaining profiles. The list has 74 questions with 391 deletions.

The $\alpha$-topology on the Euclidean plane (`nd-full-plane`), the uniform-height
cone over $\beta\mathbb{N}$ (`uniform-cone(stone-cech-naturals)`), and the
Sierpiński join of van Mill's Boolean group with the open extension of the
paired-leaf order (`sierpinski-join(van-mill-boolean-group, open-extension-paired-leaf-order)`)
realise three more complete profiles, answering four unnumbered study
refinements. Six new inclusion-minimal refinements replace them using only
complete witnesses in their deletions. There are now 2,107 complete examples
and 847 remaining profiles. The list has 76 questions (37 in `obstructions.json`
and 39 in `refinements.json`) with 398 deletions, 13 of them verified by
solution recipes.

Later implications reduced the candidates to 2,938 and left 831 profiles, all still
covered by the 76 questions. By then the solved existence questions of the catalogue answered
21 of the 39 questions in `refinements.json` and 32 of the 37 in `obstructions.json`.

## Named spaces for the solved questions

The spaces behind these solutions are now [spaces of the library](solution-integration/README.md)
with their own pages. Of the 99 new spaces 98 have all 23 properties determined. They supply 95 further
complete examples. Sums, products and the other operators applied to them, and to the earlier
examples, supply another 98. A product recipe requires its factors to be nonempty, and some of the
implications for products depend on the order of the factors, so the search used both orders. It was
repeated with the new examples until it gave nothing more. There are 2,300 complete
examples and 638 remaining profiles.

| Full homeomorphism group | Candidates | Examples | Remaining |
| --- | ---: | ---: | ---: |
| Trivial | 34 | 34 | 0 |
| Nontrivial finite abelian | 65 | 64 | 1 |
| Finite nonabelian | 65 | 63 | 2 |
| Countably infinite | 821 | 712 | 109 |
| Uncountable, abelian or torsion | 1,197 | 821 | 376 |
| Other uncountable | 756 | 606 | 150 |

Every question with an example has been retired. Five numbered questions stay in
`obstructions.json`, namely TBE-OP-11506, 11526, 11538 and 11564, which have no solution, and TBE-OP-5793, which has
only an equivalence with the open TBE-OP-1777. They cover 97 profiles. The 80 unnumbered questions in
`refinements.json` cover the other 541. Nine of them were already on the list. We drew the
others from lists minimal against the complete examples and the partial descriptions given by the
library, the solved catalogue, and the sums and products of these descriptions with the complete
examples. Spaces that need an axiom beyond ZFC do not count as examples. In particular the oriented
Jones graph and the countable dense homogeneous Jones group, both built under CH, settle
no question here. The list has 85 questions with 468 deletions, seven of them verified by recipes.
It is longer than before because the remaining profiles have less in common.

Short informal arguments appear to answer 43 of the unnumbered questions. They are [collected separately](informal-answers.md)
and are neither formalised nor independently checked, so the questions remain. Two more
informal arguments concern the real projective plane. In the cocountable refinement of the real
projective plane, inversion of homeomorphisms appears to be discontinuous. The space would then have
the 23 properties `00000011101110101101000` and answer the question about strongly 2-homogeneous spaces
with uncountably many homeomorphisms, one of them of infinite order, and the homeomorphism
fixed-point property but without strong local homogeneity. With its countable closed sets as the proper
closed sets, the plane appears to be a compact nonmetrizable space that is homogeneous and strongly
locally homogeneous and has the homeomorphism fixed-point property. This alone answers none of the
questions, but deciding whether its group operations are continuous would answer one. Neither argument
has been formalised.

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
  non-bihomogeneous compact metrizable space. Its verification here is
  outstanding. The compact Hausdorff version is answered by a split torus. An open entry does not assert a gap in the literature.

## How to check the index

In [the index](obstructions.json) a question specifies its catalogue
identifier, the study problem page and a pattern in study order.
The [further questions](refinements.json) use the same patterns and
deletion witnesses, all on a single page. A
question mark leaves the corresponding property free. The entries of
`deletions` follow the specified positions in order. A binary word
points to a full example in the [certificate](../../content/certificates/homeomorphism-groups/witnesses.json).
Seven deletions use recipes directly because only the shorter list is
needed. They rest on the solutions of TBE-OP-11524, 11527 and 11557. These recipes have no bearing on the
count of complete profiles.
The test in [test_sparse_study_data.py](../../tests/test_sparse_study_data.py)
checks all 468 deletions, the match with the problem pages, the catalogue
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

* candidates `ff173786a835a6ef94702b70b1b0f3043eadf7208f4fa62e666091799e0b9687`
* complete witnesses `3b0b519fae9ad854a72bfbacc4a6e29a835a9a1cb55000f2187f86634ce46fcc`

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The update for version 0.23.0 was written by Codex under the direction of Deklan Webster.
The refinement after TBE-OP-11560 was written by Codex under the direction of Deklan Webster.
The refresh for version 0.26.0 and the later witness and refinement update were written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The refinement after products with recognisable fibres was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The section on named spaces for the solved questions was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
