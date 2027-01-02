/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Gaps
public import TopologyByExample.Spaces.PsiBranches

/-!
# The range codes of a generalized tower form a λ-set

An infinite set of intervals detects every member of a prescribed
countable subfamily. Only countably many other tower members can meet
infinitely many of the same intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.GeneralizedTower

open ScaleSets PsiPartitions CardinalCharacteristics

variable {X : Set (ℕ → ℕ)}

/-- Without the finite supports every countable family of labels is
relatively Gδ. -/
theorem lambda_codes (h : GeneralizedTower X) : LambdaSet (rangeCode '' X) := by
  let Y := rangeCode '' X
  intro C hC
  have hi (x : Y) : (support x.val).Infinite := by
    obtain ⟨y, hy, he⟩ := x.property
    rw [← he, support_rangeCode]
    exact infinite_range_of_injective (h.2.1 _ hy).injective
  choose f hf hs using fun (x : Y) k ↦ (hi x).exists_gt k
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (hC.image f)
  obtain ⟨K, hk, E, hc, _, hgap⟩ := h.common_gaps fun k ↦ g k + 1
  let H := ⋂ n : ℕ, ⋃ k ∈ K ∩ Ici n, ⋃ i ∈ Ico k (g k + 1), {x : Y | x.val i = true}
  have hH : IsGδ H := IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      (isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply i).comp (continuous_subtypeVal (p := (· ∈ Y))))
  have hsub : C ⊆ H := by
    intro x hx
    obtain ⟨b, hb⟩ := eventually_atTop.mp (hg _ (mem_image_of_mem f hx))
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨k, hK, hkn⟩ := hk.exists_gt (max n b)
    have hn := (le_max_left _ _).trans hkn.le
    have hl := (le_max_right _ _).trans hkn.le
    exact mem_iUnion₂.mpr ⟨k, ⟨hK, hn⟩, mem_iUnion₂.mpr
      ⟨f x k, ⟨(hs x k).le, Nat.lt_succ_of_le (hb k hl)⟩, hf x k⟩⟩
  have hcount : H.Countable := by
    apply (hc.preimage (Subtype.val_injective (p := (· ∈ Y)))).mono
    intro x hx
    by_contra hn
    obtain ⟨b, hb⟩ := eventually_atTop.mp (hgap x.val (.inr x.property) hn)
    obtain ⟨k, hk', hi'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx b)
    obtain ⟨i, hi', hx'⟩ := mem_iUnion₂.mp hi'
    exact hb k hk'.2 hk'.1 i hx' hi'.1 hi'.2
  have he : C = H ∩ (H \ C)ᶜ := by
    refine Subset.antisymm (fun _ hx ↦ ⟨hsub hx, fun hn ↦ hn.2 hx⟩) ?_
    exact fun _ hx ↦ by_contra fun hn ↦ hx.2 ⟨hx.1, hn⟩
  rw [he]
  exact hH.inter (hcount.mono sdiff_subset).isGδ_compl

end TopologyByExample.Alpha.GeneralizedTower
