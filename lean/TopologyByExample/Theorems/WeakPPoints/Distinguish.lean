/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes

/-!
# Separating finite subfamilies by countably many values

Finitely many distinct subsets of a set are distinguished by their traces
on a finite subset. Coding these traces gives the separating functions used to
encode rows and labels in finite incidence tables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {I : Type}

/-- At each of κ coordinates, colour the indices by natural numbers. Every finite
set of indices is coloured injectively at some coordinate. -/
theorem distinguish (hκ : ℵ₀ ≤ κ) (hi : #I ≤ 2 ^ κ) :
    ∃ f : Index κ → I → ℕ, ∀ F : Finset I, ∃ r, InjOn (f r) (F : Set I) := by
  classical
  have hm := mk_index κ
  have : Infinite (Index κ) := aleph0_le_mk_iff.mp (hκ.trans_eq hm.symm)
  obtain ⟨e⟩ := (Cardinal.le_def I (Set (Index κ))).mp (by rw [mk_set, hm]; exact hi)
  obtain ⟨a⟩ := Cardinal.eq.mp ((mk_finset_of_infinite (Index κ)).symm)
  have hd (i j : I) : ∃ x, (x ∈ e i ↔ x ∈ e j) → i = j := by
    by_cases he : i = j
    · exact ⟨Classical.ofNonempty, fun _ ↦ he⟩
    · by_contra! h
      exact he (e.injective (Set.ext fun x ↦ (h x).1))
  choose d hd using hd
  choose n hn using fun s : Finset (Index κ) ↦ Countable.exists_injective_nat (Set s)
  let f (r : Index κ) (i : I) := n (a r) {x : a r | x.val ∈ e i}
  refine ⟨f, fun F ↦ ?_⟩
  let s := (F ×ˢ F).image fun p ↦ d p.1 p.2
  obtain ⟨r, hr⟩ := a.surjective s
  refine ⟨r, ?_⟩
  intro i hi j hj h
  have hd' : d i j ∈ a r := by
    rw [hr]
    exact Finset.mem_image.mpr ⟨(i, j), Finset.mem_product.mpr ⟨hi, hj⟩, rfl⟩
  have he : {x : a r | x.val ∈ e i} = {x : a r | x.val ∈ e j} := hn _ h
  exact hd i j (Set.ext_iff.mp he ⟨d i j, hd'⟩)

end TopologyByExample.WeakPPoints
