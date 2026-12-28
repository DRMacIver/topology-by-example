/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tukey

/-!
# Two successive challenges in a Boolean relational system

To meet the dual of the sequential relation one must escape the first
challenge, then a second challenge which can depend on the first answer.
For infinite minima both endpoints are unchanged. This supplies the
comparison needed when a single-step reduction would require predicting
the second challenge before the first answer is available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.BooleanRelation

open Cardinal

variable {B : Type u} [CompleteBooleanAlgebra B] {X Y X' Y' : Type v}
variable {R : X → Y → B} {S : X' → Y' → B} {κ : Cardinal.{v}}

/-- Two successive challenges for the dual system. -/
def sequential (S : X' → Y' → B) (x : X' × X') (y : Y' × (X' → Y')) : B :=
  S x.1 y.1 ⊔ S x.2 (y.2 x.1)

theorem sequential_first (S : X' → Y' → B) : Tukey (sequential S) S :=
  ⟨Prod.fst, fun y => (y, fun _ => y), fun _ _ => le_sup_left⟩

theorem Minimum.sequential (h : Minimum S κ) :
    Minimum (BooleanRelation.sequential S) κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    obtain ⟨t, ht, hle⟩ := (sequential_first S).cover s
    exact ⟨t, ht.trans hs, top_unique (he.ge.trans hle)⟩
  · intro s hs
    have h₀ : covers S (Prod.fst '' s) = ⊥ := h.lower _ (mk_image_le.trans_lt hs)
    refine bot_unique (le_trans ?_ h₀.le)
    refine le_iInf fun f => ?_
    have h₁ := h.lower ((fun y => y.2 f) '' s) (mk_image_le.trans_lt hs)
    rw [← sup_bot_eq (⨆ y ∈ Prod.fst '' s, S f y), ← h₁]
    unfold covers
    rw [sup_iInf_eq]
    refine le_iInf fun g => iInf_le_of_le (f, g) ?_
    refine iSup₂_le fun y hy => sup_le_sup ?_ ?_
    · exact le_iSup₂_of_le y.1 (Set.mem_image_of_mem _ hy) le_rfl
    · exact le_iSup₂_of_le (y.2 f) (Set.mem_image_of_mem (fun y => y.2 f) hy) le_rfl

/-- A square of a family of answers covers the dual sequential system
wherever the original family covers the dual system. -/
theorem cover_square (S : X' → Y' → B) (s : Set X') :
    ∃ t : Set (X' × X'), #t ≤ #s * #s ∧
      covers (dual S) s ≤ covers (dual (sequential S)) t := by
  let t : s × s → X' × X' := fun p => (p.1.val, p.2.val)
  refine ⟨Set.range t, mk_range_le.trans ?_, le_iInf fun y => ?_⟩
  · rw [mk_prod, lift_id]
  have hcov (y : Y') : covers (dual S) s ≤ ⨆ x ∈ s, (S x y)ᶜ := iInf_le _ y
  refine (le_inf (hcov y.1) le_rfl).trans ?_
  simp only [iSup_inf_eq]
  refine iSup₂_le fun f hf => (inf_le_inf_left _ (hcov (y.2 f))).trans ?_
  simp only [inf_iSup_eq]
  refine iSup₂_le fun g hg => le_iSup₂_of_le (f, g)
    (Set.mem_range.mpr ⟨(⟨f, hf⟩, ⟨g, hg⟩), rfl⟩) ?_
  rw [← compl_sup]
  exact le_rfl

theorem Minimum.dual_sequential (h : Minimum (dual S) κ) (hκ : ℵ₀ ≤ κ) :
    Minimum (dual (BooleanRelation.sequential S)) κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    obtain ⟨t, ht, hle⟩ := cover_square S s
    exact ⟨t, ht.trans (Cardinal.mul_le_of_le hκ hs hs), top_unique (he.ge.trans hle)⟩
  · intro s hs
    obtain ⟨t, ht, hle⟩ := (sequential_first S).dual.cover s
    exact bot_unique (hle.trans (h.lower t (ht.trans_lt hs)).le)

/-- Upper and lower bounds can come from different comparison systems
having the same known minimum. -/
theorem Minimum.between {X'' Y'' : Type v} {T : X'' → Y'' → B}
    (hS : Minimum S κ) (hT : Minimum T κ) (h : Tukey R S) (h' : Tukey T R) :
    Minimum R κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := hS.upper
    obtain ⟨t, ht, hle⟩ := h.cover s
    exact ⟨t, ht.trans hs, top_unique (he.ge.trans hle)⟩
  · intro s hs
    obtain ⟨t, ht, hle⟩ := h'.cover s
    exact bot_unique (hle.trans (hT.lower t (ht.trans_lt hs)).le)

end TopologyByExample.Forcing.BooleanRelation
