/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeGraphs
public import TopologyByExample.Theorems.AlphaTwoUpgradeSelection
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

/-!
# Adding a coordinate to a partial cube presentation

Assume that projections onto arbitrary subfamilies of coordinates are open on
their images. Then the allowed values for a new coordinate vary lower
semicontinuously. A fresh Cantor parameter can prescribe any of those values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set

namespace TopologyByExample.Alpha.CompactGroup

variable {ι G Y : Type*} [TopologicalSpace G] [CompactSpace G] [MetricSpace Y]
  (v : ι → C(G, Y))

/-- Saturating an open set under agreement on any subfamily preserves openness. -/
def OpenProjections : Prop :=
  ∀ I : Set ι, ∀ U : Set G, IsOpen U →
    IsOpen {x | ∃ y ∈ U, ∀ j ∈ I, v j x = v j y}

variable {v} {A : Graph ι Y}

private theorem hit_open (hv : OpenProjections v) (ha : Presents v A)
    (U : Set G) (hu : IsOpen U) : IsOpen {z | ∃ x ∈ U, Matches v A z x} := by
  let V := {x | ∃ y ∈ U, ∀ j ∈ Prod.fst '' A, v j x = v j y}
  let S := {p : Cube ι × G | Matches v A p.1 p.2} ∩ Prod.snd ⁻¹' Vᶜ
  have hs : IsClosed S :=
    (matches_closed v A).inter ((hv _ _ hu).isClosed_compl.preimage continuous_snd)
  suffices h : {z | ∃ x ∈ U, Matches v A z x} = (Prod.fst '' S)ᶜ by
    rw [h]
    exact (isClosedMap_fst_of_compactSpace _ hs).isOpen_compl
  ext z
  constructor
  · rintro ⟨x, hx, hzx⟩ ⟨⟨_, y⟩, ⟨hy, hny⟩, rfl⟩
    refine hny ⟨x, hx, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    exact (hy p hp).symm.trans (hzx p hp)
  · intro hn
    obtain ⟨x, hx⟩ := ha.valid z
    have hxv : x ∈ V := by
      by_contra h
      exact hn ⟨(z, x), ⟨hx, h⟩, rfl⟩
    obtain ⟨y, hy, he⟩ := hxv
    exact ⟨y, hy, fun p hp ↦ (hx p hp).trans (he _ (mem_image_of_mem _ hp))⟩

variable [CompleteSpace Y]

private theorem new_map (hv : OpenProjections v) (ha : Presents v A)
    (i : ι) (t : C(Cube ι, Y)) :
    ∃ f : C(Cube ι, Y), ∀ z,
      (∃ x, Matches v A z x ∧ v i x = f z) ∧
      ((∃ x, Matches v A z x ∧ v i x = t z) → f z = t z) := by
  let F (z : Cube ι) := v i '' {x | Matches v A z x}
  have hne (z) : (F z).Nonempty :=
    (show {x | Matches v A z x}.Nonempty from ha.valid z).image _
  have hcl (z) : IsClosed (F z) := by
    have hc : IsClosed {x | Matches v A z x} :=
      (matches_closed v A).preimage (continuous_const.prodMk continuous_id)
    exact (hc.isCompact.image (v i).continuous).isClosed
  have ho (U : Set Y) (hu : IsOpen U) : IsOpen {z | ∃ y ∈ F z, y ∈ U} := by
    convert hit_open hv ha _ (hu.preimage (v i).continuous) using 1
    ext z
    constructor
    · rintro ⟨_, ⟨x, hx, rfl⟩, hy⟩
      exact ⟨x, hy, hx⟩
    · rintro ⟨x, hx, hm⟩
      exact ⟨_, ⟨x, hm, rfl⟩, hx⟩
  have ht : IsClosed {z | t z ∈ F z} := by
    let S := {p : Cube ι × G | Matches v A p.1 p.2} ∩
      {p | v i p.2 = t p.1}
    have hs : IsClosed S := (matches_closed v A).inter
      (isClosed_eq ((v i).continuous.comp continuous_snd) (t.continuous.comp continuous_fst))
    convert isClosedMap_fst_of_compactSpace _ hs using 1
    ext z
    constructor
    · rintro ⟨x, hx, ht⟩
      exact ⟨(z, x), ⟨hx, ht⟩, rfl⟩
    · rintro ⟨⟨_, x⟩, ⟨hx, ht⟩, rfl⟩
      exact ⟨x, hx, ht⟩
  exact select_closed F hne hcl ho t ht

variable [Nonempty G]

/-- Extend a presentation to any missing coordinate. -/
theorem extend (hv : OpenProjections v) (ha : Presents v A)
    (i : ι) (hi : i ∉ Prod.fst '' A) :
    ∃ f : C(Cube ι, Y), Presents v (insert (i, f) A) := by
  classical
  have : CompactSpace (range (v i)) :=
    isCompact_iff_compactSpace.mp (isCompact_range (v i).continuous)
  obtain ⟨d, hd, hsur⟩ := exists_nat_bool_continuous_surjective_of_compact (range (v i))
  let t : C(Cube ι, Y) := ⟨fun z ↦ (d (z i)).val,
    continuous_subtypeVal.comp (hd.comp (continuous_apply i))⟩
  obtain ⟨f, hf⟩ := new_map hv ha i t
  let I := insert i (Prod.fst '' A)
  let r : Cube ι → Cube ι := fun z j ↦ if j ∈ I then z j else fun _ ↦ false
  have hr : Continuous r := by
    apply continuous_pi
    intro j
    by_cases h : j ∈ I
    · simpa [r, h] using (continuous_apply (A := fun _ : ι ↦ ℕ → Bool) j)
    · simp [r, h, continuous_const]
  have hrA (z : Cube ι) : EqOn z (r z) (Prod.fst '' A) :=
    fun j hj ↦ by simp [r, show j ∈ I from mem_insert_of_mem _ hj]
  let g : C(Cube ι, Y) := f.comp ⟨r, hr⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro z
    obtain ⟨x, hx, he⟩ := (hf (r z)).1
    refine ⟨x, ?_⟩
    rintro p (rfl | hp)
    · exact he.symm
    exact (ha.stable _ _ (hrA z) p hp).trans (hx p hp)
  · intro x
    obtain ⟨z, hz⟩ := ha.onto x
    obtain ⟨b, hb⟩ := hsur ⟨v i x, mem_range_self x⟩
    let w : Cube ι := fun j ↦ if j = i then b else z j
    have hw : EqOn w z (Prod.fst '' A) := by
      intro j hj
      simp [w, show j ≠ i from fun e ↦ hi (e ▸ hj)]
    have hm : Matches v A w x :=
      fun p hp ↦ (ha.stable _ _ hw p hp).trans (hz p hp)
    have hm' : Matches v A (r w) x :=
      fun p hp ↦ (ha.stable _ _ (hrA w).symm p hp).trans (hm p hp)
    have ht : t (r w) = v i x := by simp [t, r, w, I, hb]
    refine ⟨w, ?_⟩
    rintro p (rfl | hp)
    · exact ((hf _).2 ⟨x, hm', ht.symm⟩).trans ht
    exact hm p hp
  · intro z w hw
    rw [image_insert_eq] at hw
    rintro p (rfl | hp)
    · have he : r z = r w := by
        ext j
        by_cases h : j ∈ I
        · simp [r, h, hw h]
        simp [r, h]
      exact congrArg f he
    exact ha.stable _ _ (hw.mono (subset_insert _ _)) p hp

end TopologyByExample.Alpha.CompactGroup
