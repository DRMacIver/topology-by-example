/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Orbit

/-!
# Splitting two branches of an orbit construction

Two distinct orbits with the same closure allow a split inside any
neighbourhood. The branches avoid one closed part of the orbit relation
even after any prescribed finite family of translations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

variable {G X : Type*} [Group G] [MulAction G X]

/-- Test both orders of every pair of translates against a relation. -/
def separated (F : Set G) (R : Set (X × X)) : Set (X × X) :=
  {p | ∀ a ∈ F, ∀ b ∈ F, (a • p.1, b • p.2) ∉ R ∧ (b • p.2, a • p.1) ∉ R}

private theorem separated_of_distinct {F : Set G} {R : Set (X × X)} (hsub : R ⊆ relation G X)
    {x y : X} (hn : y ∉ orbit G x) : (x, y) ∈ separated F R := by
  intro a _ b _
  have h : b • y ∉ orbit G (a • x) := by
    rw [← orbit_eq_iff, orbit_smul, orbit_smul]
    exact fun he ↦ hn (orbit_eq_iff.mp he)
  exact ⟨fun he ↦ h (hsub he), fun he ↦ h (mem_orbit_symm.mp (hsub he))⟩

variable [TopologicalSpace X] [ContinuousConstSMul G X]

theorem isOpen_separated {F : Set G} (hF : F.Finite) {R : Set (X × X)}
    (hR : IsClosed R) : IsOpen (separated F R) := by
  have he : separated F R =
      ⋂ a ∈ F, ⋂ b ∈ F, {p : X × X |
        (a • p.1, b • p.2) ∉ R ∧ (b • p.2, a • p.1) ∉ R} := by
    ext p
    simp only [separated, mem_ofPred_eq, mem_iInter]
  rw [he]
  refine hF.isOpen_biInter fun a _ ↦ hF.isOpen_biInter fun b _ ↦ ?_
  have h₁ : Continuous (fun p : X × X ↦ a • p.1) :=
    (continuous_const_smul a).comp continuous_fst
  have h₂ : Continuous (fun p : X × X ↦ b • p.2) :=
    (continuous_const_smul b).comp continuous_snd
  exact (hR.isOpen_compl.preimage (h₁.prodMk h₂)).inter
    (hR.isOpen_compl.preimage (h₂.prodMk h₁))

/-- Choose a translate of the first point in a prescribed open neighbourhood
which splits off from the first point for a finite system of tests. -/
theorem Pair.split (p : Pair G X) {U : Set X} (hu : U ∈ 𝓝 p.x)
    {F : Set G} (hF : F.Finite) {R : Set (X × X)} (hR : IsClosed R)
    (hsub : R ⊆ relation G X) :
    ∃ g : G, g • p.x ∈ interior U ∧ (p.x, g • p.x) ∈ separated F R := by
  obtain ⟨v, hv, a, ha⟩ := mem_closure_iff.mp p.left _ isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu)
  change a • p.y = v at ha
  subst v
  have hn : a • p.y ∉ orbit G p.x :=
    fun h ↦ p.apart (mem_orbit_trans (mem_orbit_smul _ _) h)
  let V := interior U ∩ (fun z ↦ (p.x, z)) ⁻¹' separated F R
  have ho : IsOpen V := isOpen_interior.inter
    ((isOpen_separated hF hR).preimage (continuous_const.prodMk continuous_id))
  have hm : a • p.y ∈ V := ⟨hv, separated_of_distinct hsub hn⟩
  obtain ⟨_, hw, g, rfl⟩ := mem_closure_iff.mp (p.smul_right a) V ho hm
  exact ⟨g, hw⟩

end TopologyByExample.GlimmEffros
