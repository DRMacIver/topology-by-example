/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPaths
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Data.Set.Card

/-!
# Dense open sets counting occupied nodes at level one

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

/-- Nodes of length one outside any specified countable set abound. -/
theorem level_one {K : Set (Node I)} (h : K.Countable) :
    {t : Node I | t.1 = 1 ∧ t ∉ K}.Infinite := by
  intro hf
  let v (i : I) := seg (fun _ ↦ i) 1
  have hv : Function.Injective v := fun _ _ he ↦ seg_eq.mp he 0 Nat.zero_lt_one
  apply not_countable_univ (α := I)
  apply Set.MapsTo.countable_of_injOn _ hv.injOn (h.union hf.countable)
  intro i _
  exact or_iff_not_imp_left.mpr fun hi ↦ ⟨rfl, hi⟩

theorem large (n : ℕ) :
    IsOpen {x : Space B | n ≤ {t ∈ x.val | t.1 = 1}.ncard} ∧
      Dense {x : Space B | n ≤ {t ∈ x.val | t.1 = 1}.ncard} := by
  constructor
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    refine mem_of_superset ((box_clopen x (countable_support x)).isOpen.mem_nhds mem_box)
      fun y hy ↦ Nat.le_trans hx ?_
    exact ncard_le_ncard (fun t ht ↦ ⟨(hy t ht.1).mpr ht.1, ht.2⟩) (finite_level y 1)
  intro x
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds hu)
  obtain ⟨s, ht, he⟩ := (level_one (hk.union (countable_support x))).exists_subset_card_eq n
  let y : Space B := ⟨x.val ∆ (s : Set (Node I)),
    span_difference _ x.mem _ (finite_mem s.finite_toSet)⟩
  have hm : (s : Set (Node I)) ⊆ {t ∈ y.val | t.1 = 1} :=
    fun t h ↦ ⟨Or.inr ⟨h, fun ht' ↦ (ht h).2 (Or.inr ht')⟩, (ht h).1⟩
  refine ⟨y, hs ?_, he.symm.trans_le ((ncard_coe_finset s).symm.trans_le
    (ncard_le_ncard hm (finite_level y 1)))⟩
  intro t ht'
  have hn : t ∉ (s : Set (Node I)) := fun h ↦ (ht h).2 (Or.inl ht')
  exact ⟨fun h ↦ (h.resolve_right fun g ↦ hn g.1).1, fun h ↦ Or.inl ⟨h, hn⟩⟩

theorem not_baire : ¬BaireSpace (Space B) := by
  intro h
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ (large (B := B) n).1)
    (fun n ↦ (large n).2)).nonempty
  exact (Nat.lt_succ_self {t ∈ x.val | t.1 = 1}.ncard).not_ge (mem_iInter.mp hx _)

theorem no_gdelta (x : Space B) : ¬IsGδ ({x} : Set (Space B)) := by
  intro h
  obtain ⟨y, hy, he⟩ := mem_closure_iff.mp
    ((large ({t ∈ x.val | t.1 = 1}.ncard + 1)).2 x) _ (isOpen_of_isGδ h) (mem_singleton _)
  subst y
  exact (Nat.lt_succ_self _).not_ge he

end TopologyByExample.ThinBranch
