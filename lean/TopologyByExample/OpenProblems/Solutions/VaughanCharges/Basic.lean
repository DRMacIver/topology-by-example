/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.ClopenBox
public import TopologyByExample.Spaces.VaughanLocalCountability

/-!
# Probability charges on the clopen sets of Vaughan's space

The space consists of finitely additive probability charges carried by some
compact clopen initial part of Vaughan's space. Each such supporting condition
defines a compact face, and their increasing union is convex.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- The product of real coordinate spaces indexed by clopen sets. -/
abbrev Cube := Clopens VaughanSpace → ℝ

/-- A probability charge on the clopen algebra. -/
def IsProbability (f : Cube) : Prop :=
  (∀ A, f A ∈ Icc 0 1) ∧ f ⊤ = 1 ∧
    ∀ ⦃A B : Clopens VaughanSpace⦄, Disjoint A B → f (A ⊔ B) = f A + f B

/-- The compact clopen initial part of Vaughan's space through rank `α`. -/
def cut (α : OmegaOne) : Clopens VaughanSpace :=
  ⟨{x | VaughanSpace.rank x ≤ α},
    (VaughanSpace.isCompact_setOf_rank_le α).isClosed, VaughanSpace.isOpen_setOf_rank_le α⟩

@[simp] theorem mem_cut (α : OmegaOne) (x : VaughanSpace) :
    x ∈ cut α ↔ VaughanSpace.rank x ≤ α := Iff.rfl

/-- The cuts are increasing with rank. -/
theorem cut_mono : Monotone cut :=
  fun α β h x hx ↦ (mem_cut β x).2 (((mem_cut α x).1 hx).trans h)

/-- Every cut is compact. -/
theorem isCompact_cut (α : OmegaOne) : IsCompact (cut α : Set VaughanSpace) :=
  VaughanSpace.isCompact_setOf_rank_le α

/-- Probability charges carried by a single cut. -/
def Face (α : OmegaOne) : Set Cube := {f | IsProbability f ∧ f (cut α) = 1}

/-- The union of all the compact faces. -/
def carrier : Set Cube := ⋃ α : OmegaOne, Face α

/-- The space of probability charges carried by a bounded initial part. -/
abbrev Space := carrier

/-- Every charge in the space satisfies the probability axioms. -/
theorem probability (f : Space) : IsProbability f.val :=
  (mem_iUnion.mp f.property).choose_spec.1

/-- Every charge in the space gives full mass to some cut. -/
theorem exists_cut_mass_one (f : Space) : ∃ α, f.val (cut α) = 1 :=
  ⟨_, (mem_iUnion.mp f.property).choose_spec.2⟩

/-- A charge splits into its parts inside and outside any clopen set. -/
theorem IsProbability.split {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A = f (A ⊓ C) + f (A ⊓ Cᶜ) := by
  have hd : Disjoint (A ⊓ C) (A ⊓ Cᶜ) :=
    disjoint_compl_right.mono inf_le_right inf_le_right
  simpa only [← inf_sup_left, sup_compl_eq_top, inf_top_eq] using hf.2.2 hd

/-- Complementary clopen sets have masses summing to one. -/
theorem IsProbability.compl {f : Cube} (hf : IsProbability f) (C : Clopens VaughanSpace) :
    f Cᶜ = 1 - f C := by
  have h := hf.split ⊤ C
  rw [hf.2.1, top_inf_eq, top_inf_eq] at h
  linarith

/-- Every probability charge is monotone on clopen sets. -/
theorem IsProbability.mono {f : Cube} (hf : IsProbability f) : Monotone f := by
  intro A B hAB
  have h := hf.split B A
  rw [inf_eq_right.mpr hAB] at h
  linarith [(hf.1 (B ⊓ Aᶜ)).1]

/-- Restricting a coordinate to a clopen set changes its mass by at most the mass omitted. -/
theorem IsProbability.sub_inf_le {f : Cube} (hf : IsProbability f) (A C : Clopens VaughanSpace) :
    f A - f (A ⊓ C) ≤ 1 - f C := by
  rw [hf.split A C, add_sub_cancel_left, ← hf.compl C]
  exact hf.mono inf_le_right

/-- For a probability charge, restricting to a full-mass clopen set preserves every value. -/
theorem IsProbability.eq_inf_of_mass_one {f : Cube} (hf : IsProbability f)
    (A C : Clopens VaughanSpace) (hC : f C = 1) : f A = f (A ⊓ C) := by
  have h := hf.sub_inf_le A C
  rw [hC, sub_self] at h
  exact le_antisymm (sub_nonpos.mp h) (hf.mono inf_le_left)

/-- A cut of full mass forces all larger cuts to have full mass. -/
theorem face_mono : Monotone Face := by
  intro α β hab f hf
  exact ⟨hf.1, le_antisymm (hf.1.1 _).2 (hf.2 ▸ hf.1.mono (cut_mono hab))⟩

/-- The probability equations and inequalities are closed conditions in the product. -/
theorem isClosed_probability : IsClosed {f : Cube | IsProbability f} := by
  have heq : {f : Cube | IsProbability f} =
      (⋂ A : Clopens VaughanSpace, (fun f : Cube ↦ f A) ⁻¹' Icc 0 1) ∩
        {f : Cube | f ⊤ = 1} ∩
        (⋂ A : Clopens VaughanSpace, ⋂ B : Clopens VaughanSpace, ⋂ _ : Disjoint A B,
          {f : Cube | f (A ⊔ B) = f A + f B}) := by
    ext f
    simp [IsProbability, and_assoc]
  rw [heq]
  exact ((isClosed_iInter fun A ↦ isClosed_Icc.preimage (continuous_apply A)).inter
    (isClosed_eq (continuous_apply ⊤) continuous_const)).inter
    (isClosed_iInter fun A ↦ isClosed_iInter fun B ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply (A ⊔ B)) ((continuous_apply A).add (continuous_apply B)))

/-- Each supported face is compact in the product topology. -/
theorem isCompact_face (α : OmegaOne) : IsCompact (Face α) := by
  have hC : IsCompact (Set.pi (univ : Set (Clopens VaughanSpace)) (fun _ ↦ Icc (0 : ℝ) 1)) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hC.of_isClosed_subset (isClosed_probability.inter
    (isClosed_eq (continuous_apply (cut α)) continuous_const)) ?_
  intro f hf
  exact fun A _ ↦ hf.1.1 A

/-- Each supported face is convex. -/
theorem convex_face (α : OmegaOne) : Convex ℝ (Face α) := by
  intro f hf g hg a b ha hb hab
  refine ⟨⟨fun A ↦ ?_, ?_, fun A B hd ↦ ?_⟩, ?_⟩
  · exact convex_Icc 0 1 (hf.1.1 A) (hg.1.1 A) ha hb hab
  · simpa [hf.1.2.1, hg.1.2.1] using hab
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hf.1.2.2 hd, hg.1.2.2 hd]
    ring
  · simpa [hf.2, hg.2] using hab

/-- The increasing union of the supported faces is convex. -/
theorem convex_carrier : Convex ℝ carrier := by
  intro f hf g hg a b ha hb hab
  obtain ⟨α, hf⟩ := mem_iUnion.mp hf
  obtain ⟨β, hg⟩ := mem_iUnion.mp hg
  exact mem_iUnion.mpr ⟨max α β,
    convex_face _ (face_mono (le_max_left _ _) hf) (face_mono (le_max_right _ _) hg) ha hb hab⟩

instance : LocallyPathConnectedSpace Space := convex_carrier.locallyPathConnectedSpace

end TopologyByExample.VaughanCharges
