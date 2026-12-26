/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Cohen
public import TopologyByExample.Forcing.Cichon.Preparation.Slaloms

/-!
# Escape from an independent window

A fresh Cohen coordinate escapes all four kinds of bounds named on a window
which omits it. For localization the width is allowed an arbitrary constant
factor, to accommodate the loss in subsequent projection arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

variable {B C : Type*} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- Simultaneously choose finitely many disjuncts on a positive value. -/
theorem choose_finite {ι κ : Type*} [Nonempty κ] (r : Finset ι) (v : B) (hv : v ≠ ⊥)
    (a : ι → κ → B) (h : ∀ i ∈ r, v ≤ ⨆ j, a i j) :
    ∃ w : B, w ≠ ⊥ ∧ w ≤ v ∧ ∃ f : ι → κ, ∀ i ∈ r, w ≤ a i (f i) := by
  classical
  induction r using Finset.induction_on with
  | empty => exact ⟨v, hv, le_rfl, fun _ => Classical.arbitrary κ, by simp⟩
  | @insert i r hi ih =>
    obtain ⟨u, hu, huv, f, hf⟩ := ih fun l hl => h l (Finset.mem_insert_of_mem hl)
    obtain ⟨j, hj⟩ : ∃ j, u ⊓ a i j ≠ ⊥ := by
      by_contra! hj
      apply hu
      rw [← inf_eq_left.mpr (huv.trans (h i (Finset.mem_insert_self _ _))), inf_iSup_eq]
      exact bot_unique (iSup_le fun j => (hj j).le)
    refine ⟨_, hj, inf_le_of_left_le huv, Function.update f i j, ?_⟩
    intro l hl
    rcases Finset.mem_insert.mp hl with rfl | hl'
    · rw [Function.update_self]
      exact inf_le_right
    rw [Function.update_of_ne (show l ≠ i by rintro rfl; exact hi hl')]
    exact inf_le_of_left_le (hf l hl')

theorem test_le_compl (x y : NatName B) (R : ℕ → ℕ → Prop)
    {i j : ℕ} (h : ¬R i j) : x.val i ⊓ NatName.test R x y ≤ (y.val j)ᶜ := by
  rw [NatName.test, inf_iSup_eq]
  refine iSup_le fun k => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun l => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun hkl => ?_
  by_cases hik : i = k
  · subst k
    have hl : l ≠ j := fun hlj => h (hlj ▸ hkl)
    exact inf_le_of_right_le (inf_le_of_right_le
      (le_compl_iff_disjoint_right.mpr (y.disjoint hl)))
  rw [← inf_assoc, disjoint_iff.mp (x.disjoint hik), bot_inf_eq]
  exact bot_le

theorem map_complement (e : CompleteLatticeHom B C) (a : B) : e aᶜ = (e a)ᶜ :=
  map_compl' e a

theorem map_clopenValue (e : CompleteLatticeHom B C) (y : RealName B) (s : ClopenPiece) :
    e (clopenValue y s) = clopenValue (mapReal e y) s := by
  simp only [clopenValue, map_iSup, map_iInf, map_bitValue]

theorem some_piece (y : RealName B) (n : ℕ) (v : B) (hv : v ≠ ⊥) :
    ∃ k, v ⊓ clopenValue y (piece n k).val ≠ ⊥ := by
  have hbit (j : Fin n) : v ≤ ⨆ b, bitValue y j b := by
    refine le_trans (b := bitValue y j false ⊔ bitValue y j true) ?_
      (sup_le (le_iSup _ false) (le_iSup _ true))
    simp only [bitValue, Bool.false_eq_true, ↓reduceIte, sup_compl_eq_top, le_top]
  obtain ⟨w, hw, hwv, f, hf⟩ := choose_finite Finset.univ v hv
    (fun j : Fin n => bitValue y j) (fun j _ => hbit j)
  let p : SmallPiece n := ⟨⟨n, {f}⟩, by simp⟩
  obtain ⟨k, hk⟩ := piece_onto n p
  refine ⟨k, fun h => hw (bot_unique ((le_inf hwv ?_).trans h.le))⟩
  rw [hk]
  exact le_iSup₂_of_le f (Finset.mem_singleton_self _) (le_iInf fun j => hf j (Finset.mem_univ _))

namespace Engine.Cohen

variable {I L : Type*} [Zero L] {d : Layout I} {E : Engine d L} {i : I} {s t : Window d}
variable (c : E.Cohen i) (h : s ≤ t) (hs : i ∉ s) (ht : i ∈ t)

include hs

theorem escape_test (R : ℕ → ℕ → ℕ → Prop) (hR : ∀ n j, ∃ k, ¬R n k j) (y : RealName (E.Val s)) :
    (tailValue fun n => NatName.test (R n) (c.read ht n) (mapReal (E.emb h) y n)) = ⊥ := by
  refine bot_unique (iSup_le fun N => ?_)
  by_contra hn
  obtain ⟨p, hp⟩ := exists_basic (ne_of_not_le hn)
  let n := max N (c.word (p i)).length
  have hp' := hp.trans (iInf₂_le n (le_max_left _ _))
  have hall (j : ℕ) : E.basic s p ≤ ((y n).val j)ᶜ := by
    obtain ⟨k, hk⟩ := hR n j
    refine c.free h hs ht (le_max_right N _) k ?_
    rw [map_complement]
    rw [inf_comm]
    exact (inf_le_inf_left _ hp').trans (test_le_compl _ _ _ hk)
  apply E.basic_ne_bot s p
  exact bot_unique (by simpa only [← compl_iSup, (y n).total, compl_top] using le_iInf hall)

theorem escape_narrow (φ : ℕ → ℕ → E.Val s) {m : ℕ} (hφ : Narrow φ m) :
    tailValue (caught (c.read ht) (fun n k => E.emb h (φ n k))) = ⊥ := by
  refine bot_unique (iSup_le fun N => ?_)
  by_contra hn
  obtain ⟨p, hp⟩ := exists_basic (ne_of_not_le hn)
  let n := max N (c.word (p i)).length
  have hp' := hp.trans (iInf₂_le n (le_max_left _ _))
  have hall (k : ℕ) : E.basic s p ≤ φ n k := by
    refine c.free h hs ht (le_max_right N _) k ?_
    rw [inf_comm]
    exact (inf_le_inf_left _ hp').trans (val_inf_caught_le _ _ _ _)
  apply E.basic_ne_bot s p
  have hh := hφ n (Finset.range (m * (n + 1) + 1)) (by rw [Finset.card_range]; omega)
  exact bot_unique ((le_iInf₂ fun k _ => hall k).trans hh.le)

theorem escape_null (y : RealName (E.Val s)) : escape 1 (c.read ht) (mapReal (E.emb h) y) := by
  unfold escape
  change tailValue (fun n => (hit (c.read ht) (mapReal (E.emb h) y) n)ᶜ) = ⊥
  refine bot_unique (iSup_le fun N => ?_)
  by_contra hn
  obtain ⟨p, hp⟩ := exists_basic (ne_of_not_le hn)
  let n := max N (c.word (p i)).length
  have hp' := hp.trans (iInf₂_le n (le_max_left _ _))
  obtain ⟨k, hk⟩ := some_piece y n (E.basic s p) (E.basic_ne_bot _ _)
  apply hk
  apply disjoint_iff.mp
  apply le_compl_iff_disjoint_right.mp
  refine c.free h hs ht (le_max_right N _) k ?_
  rw [map_complement, map_clopenValue]
  refine le_compl_iff_disjoint_right.mpr (disjoint_iff_inf_le.mpr ?_)
  rw [inf_assoc]
  exact disjoint_iff_inf_le.mp (le_compl_iff_disjoint_right.mp hp' |>.mono_right
    (le_iSup_of_le k le_rfl))

theorem fresh (j : Fin 4) (y : RealName (E.Val s)) :
    escape j (c.read ht) (mapReal (E.emb h) y) := by
  match j with
  | 0 =>
    refine c.escape_test h hs ht (fun n i j => i ∈ (slalom n j).val) ?_ y
    intro n j
    let s' := (slalom n j).val
    obtain ⟨k, _, hk⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (s := s') (t := Finset.range (s'.card + 1)) (by rw [Finset.card_range]; omega)
    exact ⟨k, hk⟩
  | 1 => exact c.escape_null h hs ht y
  | 2 => exact c.escape_test h hs ht (fun _ => (· ≤ ·)) (fun _ a => ⟨a + 1, by omega⟩) y
  | 3 => exact c.escape_test h hs ht (fun _ => (· ≠ ·)) (fun _ a => ⟨a, by simp⟩) y

theorem different (y : RealName (E.Val s)) : realEq (c.read ht) (mapReal (E.emb h) y) = ⊥ := by
  have hr := c.fresh h hs ht 2 y
  refine bot_unique (le_trans ?_ hr.le)
  change realEq _ _ ≤ tailValue _
  refine le_iSup_of_le 0 (le_iInf₂ fun n _ => ?_)
  refine le_trans (iInf_le _ n) (iSup_le fun k => ?_)
  exact le_iSup_of_le k (le_iSup₂_of_le k le_rfl le_rfl)

end Engine.Cohen

end TopologyByExample.Forcing.Preparation
