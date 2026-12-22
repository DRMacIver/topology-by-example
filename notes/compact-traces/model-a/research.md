# Finite changes in the iterated random extension

The [subiteration proof](../forcing/random-iteration.md) suggests a way
to work directly with the tree names of the existing iteration. Organise
disjoint infinite columns of stages, one column for each pair (α,n).
Use the first occurrence of a one in the initial bits as the value
of the escaping function. The order of the stages in a column is immaterial.

At a single stage complement the bits of the random real. Carry all
subsequent tree names along by translating the conditions in each row.
Two labels can name the same tree. Relate conditions with equal domains
whose labels match under this translation, in both directions. This
relation can be defined as the union of the internal relations satisfying
the matching rules. Induction on the stage proves totality and preservation
of order. At a successor the two interpretations of a tree agree after
complementing its strings at the designated stage. This preserves inclusion,
pruning and all level counts. Related images of a fixed condition are
equivalent in the forcing preorder.

Each condition uses only countably many stages hereditarily. Close its
finite set of pairs under all pairs occurring in the countably many
conditions reading the associated tree names. A change away from those
stages relates the condition to itself. Choose the columns away from
the supports of the rule and bound the columns used by each branch bit
as in the [Cohen proof](../../../content/theorems/cohen-finite-tests.md).

For a fixed α the offers are then invariant under every individual
change at its reserved stages. Pad the offers at each input with a
dummy answer under conditions incompatible with all its offers. This
gives a predense relation. A dummy answer cannot occur in a filter
where all the inputs have offers.

Prove by induction at stage δ that below every condition a predense
invariant relation admits an answer k at an arbitrarily late input n
with the first k+1 designated bits below δ all zero. At a limit project
the relation down to a stage containing the given condition. Apply
induction, append a witnessing tail, then change any of the finitely
many remaining bits that are one. Such changes fix the given condition.
At a successor choose an input beyond the column of the last stage.
Use a cylinder of relative density over three quarters for the last
tree. Take as projected answers all bounds witnessing finite coverage
of three quarters of that cylinder, as in the proof of preservation of
unbounded families. This projection is invariant under earlier changes
because the last trees are transported unchanged. The two large portions
of the cylinder overlap in positive measure, giving a common extension.

The [symmetry theorem](../../../lean/TopologyByExample/Axioms/Independence/RandomSymmetry.lean)
checks the first step. For each countable family of ground-model conditions
it finds a common countable support. At any other stage it transports a
generic filter, exchanging the two first-bit tags and preserving every
other first-bit tag and every condition in the original family. The
[column construction](../../../lean/TopologyByExample/Forcing/RandomEscape/Columns.lean)
provides the support bounds needed simultaneously for the records and branch
bits. The induction on δ has not been checked in Lean.

## Checked conclusions

The [induction](../../../lean/TopologyByExample/Forcing/RandomEscape/Induction.lean)
applies to arbitrary invariant predense relations. Countable thinning
is used to prove predensity of the successor projection. Keeping every
finite witness in the projection is what lets the symmetry argument work.
The [extension theorem](../../../lean/TopologyByExample/Forcing/RandomEscape/Extension.lean)
then gives finite observation escape for every such random iteration.
The [joint model](../../../content/theorems/iterated-random-finite-tests.md)
retains all twelve assertions of the iterated random forcing theorem.

The [first-order certificate](../../../lean/TopologyByExample/Axioms/Independence/RandomEscape.lean)
uses a single conjunction of escape, cov(ℳ) > ℵ₁ and non(ℳ) > ℵ₁.
In the comparison model of MA(ℵ₁), both inequalities still hold but
the bounding number is too large for escape. The implication from
the joint hypothesis to the single-selection example and the absence
of Luzin sets is a separate Lean theorem.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
