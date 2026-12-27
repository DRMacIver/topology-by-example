/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Guarded
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Properties of posets which are used only under a condition

A poset with one condition is totally proper and satisfies the isomorphism condition. So a poset
which is used only under a condition has these properties if it has them whenever the condition
holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {t : Prop} {a : ZFSet.{u}}

/-- A poset with only one condition is totally proper. -/
theorem RowHitting.totallyProper_of_subsingleton (h : ∀ p ∈ Q.P, ∀ q ∈ Q.P, p = q) :
    TotallyProper V Q := by
  intro θ _ _ _ _ N _ _ _ T hT hTN
  refine ⟨T, .refl hT, fun D _ hs hd ↦ ?_⟩
  obtain ⟨d, hdD, -⟩ := hd T hT
  obtain rfl := h d (hs hdD) T hT
  exact ⟨d, hdD, hTN, .refl hT⟩

/-- The poset with one condition is totally proper. -/
theorem RowHitting.totallyProper_onePoint (ha : a ∈ V) :
    TotallyProper V (ForcingPoset.onePoint a ha) :=
  totallyProper_of_subsingleton fun _ hp _ hq ↦
    (ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm

/-- The poset with one condition satisfies the isomorphism condition. -/
theorem ProperIteration.isPicIn_onePoint (ha : a ∈ V) :
    IsPicIn V (ForcingPoset.onePoint a ha) := by
  intro θ K₁ K₂ h H hp hP hL hhP _ p hpP hpK
  obtain ⟨q, -, hq, hg⟩ := (totallyProper_onePoint ha).isProperIn θ H.mem H.regular H.large hp K₁
    H.left hP hL p hpP hpK
  refine ⟨q, hq, hg, fun b hb hbP v _ hv ↦ ?_⟩
  have hbP' : apply h b ∈ apply h (ForcingPoset.onePoint a ha).P := (H.iso.2 b hb _ hP).mp hbP
  rw [hhP] at hbP'
  rwa [(ZFSet.mem_singleton.mp hbP').trans (ZFSet.mem_singleton.mp hbP).symm]

/-- A poset used under the condition `t` is totally proper if this holds whenever `t` holds. -/
theorem RowHitting.TotallyProper.guarded (h : t → TotallyProper V Q) :
    TotallyProper V (ForcingPoset.guarded t Q) := by
  by_cases ht : t
  · rw [ForcingPoset.guarded_of ht]; exact h ht
  · rw [ForcingPoset.guarded_of_not ht]; exact totallyProper_onePoint _

/-- A poset used under the condition `t` satisfies the isomorphism condition if this holds whenever
`t` holds. -/
theorem ProperIteration.IsPicIn.guarded (h : t → IsPicIn V Q) :
    IsPicIn V (ForcingPoset.guarded t Q) := by
  by_cases ht : t
  · rw [ForcingPoset.guarded_of ht]; exact h ht
  · rw [ForcingPoset.guarded_of_not ht]; exact isPicIn_onePoint _

end TopologyByExample.Forcing
