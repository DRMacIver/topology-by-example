/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.OcaBridges
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Final
public import TopologyByExample.OpenProblems.Solutions.CompactCompletelyNormalFrontier
public import TopologyByExample.Theorems.CompactSequentiality

/-!
# Further consequences of `PFA`

Under `PFA` the Open Coloring Axiom holds (`SetTheory.oca_of_pfa`), so every autohomeomorphism of
`ℕ*` is trivial (`OcaTrivial.trivial_of_ocat`, De Bondt–Farah–Vignati). This settles one side of
several questions on `Aut(ℕ*)`:

* `Opit1SetTheoretic.StepransSomewhereTrivialImpliesAllTrivial` (TBE-OP-1261) holds;
* `BetaNatAndUltrafilters.TrivProperNormalSubgroupAut` (TBE-OP-0104) and
  `BetaNatAndUltrafilters.TrivIndexStrictlyBetweenOneAndTwoPowC` (TBE-OP-1305) fail.

Also, `PFA` with `𝔱 = 𝔠` gives `OCA` and the Moore–Mrówka property, which excludes a completely
normal compact space that is not sequentially compact (TBE-OP-4870).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.Consequences

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- Under `PFA` every autohomeomorphism of `ℕ*` is trivial. -/
theorem trivial_of_pfa (h : PFA) (g : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    IsTrivialBetaNatAutohomeo g :=
  OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g

/-- TBE-OP-1261 holds under `PFA`, since its conclusion does. -/
theorem op1261_of_pfa (h : PFA) : Opit1SetTheoretic.StepransSomewhereTrivialImpliesAllTrivial :=
  fun _ g => trivial_of_pfa h g

/-- Under `PFA`, `Triv` is not a proper normal subgroup of `Aut(ℕ*)`. -/
theorem not_op0104_of_pfa (h : PFA) : ¬ BetaNatAndUltrafilters.TrivProperNormalSubgroupAut :=
  fun ⟨⟨g, hg⟩, _⟩ => hg (trivial_of_pfa h g)

/-- Under `PFA`, the index of `Triv` in `Aut(ℕ*)` is `1`. -/
theorem not_op1305_of_pfa (h : PFA) :
    ¬ BetaNatAndUltrafilters.TrivIndexStrictlyBetweenOneAndTwoPowC := by
  rintro ⟨T, hT, -, h1, -⟩
  obtain ⟨f, g, hne⟩ := Cardinal.one_lt_iff_nontrivial.1 h1 |>.exists_pair_ne
  exact hne (Subtype.ext (hT f f.property g g.property (trivial_of_pfa h _)))

/-- Under `PFA` and `𝔱 = 𝔠`, there is no completely normal compact space that is not
sequentially compact (TBE-OP-4870). -/
theorem not_op4870_of_pfa_tower (h : PFA ∧ towerNumber = Cardinal.continuum) :
    ¬ FrontierMined.OtherPropsFrontier17T5AndCompactAndNotSeqCompact := by
  refine Conditional.OtherProperties.not_op4870_of_oca_and_mooreMrowka (oca_of_pfa h.1) ?_
  intro Y _ hc h2 hct
  exact CompactHausdorff.sequential_of_pfa_tower h.1 h.2

end TopologyByExample.OpenProblems.Solutions.PfaOca.Consequences
