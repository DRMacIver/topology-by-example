/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointInterpolate
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# An obstruction to composition in the compact-open topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace GroupProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [AddGroup X] [IsTopologicalAddGroup X] [AddGroup Y] [IsTopologicalAddGroup Y]

/-- Small translations preserve a given compact-open test. -/
theorem translate {K U : Set (X × Y)} (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U) :
    ∀ᶠ a : X in 𝓝 0, MapsTo (Homeomorph.addLeft (a, (0 : Y))) K U := by
  let m (p : X × (X × Y)) := (p.1, (0 : Y)) + p.2
  have hc : Continuous m :=
    (continuous_fst.prodMk continuous_const).add continuous_snd
  obtain ⟨V, W, hv, _, h0, hw, hm⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (0 : X))) hk (ho.preimage hc) (by
      rintro ⟨a, b⟩ ⟨rfl : a = 0, hb⟩
      change (0 : X × Y) + b ∈ U
      simpa only [zero_add] using hs hb)
  filter_upwards [hv.mem_nhds (h0 rfl)] with a ha
  exact fun b hb ↦ hm (show (a, b) ∈ V ×ˢ W from ⟨ha, hw hb⟩)

/-- Project finitely many compact tests onto the first factor. A
small translation reaches a point outside these projections and
there a shear can move the second coordinate without restriction. -/
theorem discontinuous [NowhereLocallyCompactSpace X] [T2Space X] [T1Space Y]
    {b : Y} (hb : b ≠ 0) (h : Separate X Y b 0) : ¬ CompactOpenHomeoGroup (X × Y) := by
  refine HomeoGroups.not_compactOpenHomeoGroup_of_composition (0, 0)
    (W := Prod.snd ⁻¹' ({b}ᶜ : Set Y)) (isClosed_singleton.isOpen_compl.preimage continuous_snd)
    hb.symm ?_
  intro P hp ht
  let K := ⋃ p ∈ P, Prod.fst '' p.1
  have hk : IsCompact K := hp.isCompact_biUnion fun p hm ↦
    (ht p hm).1.image continuous_fst
  have hu : ∀ᶠ a : X in 𝓝 0, ∀ p ∈ P, MapsTo (Homeomorph.addLeft (a, (0 : Y))) p.1 p.2 :=
    (eventually_all_finite hp).mpr fun p hm ↦
      translate (ht p hm).1 (ht p hm).2.1 (ht p hm).2.2
  obtain ⟨a, ha, hn⟩ := (hu.and_frequently
    (show ∃ᶠ a in 𝓝 (0 : X), a ∉ K from fun he ↦ by
      have hx : (0 : X) ∈ interior K := mem_interior_iff_mem_nhds.mpr
        (by simpa using he)
      rw [NowhereLocallyCompactSpace.out K hk] at hx
      exact hx)).exists
  obtain ⟨f, hf, hzero⟩ := h _ K hk.isClosed hn
  refine ⟨_, shear f, ha, fun p hp z hz ↦ ?_, ?_⟩
  · have he : f z.1 = 0 := hzero (mem_iUnion₂.mpr ⟨p, hp, mem_image_of_mem _ hz⟩)
    have hfix : shear f z = z := Prod.ext rfl (by change z.2 + f z.1 = _; rw [he, add_zero])
    rw [hfix]
    exact (ht p hp).2.2 hz
  change ¬ (0 : Y) + 0 + f (a + 0) ≠ b
  simp [hf]

end GroupProduct

end TopologyByExample
