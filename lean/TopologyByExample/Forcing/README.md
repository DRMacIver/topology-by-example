# The forcing library

This directory holds the forcing used for the consistency and independence results of the library: posets and their
extensions, iterations, Boolean completions, tools for definability, and the models. The arguments, plans and
inventories of models are in [`notes/forcing/`](../../../notes/forcing/).

## General theory

### `Iteration/`

- `FiniteSupport`, `CountableSupport`, `Support`, `Splice`: iterations with finite and with countable support, bounds
  on domains and supports, and splicing.
- `Capture`, `CaptureFamilies`: small subsets, and small families of subsets, of a ground set are read in an earlier
  extension. The size of the ground set does not matter.
- `Maximum`: the maximum principle.
- `CH`, `CHIso`, `CHRows`, `Continuum`, `PowerBounds`, `SmallFamilies`, `ValuationGraph`: the continuum hypothesis at
  the stages, and bounds on powers.
- `Mix*`, `Succ*`: mixing of conditions, functions and names, and the successor stages.

**For a countable support iteration of length $\omega_2$ over a model of the continuum hypothesis**, prove
`ProperIteration.CHStages`: the iterands are proper, the iteration has the $\aleph_2$-chain condition, and the
continuum hypothesis holds at every stage before the last. If each iterand satisfies the isomorphism condition for
elementary submodels, `AllPic.chStages` gives this; if they satisfy it at stationarily many heights, use
`LadderRows.PicAt.chStages`, and if the stages are isomorphic, `csIter_chStages`. Then the theorems in the namespace
`CHStages` compute the last model: `alephNatIn_eq`, `continuumEqAleph2In`, `not_existsBinarySouslinTreeIn`, and
`not_bounding`, `not_splitting` and the like for reals added cofinally often. They are in `ProperIteration/` and
`ProperModels/Reals`.

### `Boolean/`

Boolean completions coded in the ground model, truth values, and constructions composed from several forcings. The
[guide](../../../notes/forcing/boolean/README.md) describes how to use them, which parts the models use, and which
parts are general theory without a client.

- The files at the top level treat regular open sets, names, evaluation, truth values, chain conditions, projections,
  quotient ideals, recipes and histories of runs. `Trace` has the relations which read a set from a generic
  (`ForcingPoset.exists_readRelation`).
- `Elementary/` has countable elementary submodels, generics over them, their lifts to extensions, and reflection.
- `Reading/` has names of reals and of countable objects, and catalogues of all such names.
- `Algebra/`, `Embedding/`, `Factorization/` and `Quotient/` compare complete embeddings, quotients and two-step
  iterations. `Label/`, `Total/` and `Tower/` present iterations by labels with ground-coded comparison values.
- `Joint/`, `Marked/` and `Lottery/` decide several assertions about one generic, keep track of named objects, and
  combine finitely many forcings into one.
- `ChangeGround/` compares truth values over two ground models.

### `FormulaMeta/` and `InternalForms/`

Tactics which find first-order definitions, in the namespace `TopologyByExample.Forcing.FormulaMeta`. `pure_delta0`,
`pure_formula`, `uform_auto` and `zf_sentence` prove that a predicate is given by a bounded formula, a formula, a
uniform formula or a sentence. `elem_sep_mem`, `elem_witness` and `elem_unique_mem` find definable sets in elementary
submodels. The attributes `zf_formula` and `zf_term` register lemmas for them. `InternalForms/` has the forms inside a
model of several principles and cardinal characteristics.

### `Examples/`, `Bridge/`, `Constructible/` and the files `Layer*`

The basic posets with their models, the passage from internal statements to statements about spaces, the constructible
universe, and the ordinary theory of forcing over countable transitive models.

## The thirteen properties of a universe

- **`Universe/`** defines a profile, that is an assignment of truth values to the thirteen exact
  [properties](../../../notes/forcing/universe-properties.md) (`UniverseProfile` and `UniverseProfile.Holds`), and proves for many
  profiles that some countable transitive model has them.
- **`UniverseSpectrum/`** proves more. Each realised profile has a recipe which works over every ground with GCH and a
  binary Souslin tree. `Rows/Table` has the list `profiles` of all 101 realised profiles, and the theorem
  `UniverseProfile.realised_iff`, that a profile is realised if and only if it is in the list. `Spectrum/` states a
  profile as one closed sentence and combines the recipes into one Boolean forcing whose possible outcomes are exactly
  these profiles (`exists_spectrum_profiles`). `Joint/` does the same with joint requirements on further properties
  (`packed_spectrum`). `BorelSentence/` and `TreeSentences/` have the sentences for Borel's conjecture and for Souslin
  trees.

## Cichoń's maximum

`Cichon/` proves Cichoń's maximum without large cardinals, after
[Goldstern, Kellner, Mejía and Shelah](https://arxiv.org/abs/1906.06608). The entries of Cichoń's diagram other than
$\aleph_1$, $\mathrm{add}(\mathcal M)$ and $\mathrm{cof}(\mathcal M)$ can take any suitable values at the same time.

| Theorem | Module | Statement |
|---|---|---|
| `Cichon.maximum_nine` | [`Cichon/Ambient/Nine`](Cichon/Ambient/Nine.lean) | For a weakly increasing sequence of nine uncountable cardinals, of which the first eight are regular and the last satisfies $\kappa^{\aleph_0}=\kappa$, a ccc poset forces them to be $\mathrm{add}(\mathcal N)$, $\mathrm{cov}(\mathcal N)$, $\mathfrak b$, $\mathrm{non}(\mathcal M)$, $\mathrm{cov}(\mathcal M)$, $\mathfrak d$, $\mathrm{non}(\mathcal N)$, $\mathrm{cof}(\mathcal N)$ and $\mathfrak c$. |
| `Cichon.maximum_ambient`, `Reflection.maximum_ambient_joint` | [`Cichon/Ambient/Maximum`](Cichon/Ambient/Maximum.lean) | The same with the first eight cardinals arranged in four pairs. The second also gives the Boolean value and the sentence for the pattern of gaps. |
| `Cichon.diagram_independent` | [`Cichon/Reflection/Sentence`](Cichon/Reflection/Sentence.lean) | For each admissible pattern of equalities and strict inequalities, the sentence which describes it is neither provable nor refutable in ZFC. |
| `Cichon.cube` | [`Cichon/Alephs/Cube`](Cichon/Alephs/Cube.lean) | One generic extension of a model of CH contains, for each of the 512 patterns of strict gaps, an intermediate model with this pattern, and the models are ordered as the patterns. |
| `Cichon.Master.supports_iff` | [`Cichon/Alephs/Criterion`](Cichon/Alephs/Criterion.lean) | Which finite diagrams of values $\aleph_n$ occur in this way. |

The order of the argument is as follows.

1. `Preparation/`, `Iterands/`, `Bookkeeping/`, `Windows/`: a finite-support iteration which separates the left half
   of the diagram, with the names on which each coordinate depends.
2. `Thinning/`, `Maximum/`: complete subalgebras, closed under countable operations and under chosen bounds, which
   give all the entries their prescribed values.
3. `Families/`, `Localization/`, `MeagreOrder/`, `Category/`, `InternalCategory/`, `InternalNull/`: the relations
   between reals which describe the characteristics, in the universe and inside a model.
4. `Submodel/`, `Shift/`, `Collapse/`, `Renumber/`, `SmallChange/`, `Reflection/`, `Ambient/`: the passage from
   countable transitive models to the forcing relation over the universe.
5. `Alephs/`, `Easton/`, `Return/`: the cube of intermediate models, and its comparison with the 101 profiles.

`Diagram/`, `System/` and `Joint/` have the statements about diagrams of forcings which these steps share. The namespaces are not those of the directories: most of the last step is in `Forcing.Reflection`.

## Constructions of models

### `Capture/`

Models with an uncountable strong measure zero set and $\mathrm{cov}(\mathcal M)=\aleph_1<\mathfrak b$, by iterations
with countable supports in which a guide at each coordinate names a set of conditions from which the next one is
chosen. **Start from the comment in [`Capture.lean`](Capture.lean)**: it says how to build a new model, what to prove
about a new order (`CaptureWide.Guides`), and which theorems then give the final universe.

- `Frame/`: the protected set of reals, configurations of its points, Borel tests on them, names for tests, and the
  preparation.
- `Iteration/`: guided iterations, quotients and projections.
- `Localize/`: short lists of values for new bounded sequences.
- `Steps/`: fans of filters, positive cones and trees. `Steps/Wide/` has the choice between them at a coordinate and
  most of the main interface.
- `Signs/`: polynomials in signs, labels of names, and the preservation of a small splitting family.
- `Mixed/`: the second iteration, which adds antichains to all trees at once and leaves $2^{\aleph_1}$ large.
- `Models/`: the resulting universes. [lean.md](../../../notes/forcing/eight-models/lean.md) lists the theorems and
  matches the written arguments with modules.

The namespaces do not follow the directories. For example `CaptureWords` covers `Localize/Words` and `Iteration/Global`,
and most of the interface is in `CaptureWide`.

### The other directories

Each of the other directories is one construction or one preservation theorem, described in the comments at the top
of its files. The [README of the Lean library](../../README.md#fourteen-further-properties-of-a-universe) groups
those for the properties of a universe by subject. The table
[universe-theorems.yaml](../../../notes/forcing/universe-theorems.yaml) lists the theorems which realise values of
these properties, and `uv run python -m topology_by_example.universes table` prints the models.

Four directories are the finished part of a construction whose last theorem is still missing, and nothing else in
the library uses them so far. `GoodnessModels/`, `MeasuredTrees/` and `RandomAutomorphisms/` are continued in the
directories of the same names under `Wip/`. `JointFar/` has the posets for an iteration which would give
`HasJointIterands`, the hypothesis under which `FarRelationRows/JointRows` proves its rows. What is missing in each case
is in [universe-unfinished.md](../../../notes/forcing/universe-unfinished.md).

## Notes

- [design.md](../../../notes/forcing/design.md): the design of the forcing library.
- [set-theory-by-example.md](../../../notes/forcing/set-theory-by-example.md): the axioms and their models.
- [universe-properties.md](../../../notes/forcing/universe-properties.md): the properties of a universe, with
  [their combinations](../../../notes/forcing/universe-combinations.md) and
  [the implications between them](../../../notes/forcing/universe-implications.md).
- [discovery-engine.md](../../../notes/forcing/discovery-engine.md): how further combinations are searched for.
