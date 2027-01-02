/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsDecisions
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite sequences and discrete powers in a transitive model

Finite conditions are graphs of functions on finite ordinals. Extension
of conditions is reverse inclusion. Every branch gives a filter of its
finite initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X s t E x y n m : ZFSet.{u}}

/-- Countable power of the alphabet I in V. -/
abbrev branches (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  funsIn V ZFSet.omega I

theorem branches_mem (hI : I ∈ V) : branches V I ∈ V := funsIn_mem omega_mem hI

theorem mem_branches (hI : I ∈ V) :
    x ∈ branches V I ↔ x ∈ V ∧ ZFSet.IsFunc ZFSet.omega I x := mem_funsIn omega_mem hI

theorem empty_seq (I : ZFSet.{u}) : ∅ ∈ finSeqs I :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ZFSet.empty_subset _,
    fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩

/-- The collapse forcing on the alphabet I. -/
def prefixPoset (hI : I ∈ V) : ForcingPoset V :=
  supersetPoset (finSeqs_mem_of_mem hI) (empty_seq I) fun _ _ ↦ ZFSet.empty_subset _

theorem prefixPoset_le (hI : I ∈ V) :
    (prefixPoset hI).Le t s ↔ t ∈ finSeqs I ∧ s ∈ finSeqs I ∧ s ⊆ t := supersetPoset_le

/-- Dense among all finite sequences. -/
def DenseSeq (I E : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSeqs I, ∃ t ∈ finSeqs I, s ⊆ t ∧ t ∈ E

theorem denseSeq_iff (hI : I ∈ V) : DenseSeq I E ↔ (prefixPoset hI).IsDense E :=
  ⟨fun h s hs ↦ let ⟨t, ht, hst, hte⟩ := h s hs
    ⟨t, hte, (prefixPoset_le hI).mpr ⟨ht, hs, hst⟩⟩,
   fun h s hs ↦ let ⟨t, hte, ht⟩ := h s hs
    ⟨t, ht.mem_left, ((prefixPoset_le hI).mp ht).2.2, hte⟩⟩

/-- The branch has an initial segment belonging to E. -/
def Through (I E x : ZFSet.{u}) : Prop := ∃ s ∈ finSeqs I, s ⊆ x ∧ s ∈ E

/-- The branch meets every dense set belonging to H. -/
def GenericBranch (I H x : ZFSet.{u}) : Prop :=
  ∀ E ∈ H, DenseSeq I E → Through I E x

theorem prefix_mem (hx : ZFSet.IsFunc ZFSet.omega I x) (hn : n ∈ ZFSet.omega) :
    restrict x n ∈ finSeqs I :=
  mem_finSeqs.mpr ⟨n, hn, isFunc_restrict_of_subset hx (isOrdinal_omega.isTransitive _ hn)⟩

theorem prefix_same (hx : ZFSet.IsFunc ZFSet.omega I x)
    (hy : ZFSet.IsFunc ZFSet.omega I y) (hn : n ∈ ZFSet.omega) :
    Same n x y ↔ restrict x n ⊆ y := by
  have hs := isOrdinal_omega.isTransitive _ hn
  constructor
  · intro h p hp
    obtain ⟨i, hi, a, -, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_restrict_of_subset hx hs).1 hp)
    exact (pair_mem_iff_apply_eq hy (hs hi)).mpr ((h _ hi).symm.trans
      ((pair_mem_iff_apply_eq hx (hs hi)).mp (pair_mem_restrict.mp hp).1))
  intro h i hi
  exact ((pair_mem_iff_apply_eq hy (hs hi)).mp (h (pair_mem_restrict.mpr
    ⟨pair_apply_mem_of_isFunc hx (hs hi), hi⟩))).symm

theorem Same.prefix_eq (h : Same n x y) (hx : ZFSet.IsFunc ZFSet.omega I x)
    (hy : ZFSet.IsFunc ZFSet.omega I y) (hn : n ∈ ZFSet.omega) :
    restrict x n = restrict y n := by
  have hs := isOrdinal_omega.isTransitive _ hn
  refine isFunc_ext (isFunc_restrict_of_subset hx hs) (isFunc_restrict_of_subset hy hs) ?_
  intro i hi
  rw [apply_restrict (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hs hi) hi,
    apply_restrict (isFunction_of_isFunc hy) ((dom_eq_of_isFunc hy).symm ▸ hs hi) hi, h i hi]

theorem prefix_of_subset (hx : ZFSet.IsFunc ZFSet.omega I x)
    (hs : s ∈ finSeqs I) (h : s ⊆ x) : ∃ n ∈ ZFSet.omega, s = restrict x n := by
  obtain ⟨n, hn, hs⟩ := mem_finSeqs.mp hs
  have hsub := isOrdinal_omega.isTransitive _ hn
  refine ⟨n, hn, isFunc_ext hs (isFunc_restrict_of_subset hx hsub) ?_⟩
  intro i hi
  rw [apply_restrict (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hsub hi) hi]
  exact ((pair_mem_iff_apply_eq hx (hsub hi)).mp (h (pair_apply_mem_of_isFunc hs hi))).symm

/-- Extend a finite prefix when the space is inhabited. -/
theorem extend_prefix (hI : I ∈ V) (hx : x ∈ branches V I) (hs : s ∈ finSeqs I) :
    ∃ y ∈ branches V I, s ⊆ y := by
  have hsm := trans (finSeqs_mem_of_mem hI) hs
  obtain ⟨hxv, hxf⟩ := (mem_branches hI).mp hx
  obtain ⟨n, hn, hs⟩ := mem_finSeqs.mp hs
  have hnv : n ∈ V := trans omega_mem hn
  let R i t := (i ∈ n → t = apply s i) ∧ (i ∉ n → t = apply x i)
  have hd : Definable2 V R := by unfold R; zfdef
  obtain ⟨y, hy, hyf, hsel⟩ := exists_selector_of_definable omega_mem hI hd
    (fun i hi ↦ by
      by_cases h : i ∈ n
      · exact ⟨_, apply_mem_codomain hs h, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      exact ⟨_, apply_mem_codomain hxf hi, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩)
  refine ⟨y, (mem_branches hI).mpr ⟨hy, hyf⟩, fun p hp ↦ ?_⟩
  obtain ⟨i, hi, a, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hp)
  have hi' := isOrdinal_omega.mem_trans hi hn
  exact (pair_mem_iff_apply_eq hyf hi').mpr (((hsel i hi').1 hi).trans
    ((pair_mem_iff_apply_eq hs hi).mp hp))

theorem common_bound (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, n ⊆ l ∧ m ⊆ l := by
  rcases (isOrdinal_omega.mem hn).subset_total (isOrdinal_omega.mem hm) with h | h
  · exact ⟨m, hm, h, fun _ a ↦ a⟩
  exact ⟨n, hn, fun _ a ↦ a, h⟩

/-- Meeting a dense set of finite sequences is a dense open requirement. -/
theorem DenseSeq.through (h : DenseSeq I E) (hI : I ∈ V) :
    ∀ x ∈ branches V I, ∀ n ∈ ZFSet.omega, ∃ y ∈ branches V I, Same n x y ∧ Through I E y := by
  intro x hx n hn
  have hxf := ((mem_branches hI).mp hx).2
  obtain ⟨t, ht, hst, hte⟩ := h _ (prefix_mem hxf hn)
  obtain ⟨y, hy, hty⟩ := extend_prefix hI hx ht
  exact ⟨y, hy, (prefix_same hxf ((mem_branches hI).mp hy).2 hn).mpr (hst.trans hty),
    t, ht, hty, hte⟩

theorem Through.open_at (h : Through I E x) (hI : I ∈ V) (hx : x ∈ branches V I) :
    ∃ n ∈ ZFSet.omega, ∀ y ∈ branches V I, Same n x y → Through I E y := by
  obtain ⟨s, hs, hsx, hse⟩ := h
  have hxf := ((mem_branches hI).mp hx).2
  obtain ⟨n, hn, rfl⟩ := prefix_of_subset hxf hs hsx
  exact ⟨n, hn, fun _ hy hyx ↦ ⟨_, hs,
    (prefix_same hxf ((mem_branches hI).mp hy).2 hn).mp hyx, hse⟩⟩

end TopologyByExample.Forcing.UniversalBaire
