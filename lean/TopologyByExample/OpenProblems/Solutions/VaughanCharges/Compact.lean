/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Basic

/-!
# First countability and ω-boundedness of the Vaughan charges

At a charge supported by a cut, convergence on the countably many clopens
inside that cut controls convergence on every clopen. For any countable
family of supported charges, the supporting ranks are bounded by one
countable ordinal, so the entire family has compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- Ambient clopen sets contained in the specified cut. -/
abbrev CutClopens (α : OmegaOne) := {A : Clopens VaughanSpace // A ≤ cut α}

private theorem countable_cutClopens (α : OmegaOne) : Countable (CutClopens α) := by
  let C : Set VaughanSpace := cut α
  let : Countable C := (VaughanSpace.countable_setOf_rank_le α).to_subtype
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cut α)
  let : Countable (Clopens C) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let t (A : CutClopens α) : Clopens C :=
    ⟨Subtype.val ⁻¹' (A.val : Set VaughanSpace), A.val.isClopen.preimage continuous_subtypeVal⟩
  refine (show Function.Injective t from ?_).countable
  intro A B h
  apply Subtype.ext
  apply SetLike.ext
  intro x
  constructor
  · intro hx
    have hxt : (⟨x, A.property hx⟩ : C) ∈ t A := hx
    exact (h ▸ hxt : (⟨x, A.property hx⟩ : C) ∈ t B)
  · intro hx
    have hxt : (⟨x, B.property hx⟩ : C) ∈ t B := hx
    exact (h.symm ▸ hxt : (⟨x, B.property hx⟩ : C) ∈ t A)

/-- The evaluation coordinates from clopens contained in a given cut. -/
def restrictCut (α : OmegaOne) (f : Space) (A : CutClopens α) : ℝ := f.val A.val

/-- The evaluations on a fixed collection of clopen sets are continuous. -/
theorem continuous_restrictCut (α : OmegaOne) : Continuous (restrictCut α) :=
  continuous_pi fun A ↦ (continuous_apply A.val).comp continuous_subtypeVal

private theorem nhds_eq_comap_restrictCut (f : Space) {α : OmegaOne}
    (hf : f.val (cut α) = 1) : 𝓝 f = comap (restrictCut α) (𝓝 (restrictCut α f)) := by
  apply le_antisymm ((continuous_restrictCut α).continuousAt.tendsto.le_comap)
  apply tendsto_id'.mp
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro A
  let l := comap (restrictCut α) (𝓝 (restrictCut α f))
  let A' : CutClopens α := ⟨A ⊓ cut α, inf_le_right⟩
  let C : CutClopens α := ⟨cut α, le_rfl⟩
  have hR : Tendsto (restrictCut α) l (𝓝 (restrictCut α f)) := tendsto_comap
  have hcoord (B : CutClopens α) :
      Tendsto (fun g : Space ↦ g.val B.val) l (𝓝 (f.val B.val)) := by
    change Tendsto ((fun r : CutClopens α → ℝ ↦ r B) ∘ restrictCut α) l
      (𝓝 (restrictCut α f B))
    exact (continuous_apply B).continuousAt.tendsto.comp hR
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have he₁ := Metric.tendsto_nhds.mp (hcoord A') (ε / 2) (half_pos hε)
  have he₂ := Metric.tendsto_nhds.mp (hcoord C) (ε / 2) (half_pos hε)
  filter_upwards [he₁, he₂] with g hg₁ hg₂
  have hgL := (probability g).mono (show A ⊓ cut α ≤ A from inf_le_left)
  have hgU := (probability g).sub_inf_le A (cut α)
  have hfA := (probability f).eq_inf_of_mass_one A (cut α) hf
  change dist (g.val (A ⊓ cut α)) (f.val (A ⊓ cut α)) < ε / 2 at hg₁
  change dist (g.val (cut α)) (f.val (cut α)) < ε / 2 at hg₂
  change dist (g.val A) (f.val A) < ε
  rw [Real.dist_eq, abs_lt] at hg₁ hg₂ ⊢
  rw [hf] at hg₂
  exact ⟨by linarith [hg₁.1], by linarith [hg₁.2, hg₂.1]⟩

instance : FirstCountableTopology Space := by
  constructor
  intro f
  obtain ⟨α, hf⟩ := exists_cut_mass_one f
  let : Countable (CutClopens α) := countable_cutClopens α
  rw [nhds_eq_comap_restrictCut f hf]
  infer_instance

/-- Every countable family of charges lies in the face of one cut. -/
theorem exists_face_of_countable (S : Set Space) (hS : S.Countable) :
    ∃ α, ∀ f ∈ S, f.val ∈ Face α := by
  choose β hβ using exists_cut_mass_one
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hS.image β)
  exact ⟨α, fun f hf ↦ face_mono (hα (mem_image_of_mem β hf)) ⟨probability f, hβ f⟩⟩

/-- The closure of any countable set of charges is compact. -/
theorem omegaBounded (S : Set Space) (hS : S.Countable) : IsCompact (closure S) := by
  obtain ⟨α, hα⟩ := exists_face_of_countable S hS
  have hface : Face α ⊆ carrier := subset_iUnion Face α
  have hc : IsCompact ((Subtype.val : Space → Cube) ⁻¹' Face α) :=
    IsInducing.subtypeVal.isCompact_iff.mpr (by
      rw [image_preimage_eq_of_subset]
      · exact isCompact_face α
      · rw [Subtype.range_coe]
        exact hface)
  exact hc.of_isClosed_subset isClosed_closure <| closure_minimal hα <|
    (hc.isClosed : IsClosed ((Subtype.val : Space → Cube) ⁻¹' Face α))

instance : CountablyCompactSpace Space := countablyCompactSpace_of_omegaBounded omegaBounded

end TopologyByExample.VaughanCharges
