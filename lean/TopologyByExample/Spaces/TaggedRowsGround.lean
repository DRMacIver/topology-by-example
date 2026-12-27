/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Spaces.ThinBranchCollision

/-!
# A family of eventually different functions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix


/-- The initial ordinal of cardinality one larger than the number of columns. -/
abbrev Label := (Order.succ (#Height)).ord.ToType

theorem label_size : #Label = Order.succ (#Height) := by
  rw [Label, mk_toType, card_ord]

theorem segment (d : Label) : #(Iio d) ≤ #Height := by
  have h := mk_Iio_lt d (by rw [label_size]; exact (Ordinal.type_toType _).symm)
  rwa [label_size, Order.lt_succ_iff] at h

theorem avoids (d : Label) (f : Iio d → Height → Height) :
    ∃ g : Height → Height, ∀ t : Iio d, ∀ᶠ i in atTop, g i ≠ f t i := by
  obtain ⟨u⟩ := (Cardinal.le_def _ _).mp (segment d)
  have step (i : Height) : ∃ j : Height, ∀ t, u t < i → j ≠ f t i := by
    let S := {t | u t < i}
    have hS : #S ≤ 𝔠 := by
      let v (t : S) : Iio i := ⟨u t.val, t.property⟩
      have hv : Function.Injective v := fun _ _ h ↦
        Subtype.ext (u.injective (congrArg Subtype.val h))
      exact (mk_le_of_injective hv).trans (height_segment _)
    by_contra! hn
    have hs : Function.Surjective (fun t : S ↦ f t.val i) := by
      intro j
      obtain ⟨t, ht, he⟩ := hn j
      exact ⟨⟨t, ht⟩, he.symm⟩
    exact (Order.lt_succ 𝔠).not_ge (height_card.symm.trans_le
      ((mk_le_of_surjective hs).trans hS))
  choose g hg using step
  refine ⟨g, fun t ↦ ?_⟩
  obtain ⟨a, ha⟩ := bound_height (show #Unit ≤ 𝔠 from mk_le_aleph0.trans aleph0_le_continuum)
    (fun _ ↦ u t)
  exact (eventually_ge_atTop a).mono fun i hi ↦ hg _ _ ((ha ()).trans_le hi)

theorem different : ∃ f : Label → Height → Height, ∀ d e, d ≠ e →
    ∀ᶠ i in atTop, f d i ≠ f e i := by
  choose g hg using avoids
  let f : Label → Height → Height := WellFoundedLT.fix
    fun d t ↦ g d (fun e ↦ t e.val e.property)
  have lt (d e : Label) (h : d < e) : ∀ᶠ i in atTop, f e i ≠ f d i := by
    have he : f e = g e (fun a ↦ f a.val) := by
      unfold f
      rw [WellFoundedLT.fix_eq]
    rw [he]
    exact hg _ (fun a ↦ f a.val) ⟨d, h⟩
  exact ⟨f, fun d e h ↦ h.lt_or_gt.elim
    (fun h' ↦ (lt d e h').mono fun _ ↦ Ne.symm) (lt e d)⟩

end Matrix

end TopologyByExample.TaggedRows
