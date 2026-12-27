/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofPowerCovers
public import TopologyByExample.Operators.LindelofExtension

/-!
# The Alster property from a single point

A point with cocountable neighbourhoods has the same property for
countable intersections of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A point with cocountable neighbourhoods suffices for the Alster property. -/
theorem Alster.of_cocountable_point (x : X)
    (h : ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Countable) : Alster X := by
  refine iff_compact_cover.mpr fun G hg hc ↦ ?_
  choose s hs hs' using fun y : X ↦ hc {y} isCompact_singleton
  have hy (y : X) : y ∈ s y := hs' y (mem_singleton y)
  have hsmall : (s x)ᶜ.Countable := by
    obtain ⟨V, hv, heq⟩ := (hg _ (hs x)).eq_iInter_nat
    have hx := hy x
    rw [heq] at hx ⊢
    rw [compl_iInter]
    exact countable_iUnion fun n ↦ h _ (hv n) (mem_iInter.mp hx n)
  refine ⟨insert (s x) (s '' (s x)ᶜ), insert_subset (hs x) ?_,
    (hsmall.image s).insert _, eq_univ_of_forall fun y ↦ ?_⟩
  · rintro _ ⟨y, _, rfl⟩
    exact hs y
  · by_cases he : y ∈ s x
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, he⟩
    exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_image_of_mem s he), hy y⟩

/-- The one-point Lindelöf extension of any space is Alster. -/
theorem LindelofExtension.alster : Alster (LindelofExtension X) :=
  Alster.of_cocountable_point top fun _ hu ↦ (isOpen_iff.mp hu).2

end TopologyByExample
