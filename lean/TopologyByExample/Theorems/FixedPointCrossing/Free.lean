/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Disjoin
import TopologyByExample.Theorems.FixedPointAvoidance
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making a compact guide disjoint from its image

If the image of a guide meets the guide only outside a protected set,
small disjunction there leaves the protected set alone. The resulting
homeomorphism moves a whole neighbourhood of the guide off itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

variable {X : Type} [MetricSpace X] {C D O U : Set X} {f : X ≃ₜ X} {J K : Isotopy X}

/-- The isotopy is stationary off a compact subset of the patch. -/
def Supported (J : Isotopy X) (O : Set X) : Prop :=
  ∃ A, IsCompact A ∧ A ⊆ O ∧ J ∈ Isotopy.supportedIn A

theorem Supported.mono (h : Supported J U) (hs : U ⊆ O) : Supported J O := by
  obtain ⟨A, ha, hA, hJ⟩ := h
  exact ⟨A, ha, hA.trans hs, hJ⟩

theorem Supported.inverse (h : Supported J O) : Supported J.inverse O := by
  obtain ⟨A, ha, hA, hJ⟩ := h
  exact ⟨A, ha, hA, Isotopy.inverse_mem_supportedIn hJ⟩

theorem Supported.trans (h : Supported J O) (h' : Supported K O) : Supported (J.trans K) O := by
  obtain ⟨A, ha, hA, hJ⟩ := h
  obtain ⟨B, hb, hB, hK⟩ := h'
  exact ⟨A ∪ B, ha.union hb, union_subset hA hB, fun t x hx ↦
    (congrArg (K.map t) (hJ t _ fun hm ↦ hx (Or.inl hm))).trans
      (hK t _ fun hm ↦ hx (Or.inr hm))⟩

theorem Supported.fixed (h : Supported J O) {x} (hx : x ∉ O) : J.map 1 x = x := by
  obtain ⟨_, _, hA, hJ⟩ := h
  exact hJ 1 x fun hm ↦ hx (hA hm)

/-- Any motion inside a set disjoint from its image preserves the fixed points. -/
theorem preserves (h : J ∈ Isotopy.supportedIn U) (hd : Disjoint (f '' U) U) (x : X) :
    J.map 1 (f x) = x ↔ f x = x := by
  by_cases hx : x ∈ U
  · rw [h 1 _ (disjoint_left.mp hd (mem_image_of_mem _ hx))]
  have he := h 1 _ hx
  exact ⟨fun h' ↦ (J.map 1).injective (h'.trans he.symm), fun h' ↦ (congrArg (J.map 1) h').trans he⟩

/-- For the conjugation step all fixed points are already outside the patch. -/
theorem Supported.conjugate (h : Supported J O) (hf : ∀ x ∈ O, f x ≠ x) (x : X) :
    J.map 1 (f ((J.map 1).symm x)) = x ↔ f x = x := by
  constructor
  · intro hx
    have he : f ((J.map 1).symm x) = (J.map 1).symm x :=
      (J.map 1).injective (hx.trans ((J.map 1).apply_symm_apply x).symm)
    have ha : (J.map 1).symm x ∉ O := fun hs ↦ hf _ hs he
    rwa [← (h.fixed ha), (J.map 1).apply_symm_apply] at he
  intro hx
  have ha := h.fixed (x := x) (fun hs ↦ hf x hs hx)
  rw [(J.map 1).symm_apply_eq.mpr ha.symm, hx, ha]

private theorem open_tube (hd : IsCompact D) (ho : IsOpen O) (hs : D ⊆ O)
    (hf : Disjoint (f '' D) D) :
    ∃ U, IsOpen U ∧ D ⊆ U ∧ U ⊆ O ∧ Disjoint (f '' U) U := by
  obtain ⟨V, W, hv, hw, hV, hW, h⟩ :=
    normal_separation (hd.image f.continuous).isClosed hd.isClosed hf
  exact ⟨O ∩ W ∩ f ⁻¹' V, (ho.inter hw).inter (hv.preimage f.continuous),
    fun x hx ↦ ⟨⟨hs hx, hW hx⟩, hV (mem_image_of_mem _ hx)⟩, fun _ hx ↦ hx.1.1,
    disjoint_left.mpr fun _ ⟨_, hx, he⟩ hy ↦ disjoint_left.mp h (he ▸ hx.2) hy.1.2⟩

open ArcAvoidance

/-- Free a guide without changing the values on a prescribed compactum.
The only compatibility required there is the absence of a return from
that compactum on the guide to another point on the guide. -/
theorem free_guide [LocallyCompactSpace X] (ho : IsOpen O)
    (hf : ∀ x ∈ O, f x ≠ x) (hc : IsCompact C) (hd : IsCompact D)
    (hs : D ⊆ O) (ha : SeparablePair D D) (hn : ∀ x ∈ C ∩ D, f x ∉ D) :
    ∃ J : Isotopy X, Supported J O ∧ (∀ x ∈ C, J.map 1 (f x) = f x) ∧
      (∀ x, J.map 1 (f x) = x ↔ f x = x) ∧
      ∃ U, IsOpen U ∧ D ⊆ U ∧ U ⊆ O ∧ Disjoint ((f.trans (J.map 1)) '' U) U := by
  have hsub : f '' D ∩ D ⊆ O \ (f '' C) := by
    rintro _ ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨hs hy, fun ⟨_, hz, he⟩ ↦ hn _ ⟨f.injective he ▸ hz, hx⟩ hy⟩
  obtain ⟨V, hv, hV, hcl, hk⟩ := exists_open_between_and_isCompact_closure
    ((hd.image f.continuous).inter hd)
    (ho.sdiff (hc.image f.continuous).isClosed) hsub
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hk f.symm.continuous
    (fun x hx he ↦ hf x (hcl hx).1 (f.symm_apply_eq.mp he).symm)
  obtain ⟨J, hJ, hsmall, hdis⟩ := ha f (.refl X) hv (by simpa using hV) hδ
  have hsup : Supported J (O \ f '' C) :=
    ⟨closure V, hk, hcl, fun t x hx ↦ hJ t x fun h ↦ hx (subset_closure h)⟩
  refine ⟨J, hsup.mono sdiff_subset,
    fun x hx ↦ hsup.fixed fun h ↦ h.2 (mem_image_of_mem _ hx), fun x ↦ ?_,
    open_tube hd ho hs ?_⟩
  · by_cases hx : f x ∈ V
    · have hn : J.map 1 (f x) ≠ x := by
        intro he
        have ht := hsmall 1 (f x)
        rw [he] at ht
        exact ht.not_ge (by simpa using hgap _ (subset_closure hx))
      exact iff_of_false hn fun he ↦ hf _ (hcl (subset_closure hx)).1 (congrArg f he)
    rw [hJ 1 _ hx]
  change Disjoint ((J.map 1 ∘ f) '' D) D
  rw [Set.image_comp]
  simpa using hdis

assert_standard_axioms free_guide

end TopologyByExample.FixedPointIndex.Crossing
