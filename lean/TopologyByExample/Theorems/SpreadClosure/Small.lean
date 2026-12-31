/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Selection

/-!
# Retaining many accumulation labels in a small subspace

A countably infinite sequence needs only one witness per label.
Closing under these witnesses preserves the size bound whenever
the bound is closed under countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}

/-- Restrict a spread labelling to a set of size at most κ, retaining
the prescribed points. The label set can have size κ as well. -/
theorem small_spread [Nonempty X] [Spread ℓ] {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (he : κ ^ ℵ₀ = κ)
    (hp : #P ≤ κ) {A : Set X} (ha : #A ≤ κ) :
    ∃ H : Set X, A ⊆ H ∧ #H ≤ κ ∧ SpreadOn ℓ H := by
  let x := Classical.arbitrary X
  have aux (s : ℕ → X) (p : P) :
      ∃ y, Injective s → ℓ y = p ∧ AccPt y (𝓟 (range s)) := by
    by_cases h : Injective s
    · obtain ⟨y,hy,hz⟩ := Spread.exists_accPt (ℓ := ℓ) _ (infinite_range_of_injective h) p
      exact ⟨y,fun _ ↦ ⟨hy,hz⟩⟩
    exact ⟨x,fun hs ↦ (h hs).elim⟩
  choose f hf using aux
  obtain ⟨H,hx,hh,h⟩ := CardinalFunctions.CountableSpread.exists_closed_under hκ he
    (fun s ↦ A ∪ range (f s)) (fun _ ↦
      (mk_union_le _ _).trans (add_le_of_le hκ ha (mk_range_le.trans hp))) x
  have has : A ⊆ H := subset_union_left.trans (h (fun _ ↦ x) fun _ ↦ hx)
  refine ⟨H,has,hh,fun S hs hi p ↦ ?_⟩
  let s : ℕ → X := fun n ↦ (hi.natEmbedding S n).val
  have hr : range s ⊆ S := by
    rintro _ ⟨n,rfl⟩
    exact (hi.natEmbedding S n).property
  have hi' : Injective s := Subtype.val_injective.comp (hi.natEmbedding S).injective
  obtain ⟨he,ha⟩ := hf s p hi'
  exact ⟨f s p,h s (fun n ↦ hs (hr (mem_range_self n))) (Or.inr (mem_range_self p)),he,
    ha.mono (principal_mono.mpr hr)⟩

/-- On an infinite domain a spread labelling is surjective. -/
theorem spread_surjective [Infinite X] [Spread ℓ] : Surjective ℓ := by
  intro p
  obtain ⟨x,hx,-⟩ := Spread.exists_accPt (ℓ := ℓ) _ infinite_univ p
  exact ⟨x,hx⟩

/-- In a compact extremally disconnected Hausdorff space a subset
of size at most the continuum is anticompact as a subspace. -/
theorem small_anticompact [CompactSpace X] [T2Space X] [ExtremallyDisconnected X]
    {H : Set X} (hh : #H ≤ 𝔠) : AnticompactSpace H := by
  constructor
  intro S hs
  by_contra hn
  let E := Subtype.val '' S
  have hc : IsClosed E := (hs.image continuous_subtypeVal).isClosed
  have hi : E.Infinite := Set.Infinite.image Subtype.val_injective.injOn hn
  have hm : {x | AccPt x (𝓟 E)} ⊆ H := fun x hx ↦
    Subtype.coe_image_subset _ _ (hc.closure_eq ▸ hx.clusterPt.mem_closure)
  exact (cantor 𝔠).not_ge ((LayerSelection.two_pow_le_accPt hi).trans
    ((mk_le_mk_of_subset hm).trans hh))

end TopologyByExample.SpreadClosure
