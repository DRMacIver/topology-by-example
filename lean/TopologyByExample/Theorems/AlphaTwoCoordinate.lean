/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaProducts

/-!
# Lifting four α-properties by local coordinates

Suppose a continuous map to a space with the desired α-property accounts
for the neighbourhoods at x, up to countably many local conditions.
Restrict row i to the first i conditions. A selection converging along
the map then converges at x as well. The map may depend on x.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- Use a continuous coordinate to select a set converging in that
coordinate. In the first case this amounts to trimming the rows. -/
private theorem select_coordinate (hk : k ≠ .half) (h : Space k Y) {f : X → Y}
    (hf : Continuous f) (x : X) (s : ℕ → Set X)
    (hs : ∀ i, (s i).Countable ∧ (s i).Infinite ∧ Converges x (s i)) :
    ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ (∀ U ∈ 𝓝 (f x), (A \ f ⁻¹' U).Finite) ∧
      Captures s A k := by
  by_cases he : k = .one
  · subst k
    obtain ⟨t, ht, hv⟩ := trim_coordinate hf h x s fun i ↦ ⟨(hs i).1, (hs i).2.2⟩
    let A := (⋃ i, s i) ∩ ⋃ i, t i
    have hm (i) : (s i \ A).Finite :=
      (ht i).subset fun _ hz ↦ ⟨hz.1, fun h' ↦ hz.2
        ⟨subset_iUnion s i hz.1, subset_iUnion t i h'⟩⟩
    refine ⟨A, inter_subset_left, ?_, fun U hu ↦ (hv U hu).subset
      (sdiff_subset_sdiff inter_subset_right Subset.rfl), hm⟩
    exact ((hs 0).2.1.sdiff (hm 0)).mono fun y (hz : y ∈ s 0 \ (s 0 \ A)) ↦
      Classical.byContradiction fun h' ↦ hz.2 ⟨hz.1, h'⟩
  exact capture_projection (by cases k <;> simp_all) h hf x s hs

/-- For α₁, α₂, α₃ and α₄, a continuous coordinate at each point may
be supplemented with countably many local conditions. -/
theorem of_local_coordinate (hk : k ≠ .half) (h : Space k Y)
    (hl : ∀ x : X, ∃ f : X → Y, Continuous f ∧ ∃ B : ℕ → Set X,
      Antitone B ∧ (∀ n, B n ∈ 𝓝 x) ∧
      ∀ V ∈ 𝓝 x, ∃ n, ∃ U ∈ 𝓝 (f x), B n ∩ f ⁻¹' U ⊆ V) :
    Space k X := by
  refine ⟨fun x s hs _ ↦ ?_⟩
  obtain ⟨f, hf, B, hb, hm, hv⟩ := hl x
  let t (i : ℕ) := s i ∩ B i
  have ht (i) : (t i).Countable ∧ (t i).Infinite ∧ Converges x (t i) := by
    refine ⟨(hs i).1.mono inter_subset_left, ?_, fun U hu ↦
      ((hs i).2.2 U hu).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl)⟩
    simpa only [t, _root_.sdiff_sdiff_right_self] using
      (hs i).2.1.sdiff ((hs i).2.2 _ (hm i))
  obtain ⟨A, ha, hi, hc, he⟩ := select_coordinate hk h hf x t ht
  have hsub : A ⊆ ⋃ n, s n := ha.trans (iUnion_mono fun i ↦ inter_subset_left)
  refine ⟨A, hsub, (countable_iUnion fun i ↦ (hs i).1).mono hsub, hi, ?_, ?_⟩
  · intro V hV
    obtain ⟨n, U, hu, hn⟩ := hv V hV
    refine ((hc U hu).union ((finite_Iio n).biUnion fun i _ ↦
      (hs i).2.2 V hV)).subset ?_
    rintro z ⟨hz, hzv⟩
    obtain ⟨i, hs', hb'⟩ := mem_iUnion.mp (ha hz)
    rcases lt_or_ge i n with hil | hil
    · exact .inr (mem_iUnion₂.mpr ⟨i, hil, hs', hzv⟩)
    exact .inl ⟨hz, fun h' ↦ hzv (hn ⟨hb hil hb', h'⟩)⟩
  have hs' (i) : t i ∩ A ⊆ s i ∩ A := inter_subset_inter inter_subset_left Subset.rfl
  cases k <;> simp only [Captures] at he ⊢
  · refine fun i ↦ (((hs i).2.2 _ (hm i)).union (he i)).subset ?_
    rintro z ⟨hz, h'⟩
    by_cases hz' : z ∈ B i
    · exact .inr ⟨⟨hz, hz'⟩, h'⟩
    exact .inl ⟨hz, hz'⟩
  · exact (hk rfl).elim
  · exact fun i ↦ (he i).mono (hs' i)
  · exact he.mono fun i hi ↦ Set.Infinite.mono (hs' i) hi
  exact he.mono fun i hi ↦ Set.Nonempty.mono (hs' i) hi

end TopologyByExample.Alpha
