/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Support
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaMoving.Approach

/-!
# Necessary conditions on the entire sequence of quotients

For countably infinite pieces the resulting five sets of successful
choices obey precisely the same restrictions as in the support
problem. The first property at the original point is the only
selection hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {k : Kind}

/-- Transfer restricted selection along an injection preserving
and reflecting set convergence on the relevant support. -/
theorem selectsOn_image_iff {f : X → Y} (hi : Injective f) {D : Set X}
    (he : ∀ A ⊆ D, Converges y (f '' A) ↔ Converges x A) :
    SelectsOn k y (f '' D) ↔ SelectsOn k x D := by
  constructor
  · intro h s hs hd hh
    obtain ⟨A, ha, -, -, ht, hc⟩ := h (fun i ↦ f '' s i)
      (fun i ↦ ⟨(hs i).1.image f, (hs i).2.1.image hi.injOn, (he _ (hd i)).mpr (hs i).2.2⟩)
      (fun i ↦ image_mono (hd i)) (fun hk _ _ hn ↦ disjoint_image_of_injective hi (hh hk hn))
    have hm := ha.trans (iUnion_subset fun i ↦ image_mono (hd i))
    have hf := image_preimage_eq_of_subset (hm.trans (image_subset_range _ _))
    exact hs.solution ((he (f ⁻¹' A) ((image_subset_image_iff hi).mp
      (hf.subset.trans hm))).mp (by rwa [hf])) (captures_image hi (by rwa [hf]))
  intro h s hs hd hh
  let t i := f ⁻¹' s i
  have he' (i) : f '' t i = s i := image_preimage_eq_of_subset
    ((hd i).trans (image_subset_range _ _))
  have hd' (i) : t i ⊆ D := (image_subset_image_iff hi).mp (by rw [he']; exact hd i)
  obtain ⟨A, ha, -, -, ht, hc⟩ := h t (fun i ↦
    ⟨(hs i).1.preimage hi, Set.Infinite.of_image f (by rw [he']; exact (hs i).2.1),
      (he _ (hd' i)).mp (by rw [he']; exact (hs i).2.2)⟩) hd'
        (fun hk _ _ hn ↦ (hh hk hn).preimage f)
  apply hs.solution ((he _ (ha.trans (iUnion_subset hd'))).mpr ht)
  have hw : Captures (fun i ↦ f '' t i) (f '' A) k := by
    cases k <;> simpa only [Captures, ← image_sdiff hi, ← image_inter hi,
      finite_image_iff hi.injOn, infinite_image_iff hi.injOn, image_nonempty] using hc
  rwa [funext he'] at hw

namespace SequenceBlocks

open Along RowSpectrum

variable [T2Space X] {z : ℕ → X} {V : ℕ → Set X}

/-- The pieces become converging sets at the fully collapsed point. -/
theorem full_converges (h : SequenceBlocks x z V) (i : ℕ) :
    @Converges X (induced x z univ) x (V i) := by
  apply (Along.converges h.tends _).mpr
  intro U hu hs
  exact h.converges i U (hu.mem_nhds (hs (.inr ⟨i, mem_univ _, rfl⟩)))

/-- The answer at the collapsed point satisfies the same five laws. -/
theorem laws (h : SequenceBlocks x z V) (ho : Selects .one x)
    (hc : ∀ i, (V i).Countable) (hi : ∀ i, (V i).Infinite) :
    Laws (Along.success x z) := by
  have hb := h.base ho
  have he : Along.success x z = @RowSpectrum.success X (induced x z univ) x V :=
    funext fun _ ↦ Set.ext fun _ ↦ h.success_iff hb
  rw [he]
  exact @RowSpectrum.laws X (induced x z univ) x V
    (fun i ↦ ⟨hc i, hi i, h.full_converges i⟩) h.disjoint hb

end SequenceBlocks

end TopologyByExample.Alpha
