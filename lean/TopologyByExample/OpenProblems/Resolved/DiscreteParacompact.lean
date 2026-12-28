/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.DiscreteChains
public import TopologyByExample.Theorems.Paracompactness
import Mathlib.SetTheory.Ordinal.Basic
import Mathlib.Tactic.Choose

/-!
# Countable paracompactness and discrete Lindelöfness

Arhangel'skii's argument reduces a well-ordered cover to countably many
initial segments. Countable paracompactness then gives a closed cover
subordinate to those segments, on each of which cardinal induction
finishes the proof.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.DiscreteCp

variable {X : Type} [TopologicalSpace X] [CountablyParacompactSpace X]

private theorem closed_cover [Nonempty X] {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S))
    (V : I → Set X) (ho : ∀ i, IsOpen (V i))
    (hm : Monotone V) (hc : ∀ x, ∃ i, x ∈ V i) :
    ∃ (F : ℕ → Set X) (e : ℕ → I), (∀ n, IsClosed (F n)) ∧
      (∀ n, F n ⊆ V (e n)) ∧ ∀ x, ∃ n, x ∈ F n := by
  classical
  obtain ⟨s, hs, h⟩ := chain_subcover hd V ho hm hc
  have hne : s.Nonempty := by
    obtain ⟨i, hi, -⟩ := h (Classical.arbitrary X)
    exact ⟨i, hi⟩
  obtain ⟨d, rfl⟩ := hs.exists_eq_range hne
  let e (n : ℕ) : I := Nat.rec (d 0) (fun i a ↦ max a (d (i+1))) n
  have he : Monotone e := monotone_nat_of_le_succ fun n ↦ le_max_left (e n) (d (n+1))
  have hd' (n : ℕ) : d n ≤ e n := by
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_right (e n) (d (n+1))
  let C (n : ℕ) := (V (e n))ᶜ
  have hem : ⋂ n, C n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := h x
    exact (mem_iInter.mp hx n) (hm (hd' n) hn)
  obtain ⟨G, hg, hs', -, he'⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      (F := C) (fun n ↦ (ho _).isClosed_compl)
      (fun _ _ hle ↦ compl_subset_compl.mpr (hm (he hle))) hem
  refine ⟨fun n ↦ (G n)ᶜ, e, fun n ↦ (hg _).isClosed_compl, ?_, fun x ↦ ?_⟩
  · intro n
    simpa only [C, compl_compl] using compl_subset_compl.mpr (hs' n)
  by_contra! hn
  exact eq_empty_iff_forall_notMem.mp he' x (mem_iInter.mpr fun n ↦
    subset_closure (by simpa using hn n))

private theorem cover
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S))
    {I : Type} (U : I → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ s : Set I, s.Countable ∧ ∀ x, ∃ i ∈ s, x ∈ U i := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨∅, countable_empty, fun x ↦ isEmptyElim x⟩
  | inr h =>
    cases finite_or_infinite I with
    | inl hf =>
      refine ⟨univ, to_countable _, fun x ↦ ?_⟩
      obtain ⟨i, hi⟩ := hc x
      exact ⟨i, mem_univ _, hi⟩
    | inr hi =>
      obtain ⟨l, w, hw⟩ := exists_ord_eq_type_lt I
      let V (i : I) := ⋃ j : Iic i, U j
      have hm : Monotone V := by
        intro i j hij x hx
        obtain ⟨k, hk⟩ := mem_iUnion.mp hx
        exact mem_iUnion.mpr ⟨⟨k, k.property.trans hij⟩, hk⟩
      have hv (x) : ∃ i, x ∈ V i := by
        obtain ⟨i, hi⟩ := hc x
        exact ⟨i, mem_iUnion.mpr ⟨⟨i, le_rfl⟩, hi⟩⟩
      obtain ⟨F, e, hF, hs, he⟩ :=
        closed_cover hd V (fun _ ↦ isOpen_iUnion fun _ ↦ ho _) hm hv
      have small (n : ℕ) : ∃ t : Set I, t.Countable ∧ ∀ x ∈ F n, ∃ i ∈ t, x ∈ U i := by
        let W (j : Iic (e n)) := U j ∪ (F n)ᶜ
        have hW (x : X) : ∃ j, x ∈ W j := by
          by_cases hx : x ∈ F n
          · obtain ⟨j, hj⟩ := mem_iUnion.mp (hs n hx)
            exact ⟨j, Or.inl hj⟩
          exact ⟨⟨e n, le_rfl⟩, Or.inr hx⟩
        obtain ⟨s, hsc, hsub⟩ := cover hd W
          (fun j ↦ (ho _).union (hF n).isOpen_compl) hW
        refine ⟨Subtype.val '' s, hsc.image _, fun x hx ↦ ?_⟩
        obtain ⟨j, hj, hjx⟩ := hsub x
        exact ⟨j, ⟨j, hj, rfl⟩, hjx.resolve_right (fun h ↦ h hx)⟩
      choose t ht ht' using small
      refine ⟨⋃ n, t n, countable_iUnion ht, fun x ↦ ?_⟩
      obtain ⟨n, hn⟩ := he x
      obtain ⟨i, hti, hi⟩ := ht' n x hn
      exact ⟨i, mem_iUnion.mpr ⟨n, hti⟩, hi⟩
termination_by #I
decreasing_by exact mk_Iic_lt (e n) hw (aleph0_le_mk _)

/-- In a countably paracompact space discrete Lindelöfness implies Lindelöfness. -/
public theorem lindelof
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S)) :
    LindelofSpace X := by
  constructor
  refine isLindelof_iff_countable_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨s, hs, h⟩ := cover hd U ho (fun x ↦ mem_iUnion.mp (hc (mem_univ x)))
  refine ⟨s, hs, fun x _ ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := h x
  exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩

end TopologyByExample.OpenProblems.Resolved.DiscreteCp
