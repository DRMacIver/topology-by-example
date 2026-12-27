/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Shrink
public import Mathlib.Topology.Bases
import Mathlib.Order.Lattice.Nat
import Mathlib.Order.SuccPred.Nat
import Mathlib.Tactic.TypeStar

/-!
# Closed connections between two boundary contacts

Shrink a sequence of open connected sets towards a boundary contact.
Closed connected bridges between successive representatives form a
connected set accumulating only at the chosen contact outside the
original domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

variable [LocallyConnectedSpace X] [FirstCountableTopology X]

private theorem approach_sequence (h : Hereditary X) (hu : IsOpen U) (hc : IsConnected U)
    (hx : x ∈ closure U) (hn : x ∉ U) :
    ∃ W : ℕ → Set X, (∀ i, IsOpen (W i) ∧ IsConnected (W i) ∧ W i ⊆ U) ∧
      (∀ i, W (i + 1) ⊆ W i) ∧ ∀ V ∈ 𝓝 x, ∃ n, ∀ j ≥ n, W j ⊆ V := by
  obtain ⟨L, hl, hm⟩ := (𝓝 x).exists_antitone_basis
  let O := {V : Set X // IsOpen V ∧ IsConnected V ∧ V ⊆ U ∧ x ∈ closure V}
  have step (n : ℕ) (V : O) : ∃ W : O, W.val ⊆ V.val ∩ L n := by
    have hV : x ∉ V.val := fun e ↦ hn (V.property.2.2.1 e)
    have hxl : x ∈ interior (L n) := mem_interior_iff_mem_nhds.mpr (hl.mem_of_mem trivial)
    obtain ⟨W, hw, hwc, hs, hxw⟩ := h.approach V.property.1 V.property.2.1
      V.property.2.2.2 hV isOpen_interior hxl
    exact ⟨⟨W, hw, hwc, (hs.trans inter_subset_left).trans V.property.2.2.1, hxw⟩,
      hs.trans (inter_subset_inter_right _ interior_subset)⟩
  choose f hf using step
  let W (n : ℕ) : O := Nat.rec ⟨U, hu, hc, Subset.rfl, hx⟩ f n
  have hstep (n : ℕ) : (W (n + 1)).val ⊆ (W n).val ∩ L n := hf _ _
  refine ⟨fun n ↦ (W n).val,
    fun n ↦ ⟨(W n).property.1, (W n).property.2.1, (W n).property.2.2.1⟩,
    fun i ↦ (hstep i).trans inter_subset_left, fun V hv ↦ ?_⟩
  obtain ⟨n, _, hn'⟩ := hl.mem_iff.mp hv
  refine ⟨n + 1, fun j hj ↦ ?_⟩
  cases j with
  | zero => exact (Nat.not_succ_le_zero _ hj).elim
  | succ j =>
    exact ((hstep j).trans inter_subset_right).trans ((hm (Nat.le_of_succ_le_succ hj)).trans hn')

variable [T2Space X]

omit [LocallyConnectedSpace X] [FirstCountableTopology X] in
private theorem closure_approaching {K : ℕ → Set X} (hk : ∀ i, IsClosed (K i))
    (ht : ∀ V ∈ 𝓝 x, ∃ n, ∀ j ≥ n, K j ⊆ V) :
    closure (⋃ i, K i) ⊆ insert x (⋃ i, K i) := by
  intro y hy
  by_cases he : y = x
  · exact Or.inl he
  obtain ⟨V, W, hv, hw, hx, hyw, hd⟩ := t2_separation (Ne.symm he)
  obtain ⟨n, hn⟩ := ht V (hv.mem_nhds hx)
  have hc : IsClosed (⋃ i < n, K i) := by
    clear hn
    induction n with
    | zero => simp
    | succ n ih =>
      rw [biUnion_lt_succ]
      exact ih.union (hk n)
  have hs : (⋃ i, K i) ⊆ (⋃ i < n, K i) ∪ Wᶜ := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rcases lt_or_ge i n with e | e
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, e, hi⟩)
    · exact Or.inr (disjoint_left.mp hd (hn i e hi))
  have hm := closure_minimal hs (hc.union hw.isClosed_compl) hy
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (hm.resolve_right (fun h ↦ h hyw))
  exact Or.inr (mem_iUnion.mpr ⟨i, hi⟩)

variable [RegularSpace X]

private theorem closed_tip (h : Hereditary X) (hu : IsOpen U) (hc : IsConnected U)
    (hx : x ∈ closure U) :
    ∃ K, IsClosed K ∧ IsConnected K ∧ x ∈ K ∧ (K ∩ U).Nonempty ∧ K ⊆ insert x U := by
  by_cases hn : x ∈ U
  · exact ⟨{x}, isClosed_singleton, isConnected_singleton, rfl, ⟨x, rfl, hn⟩,
      singleton_subset_iff.mpr (mem_insert _ _)⟩
  obtain ⟨W, hw, hs, ht⟩ := approach_sequence h hu hc hx hn
  choose z hz using fun i ↦ (hw i).2.1.1
  choose K hk hkc ha hb hsub using fun i ↦
    closed_pair (hw i).1 (hw i).2.1 (hz i) (hs i (hz (i + 1)))
  have hu' : (⋃ i, K i) ⊆ U := iUnion_subset fun i ↦ (hsub i).trans (hw i).2.2
  have hm : x ∈ closure (⋃ i, K i) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨i, hi⟩ := ht V (hv.mem_nhds hxv)
    exact ⟨z i, hi i le_rfl (hz i), mem_iUnion.mpr ⟨i, ha i⟩⟩
  have ht' : ∀ V ∈ 𝓝 x, ∃ n, ∀ j ≥ n, K j ⊆ V := by
    intro V hv
    obtain ⟨n, hn'⟩ := ht V hv
    exact ⟨n, fun j hj ↦ (hsub j).trans (hn' j hj)⟩
  refine ⟨_, isClosed_closure, (IsConnected.iUnion_of_chain hkc
    (fun i ↦ ⟨z (i + 1), hb i, ha (i + 1)⟩)).closure, hm, ?_, ?_⟩
  · exact ⟨z 0, subset_closure (mem_iUnion.mpr ⟨0, ha 0⟩), (hw 0).2.2 (hz 0)⟩
  · exact (closure_approaching hk ht').trans (insert_subset_insert hu')

/-- A closed connected bridge between any two contacts of the same
open connected set, with no other points outside the set. -/
theorem Hereditary.closed_bridge (h : Hereditary X) (hu : IsOpen U) (hc : IsConnected U)
    (hx : x ∈ closure U) (hy : y ∈ closure U) :
    ∃ K, IsClosed K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K ∧ K ⊆ insert x (insert y U) := by
  obtain ⟨P, hp, hpc, hxp, ⟨a, hap, hau⟩, hs⟩ := closed_tip h hu hc hx
  obtain ⟨Q, hq, hqc, hyq, ⟨b, hbq, hbu⟩, ht⟩ := closed_tip h hu hc hy
  obtain ⟨L, hl, hlc, hal, hbl, hlu⟩ := closed_pair hu hc hau hbu
  refine ⟨P ∪ L ∪ Q, (hp.union hl).union hq,
    (hpc.union ⟨a, hap, hal⟩ hlc).union ⟨b, Or.inr hbl, hbq⟩ hqc, Or.inl (Or.inl hxp),
    Or.inr hyq, ?_⟩
  exact union_subset (union_subset (hs.trans (insert_subset_insert (subset_insert _ _)))
    (hlu.trans ((subset_insert _ _).trans (subset_insert _ _)))) (ht.trans (subset_insert _ _))

end TopologyByExample.HlcDimension
