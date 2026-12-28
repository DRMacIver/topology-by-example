/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchCondensation

/-!
# Stability at countable weight and at the size of the alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open Cardinals

/-- Every Hausdorff continuous image with a lighter Hausdorff topology
of weight at most κ has a network of size at most κ. -/
def Stable (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] (f : X → Y),
    Continuous f → Function.Surjective f → Light Y κ → networkWeight Y ≤ κ

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{0}}

theorem small_image [LindelofSpace X] [PSpace X] [FirstCountableTopology Y] [T1Space Y]
    {f : X → Y} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨S, hs, ht⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
    (fun y ↦ f ⁻¹' {y}) (PSpace.isOpen_fiber hf) (fun x _ ↦ mem_iUnion.mpr ⟨f x, rfl⟩)
  apply hs.mono
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact (show f x = y from he).symm ▸ hy

theorem omega_stable (X : Type) [TopologicalSpace X] [LindelofSpace X] [PSpace X] :
    Stable X ℵ₀ := by
  rintro Y _ _ f hf hs ⟨Z, _, g, _, hg, hb, hw⟩
  have : SecondCountableTopology Z := weight_eq_aleph0_iff.mp
    (le_antisymm hw (aleph0_le_weight Z))
  have h := small_image (hg.comp hf)
  rw [(hb.2.comp hs).range_eq] at h
  have := countable_univ_iff.mp h
  exact (networkWeight_le_card _).trans (max_le le_rfl
    ((mk_le_of_injective hb.1).trans mk_le_aleph0))

theorem small_stable (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ) : Stable X κ :=
  fun _ _ _ _ _ hs _ ↦ (networkWeight_le_card _).trans
    (max_le hk ((mk_le_of_surjective hs).trans hx))

variable {I : Type} [Infinite I] {B : Set (ℕ → I)}

theorem stable_iff (hk : #I ≤ κ) : Stable (Space B) κ ↔ #B ≤ κ := by
  constructor
  · intro h
    obtain ⟨Y, t, f, hY, hf, hb, hw⟩ := light B
    have hn := h _ id continuous_id (Function.surjective_id)
      ⟨Y, t, f, hY, hf, hb, hw.trans hk⟩
    exact (le_max_right _ _).trans ((network B).symm.trans_le hn)
  exact fun h ↦ small_stable ((aleph0_le_mk _).trans hk) ((size B).trans_le (max_le hk h))

/-- The same Lindelöf Boolean P-group fails at the size of the
alphabet for every branch family witnessing the strict inequality. -/
theorem obstruction (h : Thin B) (hl : #I < #B) :
    LindelofSpace (Space B) ∧ Stable (Space B) ℵ₀ ∧ Light (Space B) #I ∧
      #I < networkWeight (Space B) := by
  have := lindelof_iff.mpr h
  exact ⟨this, omega_stable _, light B, hl.trans_le
    ((le_max_right _ _).trans_eq (network B).symm)⟩

end TopologyByExample.ThinBranch
