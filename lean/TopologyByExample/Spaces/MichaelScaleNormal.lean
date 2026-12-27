/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleCore

/-!
# An obstruction to normality of products with a Michael modification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets

/-- In a normal product with a separable factor, a closed set in the second
factor is Gδ if its complement is the projection of a closed subset. -/
theorem gdelta_of_projection {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace X] [NormalSpace (X × Y)] {F : Set Y} {C : Set (X × Y)}
    (hf : IsClosed F) (hc : IsClosed C) (he : Prod.snd '' C = Fᶜ) : IsGδ F := by
  have hd : Disjoint (Prod.snd ⁻¹' F) C := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    have ht : z.2 ∈ Prod.snd '' C := ⟨z, hz', rfl⟩
    rw [he] at ht
    exact ht hz
  obtain ⟨U, V, ho, hv, hu, hw, hd⟩ := normal_separation
    (hf.preimage continuous_snd) hc hd
  obtain ⟨D, hD, hdense⟩ := exists_countable_dense X
  have := hD.to_subtype
  have h : F = ⋂ x : D, (fun y ↦ (x.val, y)) ⁻¹' U := by
    ext y
    rw [mem_iInter]
    refine ⟨fun hy x ↦ hu (show (x.val, y) ∈ Prod.snd ⁻¹' F from hy), fun hy ↦ ?_⟩
    by_contra hn
    obtain ⟨⟨x, y⟩, hz, rfl⟩ := (show y ∈ Prod.snd '' C from he.symm ▸ hn)
    have hs : IsOpen ((fun p ↦ (p, y)) ⁻¹' V) :=
      hv.preimage (continuous_id.prodMk continuous_const)
    obtain ⟨p, hp', hp⟩ := hdense.inter_open_nonempty _ hs ⟨x, hw hz⟩
    exact disjoint_left.mp hd (hy ⟨p, hp⟩) hp'
  rw [h]
  exact IsGδ.iInter_of_isOpen fun _ ↦ ho.preimage (continuous_const.prodMk continuous_id)

namespace Family

variable (A : Family)

/-- The closed relation with Baire space projects exactly onto the isolated codes. -/
theorem projection :
    ∃ C : Set ((ℕ → ℕ) × A.space), IsClosed C ∧ Prod.snd '' C = A.retainedᶜ := by
  let C := {z : (ℕ → ℕ) × A.space | Within z.1 (out z.2)}
  have hc : IsClosed C := closed_within (f := Prod.fst)
    (fun n k ↦ (isOpen_discrete (Set.Iic k)).preimage
      (show Continuous (fun z : (ℕ → ℕ) × A.space ↦ z.1 n) from
        (continuous_apply n).comp continuous_fst)) (continuous_out.comp continuous_snd)
  refine ⟨C, hc, subset_antisymm ?_ ?_⟩
  · rintro _ ⟨⟨x, p⟩, hp, rfl⟩ h
    exact Within.infinite hp (A.mem_retained.mp h)
  · intro p hp
    rcases MichaelModification.mem p with h | ⟨f, hf, he⟩
    · exact (hp (A.mem_retained.mpr h)).elim
    refine ⟨(f, p), ?_, rfl⟩
    change Within f (out p)
    rw [← he]
    exact within_rangeCode (A.increasing f hf) fun _ ↦ le_rfl

/-- An unbounded Michael family has nonnormal product with Baire space in ZFC. -/
theorem not_normal (hu : IsUnbounded A.members) :
    ¬NormalSpace ((ℕ → ℕ) × A.space) := by
  intro h
  obtain ⟨C, hc, he⟩ := A.projection
  exact hu (A.bounded_of_gdelta (gdelta_of_projection A.closed_retained hc he))

end Family

end TopologyByExample.MichaelScale
