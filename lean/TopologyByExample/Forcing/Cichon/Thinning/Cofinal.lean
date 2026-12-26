/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Jump
public import TopologyByExample.Forcing.Cichon.Thinning.Blocks

/-!
# Cofinal lists of small subsets

At a regular cardinal δ a family of size ≤ δ can be replaced by its
increasing list of initial segments. Every subfamily of size less than
δ lies in one of those segments. We can thus meet monotone requirements
on small sets without calling for δ to be closed under all smaller powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {s : Set X} {κ δ : Cardinal.{u}}

/-- Small sets admit a cofinal family of at most δ small supersets, even at
the upper endpoint where the full collection may be much larger. -/
theorem small_cover (hδ : δ.IsRegular) (hκ : κ ≤ δ) (hp : κ = δ ∨ δ ^< κ ≤ δ)
    (hs : #s ≤ δ) :
    ∃ T : Set (Set X), #T ≤ δ ∧ (∀ t ∈ T, #t < κ) ∧
      ∀ a ⊆ s, #a < κ → ∃ t ∈ T, a ⊆ t := by
  rcases hp with rfl | hp
  · obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hs.trans (mk_ord_toType _).ge)
    let t (i : κ.ord.ToType) := Subtype.val '' {x : s | e x < i}
    refine ⟨range t, mk_range_le.trans (mk_ord_toType _).le, ?_, ?_⟩
    · rintro _ ⟨i, rfl⟩
      have hx : {x : s | e x < i} = e ⁻¹' Iio i := rfl
      unfold t
      rw [hx]
      exact mk_image_le.trans_lt ((mk_preimage_of_injective _ _ e.injective).trans_lt
        (initial_lt i))
    · intro a ha h
      obtain ⟨i, hi⟩ := Size.upper hδ h (fun x : a => e ⟨x.val, ha x.property⟩)
      exact ⟨t i, mem_range_self _, fun x hx => ⟨⟨x, ha hx⟩, hi ⟨x, hx⟩, rfl⟩⟩
  · exact ⟨_, Size.smallSubsets hδ.aleph0_le hκ hp hs, fun _ ht => ht.2,
      fun a ha h => ⟨a, ⟨ha, h⟩, Subset.rfl⟩⟩

end TopologyByExample.Forcing.Thinning
