/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoordinateGames

/-!
# A proximal strategy for products with downward closed support families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {I : Type} {X : I → Type} [t : ∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- If allowed supports are countable and closed under subsets, the
restricted product of proximal spaces is proximal. -/
theorem proximal_of_supports {A : Set (∀ i, X i)}
    (hc : ∀ x : A, {i | x.val i ≠ b i}.Countable)
    (ha : ∀ z : A, ∀ y : ∀ i, X i, (∀ i, z.val i = b i → y i = b i) → y ∈ A)
    (h : ∀ i, ProximalSpace (X i)) : ProximalSpace A := by
  obtain ⟨T, ht, hh⟩ := schedule hc
  choose u hu D hd hp using fun i ↦ pointed (b i) (h i)
  have he : (fun i ↦ (u i).toTopologicalSpace) = t := funext hu
  subst t
  have hq (i n) (s : Fin n → A) : localMove D i n s ∈ uniformity A := by
    have hf : UniformContinuous (fun x : A ↦ x.val i) :=
      (Pi.uniformContinuous_proj X i).comp uniformContinuous_subtypeVal
    exact hf (hd i n _)
  refine ⟨inferInstance, rfl, move T (localMove D), move_mem T _ ht hq, ?_⟩
  intro s hs z hz
  choose y hy he using limit_at D hp T hh s z hs hz
  exact ⟨⟨y, ha z y he⟩, IsInducing.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr hy)⟩

theorem proximal (h : ∀ i, ProximalSpace (X i)) : ProximalSpace (Space b) :=
  proximal_of_supports (b := b) (fun x ↦ (supp_finite x).countable)
    (fun z _ he ↦ (supp_finite z).subset fun i hi ↦ mt (he i) hi) h

end Games

end TopologyByExample.WeakProduct
