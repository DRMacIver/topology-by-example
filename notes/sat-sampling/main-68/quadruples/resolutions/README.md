# Witnesses for the three triples and the leading quadruple

All four [targets](../README.md) have ZFC examples. The ordinary
catalogue deduction on the four named spaces gives all the requested
signs. No additional set-theoretic assumption or open question is needed.

| Space | Properties witnessed together | Previously missing quadruples witnessed |
|---|---|---:|
| [Binary tree with countable deletions at the leaves](../../../../../content/spaces/binary-leaf-tree/index.md) | Locally arc connected, countable dispersion set, uncountable tightness | 641 |
| [Fence envelope of the diagonal sequence line](../../../../../content/spaces/fence-envelope-diagonal-sequence-line/index.md) | Locally relatively compact, strongly connected, fails countable metacompactness | 56 |
| [Hyperconnected extension of the telophase space](../../../../../content/spaces/hyperconnected-telophase/index.md) | Hyperconnected, locally injectively path connected, fails injective path connectedness | 41 |
| [Large Cantor cube times the indiscrete pair](../../../../../content/spaces/cantor-cube-two-to-c-times-indiscrete-pair/index.md) | Semiregular, ccc, nonseparable, fails functional Hausdorffness | 81 |

## The constructions

* The binary tree retains embedded arcs through common ancestors even
  after the topology is refined. A countable set of leaves is closed,
  but every leaf is approached by the other leaves. The same example
  [settles eight catalogue statements](../../../../../lean/TopologyByExample/OpenProblems/Solutions/BinaryLeafTree.lean)
  including TBE-OP-9957. Submetrizability matters for the two questions
  about radiality.
* The [fence envelope](../../../../../content/operators/fence-envelope.md)
  makes all continuous real functions constant. Its limit column is a
  closed copy of the input. Both local relative compactness and countable
  metacompactness pass in both directions.
* The telophase extension keeps any given path in the original space
  near the two copies of the endpoint, by diagonalising against the
  indices used by the path. An injective path joining the two would
  have to visit a point twice. Local paths here need only be continuous
  and injective. The question about local **embedded** arcs,
  TBE-OP-11082, remains separate.
* A [separable factor preserves the countable chain condition](../../../../../content/theorems/product-countable-chain-condition-separable.md).
  The indiscrete factor prevents continuous functions from separating
  the two points of a fibre. The product settles seven of the previous
  top 100, including numbers 1, 3, 4, 6 and 7. The new product rule
  also improves 60 existing construction profiles.

## Recount at `38cf2e68f`

The [witness list](witnesses.csv) covers all three triples and 828
previously unwitnessed quadruples. The last column is 1 if all immediate
subsets were already witnessed. The four new spaces account for 819 of
the quadruples. Nine further entries use previously recorded products or
constructions containing them. All 831 choices replay with the public
catalogue, pair-audit rules and solution evidence, without adding the
private separability lemma used in the search formula.

Use the [same restrictions, projection and recipe pool](../README.md)
for the new [search formula](search.cnf). There are 11,594 input profiles
and 9,294 distinct projections of these profiles. Replaying the
equivalence and signed consistency filters leaves 989 unresolved
catalogue combinations to test. The seven additional awards after
TBE-OP-9957 give profiles contained in the named tree's profile. Their
combinations were already witnessed before processing those awards, so
the formula and coverage counts agree before and after recording them.

| Quantity | Before | After |
|---|---:|---:|
| Allowed rows | 9,004,782 | 9,022,830 |
| Complete witnessed rows | 2,369 | 2,379 |
| Allowed triples | 359,101 | 359,101 |
| Unwitnessed triples | 3 | 0 |
| Allowed quadruples | 10,276,395 | 10,276,465 |
| Unwitnessed quadruples | 62,065 | 61,247 |
| Minimal quadruple gaps | 61,778 | 61,247 |
| Rows with every quadruple witnessed | 231,261 | 244,250 |

The old search implies the new formula. Releasing open-question filters
adds 18,048 rows. Of the 699 old minimal gaps now witnessed, the tree
accounts for 585. A further 129 of the 287 quadruples containing old
triple gaps have witnesses. The remaining 158 become minimal. Ten of
the 70 newly allowed quadruples lack witnesses. This gives
61,778 − 699 + 158 + 10 = 61,247 minimal gaps.

The [fresh uniform sample](sample.csv) uses the original variable order
and seed. The first gap has size four in 95 draws, five in four draws
and six in one draw. The sample saw 10,414 different quadruple gaps,
with a median of 158 per draw. Four of the first 10,000 complete
assignments had witnesses. The [new ranking](top-100.csv) counts all
allowed extensions of each quadruple, independently of the sample.
The former second-ranked gap now comes first. The missing condition
there is failure of complete regularity, which the indiscrete pair
does not supply.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
