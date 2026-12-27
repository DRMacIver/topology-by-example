/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Basic homogeneity

A space is basically homogeneous if it admits a basis of open sets
which are images of one another by self-homeomorphisms. Equivalently,
the inverse images of a single open set under all self-homeomorphisms
form a basis. The latter criterion also works in any fixed homeomorphic
model and gives permanence under finite products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.Banach

/-- A topological basis transitive under ambient homeomorphisms. -/
def BasicallyHomogeneous (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ U ∈ B, ∀ V ∈ B, ∃ e : X ≃ₜ X, e '' U = V

namespace BasicallyHomogeneous

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- It suffices to compare nonempty basis elements. -/
theorem iff_nonempty :
    BasicallyHomogeneous X ↔
      ∃ B : Set (Set X), IsTopologicalBasis B ∧
        ∀ U ∈ B, ∀ V ∈ B, U.Nonempty → V.Nonempty → ∃ e : X ≃ₜ X, e '' U = V := by
  constructor
  · rintro ⟨B, hb, he⟩
    exact ⟨B, hb, fun U hu V hv _ _ ↦ he U hu V hv⟩
  rintro ⟨B, hb, he⟩
  exact ⟨B \ {∅}, hb.sdiff_empty, fun U hu V hv ↦
    he U hu.1 V hv.1 (ne_empty_iff_nonempty.mp hu.2) (ne_empty_iff_nonempty.mp hv.2)⟩

/-- A single open set in a fixed model suffices if its pullbacks
refine all neighbourhoods at all points. -/
theorem of_open {U : Set Y} (hU : IsOpen U)
    (h : ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ e : X ≃ₜ Y, e x ∈ U ∧ e ⁻¹' U ⊆ W) : BasicallyHomogeneous X := by
  refine ⟨range (fun e : X ≃ₜ Y ↦ e ⁻¹' U), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x W hx hW ↦ ?_
    · rintro _ ⟨e, rfl⟩
      exact hU.preimage e.continuous
    obtain ⟨e, he⟩ := h x W hW hx
    exact ⟨_, ⟨e, rfl⟩, he⟩
  rintro _ ⟨e, rfl⟩ _ ⟨f, rfl⟩
  refine ⟨e.trans f.symm, ?_⟩
  change (f.symm ∘ e) '' (e ⁻¹' U) = f ⁻¹' U
  rw [image_comp, e.image_preimage, f.symm.image_eq_preimage_symm, Homeomorph.symm_symm]

/-- One open set and all its images already give a basis. -/
theorem exists_open (h : BasicallyHomogeneous X) :
    ∃ U : Set X, IsOpen U ∧ ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ e : X ≃ₜ X, e x ∈ U ∧ e ⁻¹' U ⊆ W := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨∅, isOpen_empty, fun x ↦ isEmptyElim x⟩
  | inr hne =>
    obtain ⟨x⟩ := hne
    obtain ⟨B, hb, he⟩ := h
    obtain ⟨U, hu, _⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    refine ⟨U, hb.isOpen hu, fun y W hW hy ↦ ?_⟩
    obtain ⟨V, hv, hyv, hsub⟩ := hb.exists_subset_of_mem_open hy hW
    obtain ⟨e, he⟩ := he V hv U hu
    exact ⟨e, he ▸ mem_image_of_mem _ hyv, by rw [← he, e.preimage_image]; exact hsub⟩

/-- Basic homogeneity transfers along homeomorphisms. -/
theorem of_homeomorph (h : BasicallyHomogeneous X) (e : X ≃ₜ Y) : BasicallyHomogeneous Y := by
  obtain ⟨U, hU, hb⟩ := h.exists_open
  refine of_open hU fun y W hW hy ↦ ?_
  obtain ⟨f, hf, hsub⟩ := hb (e.symm y) _ (hW.preimage e.continuous)
    (show e (e.symm y) ∈ W by rwa [e.apply_symm_apply])
  refine ⟨e.symm.trans f, hf, fun z hz ↦ ?_⟩
  have hz' : e (e.symm z) ∈ W := hsub (show f (e.symm z) ∈ U from hz)
  rwa [e.apply_symm_apply] at hz'

/-- Basic homogeneity is preserved by finite products. -/
theorem pi {ι : Type*} [Finite ι] {E : ι → Type*} [∀ i, TopologicalSpace (E i)]
    (h : ∀ i, BasicallyHomogeneous (E i)) : BasicallyHomogeneous (∀ i, E i) := by
  choose U hU hb using fun i ↦ (h i).exists_open
  refine of_open (isOpen_set_pi (finite_univ : (univ : Set ι).Finite)
    (s := U) (fun i _ ↦ hU i)) fun x W hW hx ↦ ?_
  obtain ⟨V, hV, hsub⟩ := isOpen_pi_iff'.mp hW x hx
  choose e he ht using fun i ↦ hb i (x i) (V i) (hV i).1 (hV i).2
  exact ⟨Homeomorph.piCongrRight e, fun i _ ↦ he i,
    fun y hy ↦ hsub fun i hi ↦ ht i (hy i hi)⟩

/-- Binary products preserve basic homogeneity. -/
theorem prod (hX : BasicallyHomogeneous X) (hY : BasicallyHomogeneous Y) :
    BasicallyHomogeneous (X × Y) := by
  obtain ⟨U, hU, hb⟩ := hX.exists_open
  obtain ⟨V, hV, hc⟩ := hY.exists_open
  refine of_open (hU.prod hV) fun z W hW hz ↦ ?_
  obtain ⟨s, t, hs, ht, hzs, hzt, hsub⟩ := isOpen_prod_iff.mp hW z.1 z.2 hz
  obtain ⟨e, he, hse⟩ := hb z.1 s hs hzs
  obtain ⟨f, hf, htf⟩ := hc z.2 t ht hzt
  exact ⟨e.prodCongr f, ⟨he, hf⟩, fun _ hw ↦ hsub ⟨hse hw.1, htf hw.2⟩⟩

end BasicallyHomogeneous

end TopologyByExample.Banach
