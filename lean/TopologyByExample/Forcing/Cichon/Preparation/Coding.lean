/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Cohen
public import TopologyByExample.Forcing.Cichon.Preparation.Profile
public import TopologyByExample.Forcing.Cichon.Thinning.Bookkeeping

/-!
# Uniform coding of the local orders

A coordinate can use the stem of a label directly for Cohen forcing, or
interpret its first tag as one of the labels of a local order. The latter
case is available as soon as we know that the local order fits the tag
space. A default Cohen step keeps the recursion total until ccc gives this
size estimate for the actual preceding forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

/-- Uniform ground labels. A list allows the empty code and single tags. -/
@[ext]
structure Letter (T : Type u) where
  /-- Cohen stem. -/
  word : List ℕ
  /-- A code for another local label. -/
  tags : List T

namespace Letter

variable {T L B C : Type u} [Zero L] [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable {κ : Cardinal.{u}}

instance : Zero (Letter T) := ⟨⟨[], []⟩⟩

theorem mk_le (hT : ℵ₀ ≤ #T) : #(Letter T) ≤ #T := by
  have hi : Function.Injective (fun a : Letter T => (a.word, a.tags)) :=
    fun _ _ he => Letter.ext (congrArg Prod.fst he) (congrArg Prod.snd he)
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, mk_list_eq_aleph0, lift_aleph0, lift_id']
  exact mul_le_of_le hT hT ((mk_list_le_max _).trans (max_le hT le_rfl))

theorem onto : Function.Surjective (word : Letter T → List ℕ) := fun w => ⟨⟨w, []⟩, rfl⟩

/-- Uniformly interpret an order whose labels can be enumerated by tags. -/
def decoder (h : #L ≤ #T) : Decoder (Letter T) L where
  read a := match a.tags with
    | [] => 0
    | k :: _ => Thinning.enumerator T 0 k
  zero := rfl
  onto a := by
    obtain ⟨k, hk⟩ := Thinning.enumerator_surjective (0 : L) h a
    exact ⟨⟨[], [k]⟩, hk⟩

/-- A Cohen coordinate on uniform labels. -/
def coin (T B : Type u) [CompleteBooleanAlgebra B] : Step (Letter T) B :=
  cohenStep B word rfl

theorem coin_linked (T B : Type u) [CompleteBooleanAlgebra B] : (coin T B).Linked := by
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (List ℕ)
  refine ⟨fun a n => if c a.word = n then ⊤ else ⊥, fun a => top_unique ?_, ?_⟩
  · refine le_iSup_of_le a ?_
    rw [Step.refl, top_inf_eq]
    exact le_iSup_of_le (c a.word) (by simp)
  · intro a b n
    dsimp only
    split_ifs with ha hb
    · refine le_iSup_of_le a ?_
      have he := hc (hb.trans ha.symm)
      simp only [coin, cohenStep, he, List.prefix_refl, ↓reduceIte, le_refl]
    all_goals simp

theorem coin_few (T B : Type u) [CompleteBooleanAlgebra B] (hκ : ℵ₀ < κ) :
    (coin T B).Few κ := by
  let c (w : List ℕ) : Letter T := ⟨w, []⟩
  refine ⟨c ∘ word, ?_, fun a b hab => ?_⟩
  · exact lt_of_le_of_lt (mk_le_aleph0_iff.mpr
      ((Set.countable_range c).mono (Set.range_comp_subset_range _ _)).to_subtype) hκ
  · have he : a.word = b.word := by
      simpa only [Function.comp_apply, c] using congrArg word hab
    change (if b.word <+: a.word then (⊤ : B) else ⊥) = ⊤
    rw [he, ite_eq_left (List.prefix_refl _)]

open Classical in
/-- Interpret a local order, defaulting to Cohen until the cardinal bound
is known. -/
def encode (T : Type u) (S : Step L B) : Step (Letter T) B :=
  if h : #L ≤ #T then (decoder h).step S else coin T B

theorem encode_eq (h : #L ≤ #T) (S : Step L B) : encode T S = (decoder h).step S :=
  dite_eq_left h

theorem encode_linked (T : Type u) {S : Step L B} (hc : S.Linked) : (encode T S).Linked := by
  unfold encode
  split
  · exact Decoder.linked _ hc
  · exact coin_linked _ _

theorem encode_generic {S : Step L B} (h : #L ≤ #T) {e : CompleteLatticeHom B C}
    {f : Letter T → C} (hf : (encode T S).Generic e f) :
    ∃ g : L → C, S.Generic e g := by
  rw [encode_eq h] at hf
  exact ⟨_, (decoder h).generic hf⟩

end Letter

end TopologyByExample.Forcing.Preparation
