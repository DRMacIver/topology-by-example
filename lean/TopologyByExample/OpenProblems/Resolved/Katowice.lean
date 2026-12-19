/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneRemainder
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Axiom Ω is false

Nonprincipal ultrafilters are precisely those extending the cofinite filter.
The Katowice theorem therefore refutes the common premise of the Nyikos questions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open PaperOmegaStar

namespace TopologyByExample.OpenProblems.Solutions.Katowice

local instance : Uncountable OrdinalCombinatorics.OmegaOne := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  simp

private theorem noOmega {X : Type} [Uncountable X] :
    ¬ Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder X) := by
  rintro ⟨e⟩
  have h : FreeUltrafilters X ≃ₜ
      BetaDiscreteRemainder X :=
    (Homeomorph.refl _).subtype fun u ↦ by
      change u ∈ freeUltrafilterSet _ ↔ ∀ x, u ≠ pure x
      rw [mem_freeUltrafilterSet_iff]
      simp [Set.mem_range, eq_comm]
  exact noCountableRemainder (h.trans e.symm)

/-- TBE-OP-0068. The two remainders cannot be homeomorphic. -/
theorem op0068 :
    ¬ SetTheoreticFlagship.SzymanskiOmegaStarHomeomorphicOmega1Star :=
  noOmega (X := TopologyByExample.OmegaOne)

/-- The common hypothesis of the Nyikos implications is impossible in ZFC. -/
theorem not_axiomOmega : ¬ Opit2Ch18To37.AxiomOmegaProp :=
  noOmega

/-- TBE-OP-1301. The two remainders cannot be homeomorphic. -/
theorem op1301 :
    BetaNatAndUltrafilters.AxiomOmegaImpliesExistsPPoint :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-2600. The two remainders cannot be homeomorphic. -/
theorem op2600 :
    Opit2Ch18To37.NyikosAxiomOmegaNegatesClub :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-3001. The two remainders cannot be homeomorphic. -/
theorem op3001 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesContinuumAlephTwo :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-3002. The two remainders cannot be homeomorphic. -/
theorem op3002 :
    Opit2Ch18To37.NyikosAxiomOmegaNegatesStick :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-3422. The two remainders cannot be homeomorphic. -/
theorem op3422 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesNoPPoints :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-3731. The two remainders cannot be homeomorphic. -/
theorem op3731 :
    BetaNatAndUltrafilters.AxiomOmegaImpliesNoOmega2Ovals :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4083. The two remainders cannot be homeomorphic. -/
theorem op4083 :
    BetaNatAndUltrafilters.AxiomOmegaImpliesDualOmega1Ovals :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4085. The two remainders cannot be homeomorphic. -/
theorem op4085 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesAlmostDisjointAlephOne :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4086. The two remainders cannot be homeomorphic. -/
theorem op4086 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesReapingAlephOne :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4087. The two remainders cannot be homeomorphic. -/
theorem op4087 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesUltrafilterAlephOne :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4270. The two remainders cannot be homeomorphic. -/
theorem op4270 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesIndependenceAlephOne :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4271. The two remainders cannot be homeomorphic. -/
theorem op4271 :
    Opit2Ch18To37.NyikosAxiomOmegaImpliesNonMeagreAlephOne :=
  fun h ↦ (not_axiomOmega h).elim

/-- TBE-OP-4621. The two remainders cannot be homeomorphic. -/
theorem op4621 :
    BetaNatAndUltrafilters.AxiomOmegaImpliesDisjointClopenFamilyMeetingUOmega1 :=
  fun h ↦ (not_axiomOmega h).elim

end TopologyByExample.OpenProblems.Solutions.Katowice
