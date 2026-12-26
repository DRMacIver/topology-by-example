/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import TopologyByExample.Forcing.Boolean.Mixing

/-!
# Mixing names for reals

A family of Baire reals prescribed on disjoint Boolean pieces has a
simultaneous representative. The family can have any cardinality. A
default value on the unused region makes each partition total.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

open Preparation

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

variable {ι : Type v} {b : ι → B}

private theorem partition (h : Pairwise fun i j => Disjoint (b i) (b j))
    (ht : (⨆ i, b i) = ⊤) (x : ι → NatName B) :
    ∃ y : NatName B, ∀ i k, b i ⊓ (x i).val k ≤ y.val k := by
  let a (k : ℕ) := ⨆ i, b i ⊓ (x i).val k
  have he : (⨆ k, a k) = ⊤ := by
    unfold a
    rw [iSup_comm]
    simp only [← inf_iSup_eq, NatName.total, inf_top_eq, ht]
  have hd : Pairwise fun k l => Disjoint (a k) (a l) := by
    intro k l hkl
    rw [disjoint_iff_inf_le]
    unfold a
    rw [iSup_inf_eq]
    refine iSup_le fun i => ?_
    rw [inf_iSup_eq]
    refine iSup_le fun j => ?_
    rcases eq_or_ne i j with rfl | hij
    · exact (inf_le_inf inf_le_right inf_le_right).trans ((x i).disjoint hkl).le_bot
    · exact (inf_le_inf inf_le_left inf_le_left).trans (h hij).le_bot
  exact ⟨⟨a, he, hd⟩, fun i k => le_iSup (fun j => b j ⊓ (x j).val k) i⟩

/-- The mixing lemma for Baire names, even for a nonmaximal antichain. -/
theorem mixReal (h : Pairwise fun i j => Disjoint (b i) (b j)) (x : ι → RealName B) :
    ∃ y : RealName B, ∀ i, b i ≤ realEq (x i) y := by
  let d : Option ι → B := (Option.elim · (⨆ i, b i)ᶜ b)
  have hd : Pairwise fun i j => Disjoint (d i) (d j) := by
    intro i j hij
    cases i <;> cases j
    · exact (hij rfl).elim
    · exact (le_iSup b _).disjoint_compl_right.symm
    · exact (le_iSup b _).disjoint_compl_right
    · exact h (fun he => hij (congrArg some he))
  have ht : (⨆ i, d i) = ⊤ :=
    top_unique ((compl_sup_eq_top (x := ⨆ i, b i)).ge.trans <|
      sup_le (le_iSup d none) (iSup_le fun i => le_iSup d (some i)))
  let z : Option ι → RealName B := (Option.elim · default x)
  choose y hy using fun n => partition hd ht (fun i => z i n)
  refine ⟨y, fun i => le_iInf fun n => ?_⟩
  calc
    b i = ⨆ k, b i ⊓ (x i n).val k := by rw [← inf_iSup_eq, NatName.total, inf_top_eq]
    _ ≤ _ := iSup_mono fun k => le_inf inf_le_right (hy n (some i) k)

end Cichon

end TopologyByExample.Forcing
