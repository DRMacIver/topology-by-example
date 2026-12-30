/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Cube
public import TopologyByExample.Theorems.UnknotExtension

/-!
# Faces and collars of Hilbert cubes

We use Z-set unknotting to parametrize a cube by a cylinder with any
specified Z-embedded cube as its bottom face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

variable {X Y K : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace K]

/-- Homeomorphisms preserve the open-cover definition of Z-sets. -/
theorem z_image {A : Set X} (hA : IsZSet A) (e : X ≃ₜ Y) : IsZSet (e '' A) := by
  refine ⟨e.isClosedMap A hA.1, fun 𝒰 ho hu ↦ ?_⟩
  let 𝒱 := (fun U ↦ e ⁻¹' U) '' 𝒰
  have hv : ⋃₀ 𝒱 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show e x ∈ ⋃₀ 𝒰 by rw [hu]; exact mem_univ _)
    exact mem_sUnion.mpr ⟨_, ⟨U, hU, rfl⟩, hx⟩
  have ho' : ∀ V ∈ 𝒱, IsOpen V := by
    rintro _ ⟨U, hU, rfl⟩
    exact (ho U hU).preimage e.continuous
  obtain ⟨f, hf, ha, h⟩ := hA.2 𝒱 ho' hv
  refine ⟨e ∘ f ∘ e.symm, e.continuous.comp (hf.comp e.symm.continuous), fun y ↦ ?_, fun y ↦ ?_⟩
  · rintro ⟨x, hx, he⟩
    exact ha _ ((e.injective he) ▸ hx)
  · obtain ⟨_, ⟨U, hU, rfl⟩, hy, hy'⟩ := h (e.symm y)
    exact ⟨U, hU, by simpa only [mem_preimage, e.apply_symm_apply] using hy, hy'⟩

/-- A continuous deformation which instantly avoids a closed subset
witnesses the Z-set property. -/
theorem z_deform [CompactSpace X] {A : Set X} (hA : IsClosed A)
    {F : I × X → X} (hf : Continuous F) (hz : ∀ x, F (0, x) = x)
    (ha : ∀ t, 0 < t → t < 1 → ∀ x, F (t, x) ∉ A) : IsZSet A := by
  refine ⟨hA, fun 𝒰 ho hu ↦ ?_⟩
  let W := ⋃ U ∈ 𝒰, Prod.snd ⁻¹' U ∩ F ⁻¹' U
  have hw : IsOpen W := isOpen_biUnion fun U hU ↦
    ((ho U hU).preimage continuous_snd).inter ((ho U hU).preimage hf)
  have hs : ({0} : Set I) ×ˢ (univ : Set X) ⊆ W := by
    rintro ⟨t, x⟩ ⟨h, -⟩
    change t = 0 at h
    subst t
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hu]; exact mem_univ _)
    exact mem_iUnion₂.mpr ⟨U, hU, hx, show F (0, x) ∈ U by rwa [hz]⟩
  obtain ⟨T, V, ht, -, hT, hV, h⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hw hs
  obtain ⟨u, hu', h'⟩ := exists_Ico_subset_of_mem_nhds
    (ht.mem_nhds (hT (mem_singleton _))) ⟨1, zero_lt_one⟩
  obtain ⟨t, ht', htu⟩ := exists_between hu'
  refine ⟨fun x ↦ F (t, x), hf.comp (continuous_const.prodMk continuous_id),
    ha t ht' (htu.trans_le unitInterval.le_one'), fun x ↦ ?_⟩
  obtain ⟨U, hU, hx, hx'⟩ := mem_iUnion₂.mp (h (show (t, x) ∈ T ×ˢ V from
    ⟨h' ⟨ht'.le, htu⟩, hV (mem_univ _)⟩))
  exact ⟨U, hU, hx, hx'⟩

/-- A closed subset of the two end faces of an interval coordinate is a
Z-set. The replacement map changes only that coordinate. -/
theorem z_ends [CompactSpace X] {A : Set X} (hA : IsClosed A)
    {s : X → I} (hs : Continuous s) {r : I × X → X} (hr : Continuous r)
    (hi : ∀ x, r (s x, x) = x) (he : ∀ t x, s (r (t, x)) = t)
    (h : ∀ x ∈ A, s x = 0 ∨ s x = 1) : IsZSet A := by
  let f := fun z : I × X ↦ max z.1 (min (unitInterval.symm z.1) (s z.2))
  have hf : Continuous f := continuous_fst.max
    ((unitInterval.continuous_symm.comp continuous_fst).min (hs.comp continuous_snd))
  refine z_deform hA (hr.comp (hf.prodMk continuous_snd)) (fun x ↦ ?_) ?_
  · have hz : f (0, x) = s x := by
      change max 0 (min (unitInterval.symm 0) (s x)) = _
      rw [unitInterval.symm_zero, min_eq_right unitInterval.le_one',
        max_eq_right (show (0 : I) ≤ s x from unitInterval.nonneg _)]
    exact (congrArg (fun t ↦ r (t, x)) hz).trans (hi _)
  intro t ht ht' x hx
  have hpos : 0 < f (t, x) := ht.trans_le (le_max_left _ _)
  have hlt : f (t, x) < 1 := by
    have hh : unitInterval.symm t < 1 := by
      rw [← unitInterval.symm_zero, unitInterval.symm_lt_symm]
      exact ht
    exact max_lt ht' ((min_le_left _ _).trans_lt hh)
  have ho := h _ hx
  change s (r (f (t, x), x)) = 0 ∨ s (r (f (t, x), x)) = 1 at ho
  rw [he] at ho
  exact ho.elim hpos.ne' hlt.ne

/-- The unknotting theorem transported to any two copies of the cube. -/
theorem IsCube.extend [CompactSpace K] (hX : IsCube X) (hY : IsCube Y)
    {f : K → X} {g : K → Y} (hf : Continuous f) (hfi : Injective f)
    (hz : IsZSet (range f)) (hg : Continuous g) (hgi : Injective g)
    (hw : IsZSet (range g)) : ∃ e : X ≃ₜ Y, ∀ k, e (f k) = g k := by
  obtain ⟨a⟩ := hX
  obtain ⟨b⟩ := hY
  let u : C(K, Q) := ⟨a ∘ f, a.continuous.comp hf⟩
  let v : C(K, Q) := ⟨b ∘ g, b.continuous.comp hg⟩
  have hu : IsZEmbedding u := ⟨u.continuous.isClosedEmbedding (a.injective.comp hfi), by
    change IsZSet (range (a ∘ f))
    rw [range_comp]
    exact z_image hz a⟩
  have hv : IsZEmbedding v := ⟨v.continuous.isClosedEmbedding (b.injective.comp hgi), by
    change IsZSet (range (b ∘ g))
    rw [range_comp]
    exact z_image hw b⟩
  obtain ⟨e, he⟩ := unknotting hu hv
  exact ⟨a.trans (e.trans b.symm), fun k ↦ b.symm_apply_eq.mpr (he k)⟩

/-- Any Z-embedded cube in a cube can serve as a whole end face. -/
theorem IsCube.collar [CompactSpace K] [T2Space K] (hX : IsCube X) (hK : IsCube K)
    {f : K → X} (hf : Continuous f) (hi : Injective f) (hz : IsZSet (range f)) :
    ∃ c : I × K ≃ₜ X, ∀ k, c (0, k) = f k := by
  let i := fun k : K ↦ ((0 : I), k)
  have hc : Continuous i := continuous_const.prodMk continuous_id
  refine hK.interval.extend hX hc (fun _ _ h ↦ congrArg Prod.snd h) ?_ hf hi hz
  refine z_ends (isCompact_range hc).isClosed continuous_fst
    (continuous_fst.prodMk continuous_snd.snd) (fun _ ↦ rfl) (fun _ _ ↦ rfl) ?_
  rintro _ ⟨k, rfl⟩
  exact .inl rfl

end TopologyByExample.ConeSquare
