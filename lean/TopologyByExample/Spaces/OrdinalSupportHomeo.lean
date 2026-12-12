/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Theorems.ClopenComposition

/-!
# Compact-open composition on the finite-support ordinal power

Swapping zero and one in finitely many coordinates gives points of the orbit of
the zero sequence. In every neighbourhood of zero these points escape any compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.FiniteSupportOrdinalPower

private theorem isolated (a : OmegaOne) (ha : IsOpen ({a} : Set OmegaOne)) :
    IsOpen ({(a : Coord)} : Set Coord) := by
  simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ ha

private theorem open_base : IsOpen ({base} : Set Coord) :=
  isolated ⊥ (by simp)

private theorem move_base : ∃ e : Coord ≃ₜ Coord, e base ≠ base := by
  classical
  let b : Coord := ((Order.succ (⊥ : OmegaOne) : OmegaOne) : Coord)
  have hb : IsOpen ({b} : Set Coord) :=
    isolated _ (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ _)
  have hc : Continuous (Equiv.swap base b : Coord → Coord) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ ({base, b} : Set Coord)
    · have ho : IsOpen ({y} : Set Coord) := by
        rcases hy with rfl | hy
        · exact open_base
        · exact (show y = b from hy).symm ▸ hb
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    · apply continuousAt_id.congr
      filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
        (show y ∈ ({base, b}ᶜ : Set Coord) from hy)] with z hz
      exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm
  refine ⟨⟨Equiv.swap base b, hc, by simpa [Equiv.symm_swap] using hc⟩, ?_⟩
  change Equiv.swap base b base ≠ base
  rw [Equiv.swap_apply_left]
  exact fun h ↦ (Order.lt_succ (⊥ : OmegaOne)).ne' (OnePoint.coe_injective h)

private noncomputable def origin : Space := ⟨fun _ ↦ base, 0, fun _ _ ↦ rfl⟩

private theorem escape_origin (K V : Set Space) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : Space ≃ₜ Space, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hW origin.val h
  let J := {i : ℕ // i ∉ I}
  let U : J → Set Space := fun i ↦ ev i.val ⁻¹' {base}
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U
    (fun i ↦ open_base.preimage (continuous_ev i.val)) (by
      intro x _
      obtain ⟨n, hn⟩ := x.property
      obtain ⟨i, hi⟩ := exists_gt (max n (I.sup id))
      have hi' : i ∉ I := fun h ↦ (max_lt_iff.mp hi).2.not_ge (Finset.le_sup (f := id) h)
      exact mem_iUnion.mpr ⟨⟨i, hi'⟩, hn i (max_lt_iff.mp hi).1.le⟩)
  let t := s.image (fun i ↦ i.val)
  obtain ⟨σ, hσ⟩ := move_base
  let e : (ℕ → Coord) ≃ₜ (ℕ → Coord) :=
    Homeomorph.piCongrRight (fun i ↦ if i ∈ t then σ else Homeomorph.refl Coord)
  have eval (x : ℕ → Coord) (i : ℕ) :
      e x i = (if i ∈ t then σ else Homeomorph.refl Coord) (x i) := rfl
  have preserves (x : ℕ → Coord) :
      (∃ n, ∀ i ≥ n, x i = base) ↔ ∃ n, ∀ i ≥ n, e x i = base := by
    have eq (i : ℕ) (hi : i > t.sup id) : e x i = x i := by
      rw [eval, ite_eq_right (show i ∉ t from fun h ↦ hi.not_ge (Finset.le_sup (f := id) h))]
      rfl
    constructor <;> rintro ⟨n, hn⟩ <;> refine ⟨max n (t.sup id + 1), fun i hi ↦ ?_⟩
    · exact (eq i (max_le_iff.mp hi).2).trans (hn i (max_le_iff.mp hi).1)
    · exact (eq i (max_le_iff.mp hi).2).symm.trans (hn i (max_le_iff.mp hi).1)
  refine ⟨e.subtype preserves, hsub ?_, ?_⟩
  · intro i hi
    have hit : i ∉ t := by
      intro h
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp h
      exact j.property hi
    change e origin.val i ∈ u i
    rw [eval, ite_eq_right hit]
    exact (hu i hi).2
  · intro hk
    obtain ⟨i, hi, hzero⟩ := mem_iUnion₂.mp (hs hk)
    change e origin.val i.val = base at hzero
    rw [eval, ite_eq_left (Finset.mem_image_of_mem _ hi)] at hzero
    exact hσ hzero

/-- Composition is discontinuous for the compact-open topology on the homeomorphism group. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.FiniteSupportOrdinalPower
