# Three results of Todorčević

The names refer to the statements in the project's literature plan. The
proofs below are independent reconstructions, with no claim that the
presentations agree with the original text. They use ZFC and live in
`TopologyByExample.TodorcevicPairs`.

## The pair of spaces (S30)

`Pair.lean` proves `exists_pair`. The named spaces are `Side false` and
`Side true`, each of cardinality aleph one. They carry Hausdorff
first-countable refinements of a single second-countable topology.
`Side.hereditarilySeparable` and `Side.hereditarilyLindelof` apply to
every finite power including the zeroth. The mixed `diagonal` is closed
and discrete of cardinality aleph one. There is no regularity assertion.

The refinement uses the existing T21 `OrderRefinement` and the coherent
functions on the countable ordinals. Compare functions at their first
difference on the common domain. Each uncountable set has ordinal pairs
in both orders, as an eventual common prefix at every level would define
a finite-to-one map from the countable ordinals to the natural numbers.
Pressing down gives the simultaneous form on finite arrays.

The focused build and five original-claim checks passed.

## Consecutive powers (S31)

`Threshold.lean` proves `Threshold.exists_space n` for every natural n.
The named `Threshold.Space n` is Hausdorff, zero-dimensional and of size
𝔟. In its nth power every weakly separated subspace has cardinality
strictly below 𝔟. Here `WeaklySeparated` uses open sets in the subspace and
forbids distinct points belonging to each other's assigned neighbourhoods.
In fact `Threshold.mutual_pair` establishes mutual membership directly for
any 𝔟-indexed family and any neighbourhood assignment. In the next power
`Threshold.diagonal n` is closed discrete of size 𝔟. Seven original-claim
checks passed with a clean focused build.

The combinatorial input `Scale.color_matrix` realises arbitrary matrices
of natural colours across two finite tuples on the bounding scale. The
oscillation method adapts the argument of Fontanella and Veličković,
*Oscillations and their applications in partition calculus*, §4
(2011, arXiv:1110.0614). The proof handles unequal splitting lengths in
each tuple. Equality classes of varying coordinates get a spare colour
when all n coordinates of a lower-power tuple have chosen one of n+1
sheets. Their tests agree in both directions. Using every sheet in the
larger power forces the diagonal to be discrete.

## The tower compactum (S34)

`Tower.lean` proves `Tower.exists_space`. The named `Tower.Space` is the
closed subspace `Tower.carrier` of the Cantor cube on the index type of
the existing ZFC tower of length 𝔱. It is compact, Hausdorff and
zero-dimensional. `Tower.ccc` is the project's pairwise-disjoint-family
form of the countable chain condition. `Tower.not_separable` rules out
every countable dense set and `Tower.cardinality` gives size exactly 𝔠.
The focused build and six original-claim checks passed.

If at least n+2 different membership patterns through the first k natural
numbers occur among tower members indexed by a support, the support needs
a common member in [n,k]. Each violation is witnessed on finitely many
coordinates. Every allowed support is bounded since its total intersection
is infinite. Two finite cylinders with identical sufficiently long prefix
data and a common high witness admit the union of their positive supports.
The resulting countable classification proves the chain condition. For
the upper bound, `two_pow_le_continuum_of_lt_towerNumber` gives 2^κ ≤ 𝔠
for κ < 𝔱 by splitting infinite sets along the branches of a binary tree.
For the lower bound use the existing facts that scattered ccc spaces are
separable and compact Hausdorff spaces of size below 𝔠 are scattered.

The density of the compactum is 𝔱. A dense family must meet the open
set determined by every positive coordinate. Consequently the bounds
on the supports in the family are cofinal in the regular cardinal 𝔱.
Each neighbourhood of the empty support contains all but finitely many
singletons, giving the same lower bound on pseudocharacter. For the
matching upper bounds, including character, take a base for the cube.

The three statements are formalised in `Spaces/TodorcevicPairs/`, in the
modules `Pair`, `Threshold` and `Tower`. The book locators in the plan
were not independently checked for these reconstructions.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
