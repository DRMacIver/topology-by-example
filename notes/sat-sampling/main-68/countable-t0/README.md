# Countable T₀ spaces on the 68 main properties

This experiment uses the [main-property audit](../README.md) with two signs
fixed. The empty space and finite T₀ spaces are included. At `2d0effc9b`
the unconditional theory admits 22,146 different main rows. The original
16 December DIMACS file gives 22,999 with the same restrictions. Its
11,175,899 total was for all spaces. The main list now uses injective paths
in the two former arc coordinates.

## One obstruction

Exactly 4,601 of the 22,146 rows require a metacompact, limit point compact
space that fails compactness. All are impossible. The argument factors
through two results.

* [A countable submetacompact T₀ space is a D-space](../../../../content/theorems/countable-t0-submetacompact-implies-van-douwen-d-space.md).
  Each singleton closure is compact, hence contains a closed point.
  Given a neighbourhood assignment, enumerate the space and choose a
  closed point below each term unless that closed point is already covered.
  Each selected neighbourhood meets only finitely many selected points.
* [A limit point compact D-space is compact](../../../../content/theorems/van-douwen-d-space-limit-point-compact-implies-compact.md).
  Choose neighbourhoods from the cover. The closed discrete kernel must
  be finite.

The second implication uses no separation or cardinality assumption.
Adding both implications at `971f7a664` leaves 17,545 rows. Their difference
from the original projection is exactly the obstruction above. The count is
a SAT calculation on Lean-checked inputs.

## Constructions

* The [finite support extension](../../../../content/theorems/finite-support-extension-discrete.md)
  of the discrete naturals is countable, semiregular, Alexandrov and T₀.
  It is ultraconnected and anticompact but infinite, so metacompactness
  would contradict the obstruction above. This single space fills both
  initial pair gaps, with failure of metacompactness and of countable
  metacompactness.
* In the [binary prefix tree](../../../../content/spaces/binary-prefix/index.md),
  branching makes the basic cones regular open. The tree is locally
  connected and meagre with no isolated points. Before adding it the
  conjunction of local connectedness, semiregularity and failure of
  scatteredness occurred in 2,967 candidates. Realising this triple
  alone does not settle all those rows.
* The product of the [rigid tree layer](../../../../content/spaces/rigid-tree-layer/index.md)
  and [Appert space](../../../../content/spaces/appert-space/index.md)
  is a meagre regular anticompact space which fails extreme disconnectedness.
  The first factor gives meagreness and the second gives the failure of
  extreme disconnectedness. This completes the regular part of the search.
* The [Khalimsky fan](../../../../content/spaces/khalimsky-fan/index.md)
  has a [regular open basis](../../../../content/spaces/khalimsky-fan/semiregular.md)
  and [no compact neighbourhood of the apex](../../../../content/spaces/khalimsky-fan/weakly-locally-compact.md).
  Its partial profile removed twelve minimal triple gaps from the search
  without increasing the number of complete rows.

## Coverage at `b885b5d1d`

Run `uv run tools/countable_t0.py` at the repository root. The inventory
`work/countable-t0/rows.csv` gives the 68 signs of every surviving row.
A blank recipe means no complete witness was found. The recipe leaves
can include unconditional existence theorems identified by problem ID.
The file `work/countable-t0/gaps.csv` ranks minimal unwitnessed conjunctions
of up to three signs by the number of unresolved rows containing them.

| Stage | Distinct complete rows witnessed |
| --- | ---: |
| Original pair-audit pool at `2d0effc9b` | 307 |
| Updated pool before search | 310 |
| Bounded study closure, unary operations and selected products | 705 |
| Finite sums | 3,572 |
| Open and closed extensions of the selected sums | 3,694 |

All 307 original rows remain witnessed. Of 21,839 originally unwitnessed
rows, the implications exclude 4,601 and the search supplies 3,387 more
witnesses. This leaves **13,851** unresolved. The distinction matters for
measuring progress. An example obtained by a recipe may have been
constructible from the original library all along.

| Restriction | Candidates | Witnessed |
| --- | ---: | ---: |
| Regular | 24 | 24 |
| Metrizable | 9 | 9 |
| Hausdorff | 450 | 121 |
| T₁ | 3,394 | 677 |
| Connected | 6,103 | 457 |
| Disconnected | 11,442 | 3,237 |

These restrictions overlap. Finite sums account for most of the gain
and cannot by themselves solve the connected cases.

## Initial candidates at `b885b5d1d`

All consistent pairs have witnesses in this pool. There are 605 minimal
triple gaps hitting 9,785 unresolved rows between them. The following
questions all assume countability and T₀. Counts overlap.

| Question | Rows |
| --- | ---: |
| Does semiregularity together with local connectedness imply local path connectedness? | 2,276 |
| Must such a space be Fréchet–Urysohn? | 1,976 |
| Must it be coherent? | 1,587 |
| Does semiregularity together with local compactness imply first countability? | 1,158 |
| Does local connectedness together with scatteredness imply local path connectedness? | 1,146 |

The first question cannot be refuted by an Alexandrov space, since
least open neighbourhoods are path connected. The binary tree and the
Khalimsky fan both have local paths. For the fourth question the fan
fails even weak local compactness. First countability, second countability
and a σ-locally finite base are equivalent here, so the three equal counts
for this question in the gap file describe the same rows. These are search
leads only. Their literature status has not been checked.

## Finite faces at `7c4a1f3f7`

The [ultrafilter space of finite faces](../../../../content/spaces/ultrafilter-faces/index.md)
answers the first, second and fifth questions negatively. The vertices
detect regular openness and the two-element faces force connectedness
in each basic neighbourhood. The added point lies in the closure of the
faces but is inaccessible by sequences of faces. Thus the space fails
sequentiality and hence the Fréchet–Urysohn property. The faces have
clopen inverse image under every path, so the space is connected but
fails path connectedness and therefore local path connectedness.
Choosing a face of least size in any subspace containing one proves
scatteredness.

All 68 signs follow from the nine recorded properties. Running the same
search gave 311 complete rows initially, 708 after bounded closure and
partners, 3,631 after sums and **3,754** after extensions. All previous
witnessed rows remain covered. Each of the 60 additional rows has a
recipe using the new space. Three are connected. Of the 2,276 candidates
containing the highest-ranked triple, 13 now have complete witnesses,
including one connected example.

This leaves 13,791 of 17,545 rows unresolved. Four minimal triple gaps
disappeared, corresponding to the three questions above and the failure
of sequentiality with semiregularity and local connectedness. The 601
remaining gaps cover 8,522 unresolved rows. The largest asks for a
locally connected semiregular space failing coherence (1,587 candidates).

## Method and scope

The [script](../../../../tools/countable_t0.py) uses the unconditional
pair-audit theory, including catalogue exclusions and the unconditional
consequences of splitting on CH. SAT blocks each distinct assignment
on the 68 main variables, existentially quantifying the others. The
witness pool starts with named spaces, proved existence statements and
unconditional study recipes. The study search takes two balanced rounds
from named countable T₀ spaces, capped at 5,000 retained profiles. The
initial run evaluated 29,869 constructions in these rounds and the
finite faces run evaluated 29,950. The extra
unary and product searches also use unnamed witnesses.

For finite sums of nonempty spaces the connectedness signs are negative.
Negating the second-category coordinate turns its disjunction into a
conjunction. For the remaining signs require each summand to establish
all requested positives, then cover the negatives with summands that
establish them. This tests arbitrarily long finite sums over the selected
pool without enumerating their parenthesisations. The actual evidence
comes from replaying each chosen recipe with the pair-audit evaluator,
taking SAT consequences at every step and checking all 68 signs. Neither
the search nor the gap counts certify exhaustion of the constructions.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
