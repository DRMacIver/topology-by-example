/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tukey

/-!
# Two relational problems asked in order

The second challenge may depend on the first answer. A product of covering
families still covers this system. For the dual lower bound, first take the
infimum over the second answer with the first one fixed. These estimates
yield the two classical minimum and maximum formulas whenever a third
problem is above both factors and below their composition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.BooleanRelation

open Cardinal

variable {B : Type u} [CompleteBooleanAlgebra B] {X Y X' Y' U V : Type v}
variable {R : X → Y → B} {S : X' → Y' → B} {P : U → V → B} {κ μ : Cardinal.{v}}

/-- Meet the first challenge, then the challenge chosen in response to that answer. -/
def twoStage (R : X → Y → B) (S : X' → Y' → B) (a : X × (Y → X')) (b : Y × Y') : B :=
  R a.1 b.1 ⊓ S (a.2 b.1) b.2

theorem twoStage_upper (hR : Minimum R κ) (hS : Minimum S μ) :
    ∃ t : Set (Y × Y'), #t ≤ κ * μ ∧ covers (twoStage R S) t = ⊤ := by
  obtain ⟨r, hr, hr'⟩ := hR.upper
  obtain ⟨s, hs, hs'⟩ := hS.upper
  let f (p : r × s) := (p.1.val, p.2.val)
  refine ⟨Set.range f, mk_range_le.trans ?_, top_unique (le_iInf fun a => ?_)⟩
  · rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hr hs
  have hc (x : X) : ⊤ ≤ ⨆ y ∈ r, R x y := hr'.ge.trans (iInf_le _ x)
  have hd (x : X') : ⊤ ≤ ⨆ y ∈ s, S x y := hs'.ge.trans (iInf_le _ x)
  refine (hc a.1).trans (iSup₂_le fun y hy => ?_)
  rw [← inf_top_eq (R a.1 y)]
  refine (inf_le_inf_left _ (hd (a.2 y))).trans ?_
  simp only [inf_iSup_eq]
  exact iSup₂_le fun z hz => le_iSup₂_of_le (y, z)
    (Set.mem_range.mpr ⟨(⟨y, hy⟩, ⟨z, hz⟩), rfl⟩) le_rfl

theorem twoStage_dual_lower (hR : Minimum (dual R) κ) (hS : Minimum (dual S) μ)
    (t : Set (X × (Y → X'))) (ht : #t < min κ μ) :
    covers (dual (twoStage R S)) t = ⊥ := by
  obtain ⟨hr, hs⟩ := lt_min_iff.mp ht
  have h₀ := hR.lower (Prod.fst '' t) (mk_image_le.trans_lt hr)
  refine bot_unique (le_trans ?_ h₀.le)
  refine le_iInf fun y => ?_
  have h₁ := hS.lower ((fun a => a.2 y) '' t) (mk_image_le.trans_lt hs)
  rw [← sup_bot_eq (⨆ x ∈ Prod.fst '' t, dual R y x), ← h₁]
  unfold covers
  rw [sup_iInf_eq]
  refine le_iInf fun z => iInf_le_of_le (y, z) (iSup₂_le fun a ha => ?_)
  change (R a.1 y ⊓ S (a.2 y) z)ᶜ ≤ _
  rw [compl_inf]
  exact sup_le_sup (le_iSup₂_of_le a.1 (Set.mem_image_of_mem _ ha) le_rfl)
    (le_iSup₂_of_le (a.2 y) (Set.mem_image_of_mem (fun a => a.2 y) ha) le_rfl)

theorem twoStage_max (hR : Minimum R κ) (hS : Minimum S μ) (hi : ℵ₀ ≤ max κ μ)
    (h : Tukey P (twoStage R S)) (hr : Tukey R P) (hs : Tukey S P) :
    Minimum P (max κ μ) := by
  constructor
  · obtain ⟨s, hsize, he⟩ := twoStage_upper hR hS
    obtain ⟨t, ht, hle⟩ := h.cover s
    exact ⟨t, (ht.trans hsize).trans (Cardinal.mul_le_of_le hi (le_max_left _ _)
      (le_max_right _ _)), top_unique (he.ge.trans hle)⟩
  · intro t ht
    rcases lt_max_iff.mp ht with ht | ht
    · obtain ⟨s, hsize, hle⟩ := hr.cover t
      exact bot_unique (hle.trans (hR.lower s (hsize.trans_lt ht)).le)
    · obtain ⟨s, hsize, hle⟩ := hs.cover t
      exact bot_unique (hle.trans (hS.lower s (hsize.trans_lt ht)).le)

theorem twoStage_min (hR : Minimum (dual R) κ) (hS : Minimum (dual S) μ)
    (h : Tukey P (twoStage R S)) (hr : Tukey R P) (hs : Tukey S P) :
    Minimum (dual P) (min κ μ) := by
  constructor
  · rcases le_total κ μ with hle | hle
    · obtain ⟨s, hsize, he⟩ := hR.upper
      obtain ⟨t, ht, hle'⟩ := hr.dual.cover s
      exact ⟨t, (ht.trans hsize).trans_eq (min_eq_left hle).symm, top_unique (he.ge.trans hle')⟩
    · obtain ⟨s, hsize, he⟩ := hS.upper
      obtain ⟨t, ht, hle'⟩ := hs.dual.cover s
      exact ⟨t, (ht.trans hsize).trans_eq (min_eq_right hle).symm, top_unique (he.ge.trans hle')⟩
  · intro t ht
    obtain ⟨s, hsize, hle⟩ := h.dual.cover t
    exact bot_unique (hle.trans (twoStage_dual_lower hR hS s (hsize.trans_lt ht)).le)

end TopologyByExample.Forcing.BooleanRelation
