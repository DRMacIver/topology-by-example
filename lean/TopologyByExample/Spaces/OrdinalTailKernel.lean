/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailAssignment
public import TopologyByExample.Spaces.OrdinalTailDegree
public import TopologyByExample.Spaces.OrdinalTailExtent

/-!
# The D-property and the size of a cofinal set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [Nonempty I] [WellFoundedLT I]

theorem kernel (h : ¬ Long I) : VanDouwenDSpace (Space I) := by
  obtain ⟨S, hs, hc⟩ := not_long h
  obtain ⟨e⟩ := (Cardinal.le_def S OmegaOne).mp (hs.trans_eq omega_card.symm)
  let g := Function.extend e Subtype.val (fun _ ↦ Classical.arbitrary I)
  apply layers_d (level ∘ g) (fun a ↦ level_lindelof (g a))
  intro x
  obtain ⟨b, hb⟩ := settled x
  obtain ⟨i, hi, he⟩ := hc b
  have hg : g (e ⟨i, hi⟩) = i := e.injective.extend_apply _ _ _
  refine ⟨e ⟨i, hi⟩, ?_⟩
  rw [Function.comp_apply, hg]
  exact (hb.mono he).bounded

theorem Long.not_d (h : Long I) : ¬VanDouwenDSpace (Space I) := by
  intro hd
  have hc : CoverBound (Space I) ℵ₀ := by
    intro J U ho hu
    choose g hg using hu
    obtain ⟨D, hD, he, hf⟩ := hd (U ∘ g) (fun x ↦ ⟨hg x, ho _⟩)
    have ht := countableExtent_iff.mp (small (Or.inr h)).extent D hD he
    refine ⟨g '' D, (ht.image g).le_aleph0, fun x ↦ ?_⟩
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (show x ∈ ⋃ d ∈ D, (U ∘ g) d by rw [hf]; trivial)
    exact ⟨_, mem_image_of_mem _ hy, hx⟩
  obtain ⟨S, hs, he⟩ := cofinal_of_cover hc
  exact h.not_short ⟨S, le_aleph0_iff_set_countable.mp hs, he⟩

theorem d_iff : VanDouwenDSpace (Space I) ↔ ¬ Long I :=
  ⟨fun h hl ↦ hl.not_d h, kernel⟩

end TopologyByExample.OrdinalTail
