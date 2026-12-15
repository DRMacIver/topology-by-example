/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardSpokes
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CorePowerTransfers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two sequential fans of size continuum and the real cofinite fan

The two descriptions of the sequential fan give the same spokes, indexed by
reals or by sequences of natural numbers. For the real cofinite fan, the roles
of the two real coordinates distinguish spokes from points within a spoke.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace LargeFans

/-- The real-indexed sequential fan. -/
def real : Spokes ContinuumSequentialFan ℕ where
  vertex := ContinuumSequentialFan.pt
  pt := ContinuumSequentialFan.leaf
  ne := by intro _ _; simp
  inj := by intro _ _ _ _ h; simpa using h
  cases x := by cases x <;> simp
  isOpen_iff := by
    intro U
    constructor
    · intro ho hv r
      obtain ⟨f, hf⟩ := ho hv
      exact (finite_Iio (f r)).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn (hf r n h)
    intro h hv
    choose f hf using fun r ↦ (h hv r).bddAbove
    refine ⟨fun r ↦ f r + 1, fun r n hn ↦ ?_⟩
    by_contra h'
    exact Nat.not_le_of_gt hn (hf r h')

open CoreProductTransfers.ContinuumSequentialFan in
/-- The sequential fan indexed by sequences of natural numbers. -/
def seq : Spokes CoreProductTransfers.ContinuumSequentialFan ℕ := by
  let e : ℝ ≃ (ℕ → ℕ) := Classical.choice (Cardinal.eq.mp (by
    rw [mk_real, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]))
  refine ⟨vertex, fun r ↦ pt (e r), fun _ _ ↦ pt_ne_vertex _ _, ?_, ?_, ?_⟩
  · intro r n s m h
    exact ⟨e.injective (pt_inj.mp h).1, (pt_inj.mp h).2⟩
  · rintro (_ | ⟨f, n⟩)
    · exact Or.inl rfl
    exact Or.inr ⟨e.symm f, n, by rw [e.apply_symm_apply]; rfl⟩
  intro U
  rw [isOpen_iff]
  refine ⟨fun ho hv r ↦ ho hv (e r), fun ho hv f ↦ ?_⟩
  simpa using ho hv (e.symm f)

open CorePowerTransfers.RealCofiniteFan in
/-- The cofinite fan indexed by reals. -/
def cofinite : Spokes CorePowerTransfers.RealCofiniteFan ℝ where
  vertex := vertex
  pt r a := pt a r
  ne := by intro _ _; simp
  inj := fun h ↦ (CorePowerTransfers.RealCofiniteFan.pt.inj h).symm
  cases x := by
    cases x with
    | vertex => exact Or.inl rfl
    | pt x y => exact Or.inr ⟨y, x, rfl⟩
  isOpen_iff := Iff.rfl

theorem real_character : character ContinuumSequentialFan = dominatingReal :=
  real.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem real_cellularity : 𝔠 ≤ cellularity ContinuumSequentialFan := real.cellularity_lower

theorem real_extent : 𝔠 ≤ extent ContinuumSequentialFan := real.extent_lower

theorem real_piCharacter : piCharacter ContinuumSequentialFan ≤ ℵ₀ :=
  real.piCharacter_bound

theorem real_pseudocharacter : pseudocharacter ContinuumSequentialFan = ℵ₀ :=
  real.pseudocharacter_eq.trans mk_nat

theorem real_tightness : tightness ContinuumSequentialFan ≤ ℵ₀ := real.tightness_bound

/-- The continuum fan has the Hausdorff separation of the spoke construction. -/
instance : T2Space CoreProductTransfers.ContinuumSequentialFan := seq.t2

theorem seq_character : character CoreProductTransfers.ContinuumSequentialFan = dominatingReal :=
  seq.character_eq (mk_nat.trans_le aleph0_le_continuum)

theorem seq_cellularity :
    𝔠 ≤ cellularity CoreProductTransfers.ContinuumSequentialFan := seq.cellularity_lower

theorem seq_extent : 𝔠 ≤ extent CoreProductTransfers.ContinuumSequentialFan := seq.extent_lower

theorem seq_piCharacter : piCharacter CoreProductTransfers.ContinuumSequentialFan ≤ ℵ₀ :=
  seq.piCharacter_bound

theorem cofinite_character : character CorePowerTransfers.RealCofiniteFan = dominatingReal :=
  cofinite.character_eq (mk_real.le)

theorem cofinite_cellularity :
    𝔠 ≤ cellularity CorePowerTransfers.RealCofiniteFan := cofinite.cellularity_lower

theorem cofinite_extent : 𝔠 ≤ extent CorePowerTransfers.RealCofiniteFan := cofinite.extent_lower

theorem cofinite_piCharacter : piCharacter CorePowerTransfers.RealCofiniteFan ≤ ℵ₀ :=
  cofinite.piCharacter_bound

theorem cofinite_pseudocharacter : pseudocharacter CorePowerTransfers.RealCofiniteFan = 𝔠 :=
  cofinite.pseudocharacter_eq.trans mk_real

assert_standard_axioms real_character
assert_standard_axioms seq_character
assert_standard_axioms cofinite_character

end LargeFans

end TopologyByExample.Cardinals.Standard
