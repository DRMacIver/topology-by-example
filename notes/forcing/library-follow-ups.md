# What the overhaul of the forcing library left open

The overhaul of December 2026 changed most directories of `lean/TopologyByExample/Forcing`. This is the part which it did not
reach. Nothing here is an error in a theorem: these are arguments which are stated more than once, or files in the wrong
place. Search for a name before you use this list, since other work may have changed it.

## Random forcing

- `FSRandom/` has five files of 1,400 to 2,100 lines (`Exhaust`, `TreeSpec`, `Real`, `Spec`, `Cichon`), and other parts of
  the library import it for general lemmas. Move these lemmas to the basic modules first. Then put the measure of trees
  into one module.
- Posets which are still made by hand, although they are cases of `ForcingPoset.ofInclusion`, `ofExtension` or `ofRelation`
  (`Poset/Inclusion`): in `CreatureQSet`, `PartitionForcing`, `PartitionLocalization`, `RandomGuess/CodePoset`,
  `TrivialGluing/RandomTrees`, `CoherentTree/Poset`, `OstaszewskiPreservation/{Antichain, Discrete}`,
  `PowerCollapse/Collapse` and `Boolean/Joint/Cone`.
- `Examples/{LargeMAModel, RandomAndLargeMA}` belong in the directories of their subjects.

## Definability

- The forcing relation is written as a formula three times: `ZFFormula.forcesF` (`Forces/Formula`),
  `DefinablePred.uniformForces` (`Iteration/UniformForces`) and `uniformForces` in `Cichon/Ambient/Formula`. Keep the first
  and derive the others from it.
- The selectors of `Definability/Choice` should be one theorem with one, two or three parameters.
- `FormulaMeta/` repeats lemmas of `Definability/`: `d0_ball_pair`, `d0_bex_eq_pair`, `pureFormula_toUniform`,
  `u_isCountableIn`, `u_isFiniteIn`, `d0_isInjection` and `pf_hasInjectionIn` are `PureDelta0.ball_pair_mem`,
  `PureDelta0.bex_pair`, `Uniform.of_pure`, `uniform_countable`, `uniform_finite`, `PureDelta0.isInjection` and
  `PureFormula.hasInjectionIn`.
- Some basic modules import modules about one construction. `Sequence/Append` and `Sequence/Finite` import `Proper` and
  `Laver`, and `Sequence/Binary` imports `Random`. Move the lemmas down.
- `tvdef` (`Precaliber/Toolkit`, used in about 70 files) does the work of `zfdef` and also allows variables for natural
  numbers. One tactic should do both.
- `zfdef` and `uform_auto` are used in about 1,900 files, and a change to them rebuilds most of the library. Collect the low
  edits and build once.

## Limits of countable support iterations

- Three limit arguments are still separate: `PartitionForcing/LabelFusion`, `AlphaModels/LevelLimit` and
  `SouslinFree/Countable/LimitFusion`. The last two adapt the same argument of Laver. Whether they can use
  `Iteration/LabelledFusion` has not been checked.

## Copies of one notion or lemma

| Copy | Shared name |
|---|---|
| `Hechler.sec` (`HechlerIteration/Ground`) | `sectionIn` (`Model/Sections`) |
| `Hechler.FS` (`HechlerIteration/Poset`) | `natSeqs` (`Sequence/NaturalNumbers`) |
| `extBin` (`HigherSouslin/Sequences`) | `snoc` (`Sequence/Append`) |
| `FSInA` (`Iteration/FiniteSupport/Frame`) | `fsRndTreeMem` (`FSRandom/TreeSpec`) |
| `FSBook.env'`, `Avoid.env`, `FSFrame.env`, `IndependentSplitting.stageEnv` | one of them |
| `CohenSymmetry.Small` (`CohenSymmetry/Bounds`) | `SmallIn` (`Cardinals/SmallSets`) |
| `FormulaMeta.IsDenseRel` (`FormulaMeta/HTheta`) | `CaptureMixed.DenseOn` (`Capture/Mixed/Bounds/Dense`) |
| `Hechler.two_sub`, `Hechler.omega_union` | `mem_omega_of_mem_zfNat`, `union_mem_omega` (`Model/Elements`) |
| `Hechler.mem_iff_apply` | `pair_mem_iff_eq_apply` (`Model/FunctionValues`) |
| `pair_apply` (`CompactnessFails/LongFamily`, `PowerCollapse/Sequences`) | `pair_apply_mem_of_isFunc` (`Model/FunctionValues`) |
| `CompactnessFails.ran_subset`, `apply_mem_ran` | `ran_subset_of_isFunc`, `apply_mem_ran_of_isFunc` |
| `definable3_apply` (`Iteration/FiniteSupport/Frame`) | `definable_value` (`Definability/Operations`) |
| `RandomPartition.exists_dom` | `exists_isFunc_of_mem_rndBinSeqs` (`Sequence/Nodes`) |
| `CohenSymmetry.meets_of_cofinal` | `IsGeneric.meets_of_refinements` (`Poset/Generic`) |
| `rnd_pureDelta0_domEq`, `rnd_pureDelta0_pairPairMem` | `pureDelta0_dom_eq`, `PureDelta0.tripleMem` |
| `TreePoset.subset_of_dom`, `IndependentSplitting.exists_finite_bound` | `subset_of_dom_subset`, `exists_aleph1In_above_finite` |
| `BinarySequence.finite_nat`, `empty_mem_zfNat_two` | `finite_zfNat`, `zero_mem_two` |
| `check_inj_pfa` (`LargeCardinals/UltrapowerSubsets`) | `check_injective` (`Names/CheckInjective`) |

## Longer shortenings

- `IsSigmaClosed` and `IsCountablyClosedIn` (`Preservation/Closed`) are two notions of a countably closed poset. Most
  theorems need only one.
- `CountablyClosed/Models` can take its models with a tower from `exists_ctm_nsv_ma_aleph1` and
  `exists_ctm_sigmaCentredNSVTower`.
- `IsCentring.isSigmaCentredIn` (`HechlerIteration/Centring`) follows from `isSigmaCentredIn_of_directed_stems`.
- `SmallPrecaliber/Sentence` and some files of `Sentences/` can be written with `zf_sentence`.
- `CompactnessFails/Ground.Base` can extend the general structure `CohenExtension` (`QSetIteration/Start`).
- `OpenColouring/NoTower` has 3,200 lines and should be divided by subject.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
