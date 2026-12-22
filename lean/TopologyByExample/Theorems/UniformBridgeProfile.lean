/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformBridgeTreeCover
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TreeIncidenceRealisation

/-!
# Cardinality and category of the uniform bridge tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Filter
open TopologyByExample.BiconnectedBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.UniformBridgeTree

/-- Each vertex is determined by an apex followed by finitely many row choices. -/
theorem size : #UniformBridgeTree = 𝔠 := by
  have hz : #Z = 𝔠 :=
    (mk_congr KnasterKuratowski.paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
  obtain ⟨i, _⟩ := ultra.nonempty_of_mem univ_mem
  refine le_antisymm ?_ (hz.ge.trans (mk_le_of_injective (row_injective (apex i) i)))
  have hi : #I ≤ 𝔠 := by
    change #(OmegaOne × ℕ) ≤ 𝔠
    simp only [lift_id, mk_prod, OrdinalCardinalities.omegaOne, mk_nat]
    exact (mul_le_mul' aleph_one_le_continuum aleph0_le_continuum).trans_eq continuum_mul_self
  let f : UniformBridgeTree → I × Z → UniformBridgeTree := fun w a ↦ row w a.1 a.2
  let g : I × List (I × Z) → UniformBridgeTree := fun a ↦ a.2.foldl f (apex a.1)
  have hg : Function.Surjective g := by
    intro x
    induction x with
    | apex j => exact ⟨(j, []), rfl⟩
    | child w j z ih =>
      obtain ⟨⟨k, l⟩, rfl⟩ := ih
      refine ⟨(k, l ++ [(j, z.val)]), ?_⟩
      simp only [g, List.foldl_append, List.foldl_cons, List.foldl_nil]
      exact row_ne _ _ z.property
  refine (mk_le_of_surjective hg).trans ?_
  simp only [lift_id, mk_prod]
  refine (mul_le_mul' hi ((mk_list_le_max _).trans (max_le aleph0_le_continuum ?_))).trans_eq
    continuum_mul_self
  simp only [lift_id, mk_prod, hz]
  exact (mul_le_mul' hi le_rfl).trans_eq continuum_mul_self

/-- Finite initial segments of the depth filtration are closed and nowhere dense. -/
theorem meagre : IsMeagre (univ : Set UniformBridgeTree) := by
  let A (n : ℕ) := {w : UniformBridgeTree | w.depth ≤ n}
  have hc (n : ℕ) : IsClosed (A n) := by
    refine isClosed_iff.mpr ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · by_cases h : w.depth + 1 ≤ n
      · have he : row w i ⁻¹' A n = Set.univ := by
          ext z
          by_cases hz : z = q <;> simp [A, hz, depth, h, row_ne]
        rw [he]
        exact isClosed_univ
      · have he : row w i ⁻¹' A n = {q} := by
          ext z
          by_cases hz : z = q <;> simp [A, hz, depth, h, row_ne]
        rw [he]
        exact isClosed_singleton
    · exact mem_of_superset univ_mem fun i _ ↦ by
        change row w i p ∉ A n
        rw [row_ne _ _ p_ne_q]
        exact fun h ↦ hw ((Nat.le_succ _).trans h)
  have hn (n : ℕ) : IsNowhereDense (A n) := by
    rw [IsNowhereDense, (hc n).closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    have he (m : ℕ) : ∃ y ∈ interior (A n), m ≤ depth y := by
      induction m with
      | zero => exact ⟨x, hx, Nat.zero_le _⟩
      | succ m ih =>
        obtain ⟨w, hw, hm⟩ := ih
        obtain ⟨i, hi⟩ := ultra.nonempty_of_mem ((isOpen_iff.mp isOpen_interior).2 w hw)
        refine ⟨row w i p, hi, ?_⟩
        rw [row_ne _ _ p_ne_q]
        exact Nat.succ_le_succ hm
    obtain ⟨y, hy, hm⟩ := he (n + 1)
    exact Nat.not_succ_le_self n (hm.trans (interior_subset hy))
  exact (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨depth x, Nat.le_refl _⟩

end TopologyByExample.UniformBridgeTree
