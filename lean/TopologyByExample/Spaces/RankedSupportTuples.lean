/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportPieces
import all TopologyByExample.Spaces.RankedSupports

/-!
# Countable approximations with a prescribed rank cutoff

Truncate an external tuple to a countable set of coordinates and
record the resulting labels. A finite test can then be met inside
that set while avoiding any finite list of exceptional labels.
For a fixed countable cutoff, group the tuples by the ranks recorded
up to that cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RankedSupports.Power

variable {m : ℕ} {V : Fin m → Label → Prop} {F : Set (Fin m → Label)}

/-- Simultaneous finite approximations preserving the ranks up to a cutoff. -/
@[expose] def Approximable (F : Set (Fin m → Label)) (C : Set Label) (θ : OmegaOne)
    (b : Fin m → Label) : Prop :=
  ∀ K : Set Label, K.Finite → ∃ u ∈ F, range u ⊆ C ∧ ∀ i,
    u i ∉ K ∧ EqOn (code (u i)) (code (b i)) K ∧
    min (rank (u i)) θ = min (rank (b i)) θ

private theorem witnesses (F : Set (Fin m → Label)) :
    ∃ M : Set Label, M.Countable ∧ (∀ a ∈ M, supp a ⊆ M) ∧
      ∀ K : Set Label, K.Finite → K ⊆ M → ∀ t ∈ F, (∀ i, t i ∉ K) →
        ∃ u ∈ F, range u ⊆ M ∧ ∀ i, u i ∉ K ∧ EqOn (code (u i)) (code (t i)) K := by
  choose! f hf hw using finite_witnesses F
  let g (K : Set Label) := f K ∪ ⋃ a ∈ K, supp a
  obtain ⟨M, hc, he⟩ := countable_hull g fun K hk ↦
    (hf K hk).union (hk.countable.biUnion fun _ _ ↦ countable_supp _)
  refine ⟨M, hc, fun a ha _ hd ↦ he {a} (finite_singleton a) (singleton_subset_iff.mpr ha)
    (Or.inr (mem_biUnion (mem_singleton _) hd)), fun K hk hs t ht hm ↦ ?_⟩
  obtain ⟨u, hu, hf', hm', hp⟩ := hw K hk t ht hm
  exact ⟨u, hu, hf'.trans (subset_union_left.trans (he K hk hs)), fun i ↦ ⟨hm' i, hp i⟩⟩

private theorem uniform_rank (hv : ∀ i, Rules (V i)) (hF : ∀ t ∈ F, ∀ i, V i (t i))
    (θ : OmegaOne) (hr : ∀ t ∈ F, ∀ u ∈ F, ∀ i, min (rank (u i)) θ = min (rank (t i)) θ) :
    ∃ C : Set Label, C.Countable ∧ ∀ t ∈ F, (∀ i, t i ∉ C) →
      ∃ b, range b ⊆ C ∧ (∀ i, V i (b i)) ∧ Approximable F C θ b := by
  obtain ⟨M, hc, hchild, hw⟩ := witnesses F
  by_cases hex : ∃ t ∈ F, ∀ i, t i ∉ M
  · obtain ⟨t, ht, hm⟩ := hex
    choose b hb hs hvalid using fun i ↦ (hv i).cut (hF t ht i) M
    refine ⟨M ∪ range b, hc.union (countable_range _), fun _ _ _ ↦
      ⟨b, subset_union_right, hvalid, fun K hk ↦ ?_⟩⟩
    obtain ⟨u, hu, huM, he⟩ := hw (K ∩ M) (hk.inter_of_left _) inter_subset_right
      t ht fun i h ↦ hm i h.2
    refine ⟨u, hu, huM.trans subset_union_left, fun i ↦
      ⟨fun h ↦ (he i).1 ⟨h, huM (mem_range_self i)⟩, ?_, by rw [hb, hr t ht u hu]⟩⟩
    intro d hd
    by_cases h : d ∈ M
    · rw [(he i).2 (show d ∈ K ∩ M from ⟨hd, h⟩)]
      exact Bool.eq_iff_iff.mpr (by simp only [code_true, hs, mem_inter_iff, h, and_true])
    have h' : d ∉ supp (u i) := fun hd' ↦ h (hchild _ (huM (mem_range_self i)) hd')
    exact Bool.eq_iff_iff.mpr (by simp only [code_true, hs, mem_inter_iff, h, h', and_false])
  exact ⟨M, hc, fun t ht hm ↦ (hex ⟨t, ht, hm⟩).elim⟩

/-- One countable set works for every rank pattern at a fixed cutoff. -/
theorem at_cutoff (hv : ∀ i, Rules (V i)) (hF : ∀ t ∈ F, ∀ i, V i (t i)) (θ : OmegaOne) :
    ∃ M : Set Label, M.Countable ∧ ∀ t ∈ F, (∀ i, t i ∉ M) →
      ∃ b, range b ⊆ M ∧ (∀ i, V i (b i)) ∧ Approximable F M θ b := by
  have : Countable (Iic θ) := (OmegaOne.countable_Iic θ).to_subtype
  let pat (t : Fin m → Label) (i : Fin m) : Iic θ :=
    ⟨min (rank (t i)) θ, mem_Iic.mpr (min_le_right _ _)⟩
  let G (p : Fin m → Iic θ) := {t ∈ F | pat t = p}
  have h (p) := uniform_rank (F := G p) hv (fun t ht ↦ hF t ht.1) θ
    (fun _ ht _ hu i ↦ congrArg Subtype.val (congrFun (hu.2.trans ht.2.symm) i))
  choose C hc hw using h
  refine ⟨⋃ p, C p, countable_iUnion hc, fun t ht hm ↦ ?_⟩
  have hs := subset_iUnion C (pat t)
  obtain ⟨b, hb, hvalid, he⟩ := hw (pat t) t ⟨ht, rfl⟩ (fun i hi ↦ hm i (hs hi))
  refine ⟨b, hb.trans hs, hvalid, fun K hk ↦ ?_⟩
  obtain ⟨u, hu, hsub, ha⟩ := he K hk
  exact ⟨u, hu.1, hsub.trans hs, ha⟩

end TopologyByExample.RankedSupports.Power
