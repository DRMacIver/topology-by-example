/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.Density
public import TopologyByExample.Forcing.Cichon.Preparation.Generic
import Mathlib.Data.Finset.Union

/-!
# Countable covers of the three stem orders

The localization order has a dense union of linked classes. It suffices to
lengthen the stem until the union of any two sets of guards in its class
fits. For the other two orders no lengthening is needed and all the classes
are centered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem ccc (i : Fin 4) (s : Set (RealName B)) : (step i s).Linked := by
  classical
  obtain ⟨code, hcode⟩ := exists_injective_nat (List ℕ)
  let ample (a : Label i s) := 2 * a.guards.card ≤ a.stem.length
  have hd : Label.Dense ample := by
    refine Label.dense_of_long fun a => ⟨2 * a.guards.card, fun b hb hn => ?_⟩
    exact ⟨b, by simpa only [ample, hb] using hn, (step i s).refl b⟩
  refine ⟨fun a n => if ample a ∧ code a.stem = n then ⊤ else ⊥, ?_, ?_⟩
  · intro a
    apply top_unique
    dsimp only
    conv_lhs => rw [← hd a]
    refine iSup₂_le fun b hb => le_iSup_of_le b (le_inf le_rfl ?_)
    exact le_iSup_of_le (code b.stem) (by rw [ite_eq_left ⟨hb, rfl⟩]; exact le_top)
  · intro a b n
    dsimp only
    split_ifs with ha hb
    · have h := hcode (ha.2.trans hb.2.symm)
      have hcard : (a.guards ∪ b.guards).card ≤ a.stem.length := by
        have ha' := ha.1
        have hb' := hb.1
        unfold ample at ha' hb'
        rw [← h] at hb'
        exact (Finset.card_union_le _ _).trans (by omega)
      let c : Label i s := ⟨a.stem, a.guards ∪ b.guards, fun _ => hcard⟩
      refine le_iSup_of_le c (le_inf ?_ ?_)
      · exact le_trans le_top (Label.compare_of_same_stem (a := c) (b := a)
          rfl Finset.subset_union_left).ge
      · exact le_trans le_top (Label.compare_of_same_stem (a := c) (b := b)
          h Finset.subset_union_right).ge
    all_goals simp

theorem centered (i : Fin 4) (s : Set (RealName B)) (hi : 2 ≤ i) : (step i s).Centered := by
  classical
  obtain ⟨code, hcode⟩ := exists_injective_nat (List ℕ)
  refine ⟨fun a => code a.stem, ?_⟩
  intro ι r a h
  apply top_unique
  rcases r.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
  · exact le_iSup_of_le 0 (by simp)
  let c : Label i s := ⟨(a k).stem, r.biUnion fun j => (a j).guards, by omega⟩
  refine le_iSup_of_le c (le_iInf₂ fun j hj => ?_)
  exact (Label.compare_of_same_stem (a := c) (b := a j)
    (hcode (h k hk j hj)) (fun _ hx => Finset.mem_biUnion.mpr ⟨j, hj, hx⟩)).ge

end TopologyByExample.Forcing.Preparation.Stem
