/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Topology.Baire.Lemmas

/-!
# The topology of dense open sets

The empty set and the dense open subsets of a space form a coarser topology. Its proper closed
subsets are the closed nowhere dense sets. If continuity on all closed nowhere dense sets implies
continuity for functions with two values, and the space is zero-dimensional, then the coarser
topology has the same homeomorphisms.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DenseOpen

/-- A copy of a space, which will carry the topology of dense open sets. -/
def Dop (Y : Type) : Type := Y

variable {Y : Type} [TopologicalSpace Y]

instance : TopologicalSpace (Dop Y) where
  IsOpen U := (show Set Y from U) = ∅ ∨ IsOpen (show Set Y from U) ∧ Dense (show Set Y from U)
  isOpen_univ := .inr ⟨isOpen_univ, dense_univ⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact .inl (subset_empty_iff.mp (inter_subset_left.trans hU.subset))
    rcases hV with hV | hV
    · exact .inl (subset_empty_iff.mp (inter_subset_right.trans hV.subset))
    exact .inr ⟨hU.1.inter hV.1, hU.2.inter_of_isOpen_left hV.2 hU.1⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, (show Set Y from U).Nonempty
    · obtain ⟨U, hU, hne⟩ := h
      refine .inr ⟨isOpen_sUnion fun V hV ↦ ?_, ?_⟩
      · rcases hS V hV with h | h
        · exact h ▸ isOpen_empty
        · exact h.1
      · exact ((hS U hU).resolve_left hne.ne_empty).2.mono (subset_sUnion_of_mem hU)
    · push Not at h
      exact .inl (sUnion_eq_empty.mpr h)

/-- The identity as a map to the coarser topology. -/
def toDop (y : Y) : Dop Y := y

/-- The identity as a map from the coarser topology. -/
def ofDop (y : Dop Y) : Y := y

theorem isOpen_iff {U : Set (Dop Y)} :
    IsOpen U ↔ toDop ⁻¹' U = ∅ ∨ IsOpen (toDop ⁻¹' U) ∧ Dense (toDop ⁻¹' U) := Iff.rfl

theorem continuous_toDop : Continuous (toDop : Y → Dop Y) :=
  ⟨fun U hU ↦ by
    rcases isOpen_iff.mp hU with h | h
    · rw [h]
      exact isOpen_empty
    · exact h.1⟩

/-- Closed nowhere dense sets are closed in the coarser topology. -/
theorem isClosed_of_nowhereDense {N : Set Y} (hN : IsClosed N) (hi : interior N = ∅) :
    IsClosed (ofDop ⁻¹' N : Set (Dop Y)) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact .inr ⟨hN.isOpen_compl, interior_eq_empty_iff_dense_compl.mp hi⟩

/-- The proper closed sets of the coarser topology are nowhere dense. -/
theorem nowhereDense_of_isClosed {C : Set (Dop Y)} (hC : IsClosed C) (hne : C ≠ univ) :
    IsClosed (toDop ⁻¹' C) ∧ interior (toDop ⁻¹' C) = ∅ := by
  refine ⟨hC.preimage continuous_toDop, ?_⟩
  rcases isOpen_iff.mp hC.isOpen_compl with h | h
  · exact (hne (compl_empty_iff.mp h)).elim
  · exact interior_eq_empty_iff_dense_compl.mpr h.2

/-- A homeomorphism is a homeomorphism for the coarser topology. -/
def lift (e : Y ≃ₜ Y) : Dop Y ≃ₜ Dop Y where
  toFun y := toDop (e (ofDop y))
  invFun y := toDop (e.symm (ofDop y))
  left_inv y := e.symm_apply_apply y
  right_inv y := e.apply_symm_apply y
  continuous_toFun := ⟨fun U hU ↦ by
    rcases isOpen_iff.mp hU with h | h
    · exact isOpen_iff.mpr (.inl (congrArg (fun s : Set Y ↦ e ⁻¹' s) h))
    · exact isOpen_iff.mpr (.inr ⟨h.1.preimage e.continuous, h.2.preimage e.isOpenMap⟩)⟩
  continuous_invFun := ⟨fun U hU ↦ by
    rcases isOpen_iff.mp hU with h | h
    · exact isOpen_iff.mpr (.inl (congrArg (fun s : Set Y ↦ e.symm ⁻¹' s) h))
    · exact isOpen_iff.mpr
        (.inr ⟨h.1.preimage e.symm.continuous, h.2.preimage e.symm.isOpenMap⟩)⟩

@[simp] theorem lift_apply (e : Y ≃ₜ Y) (y : Y) : lift e (toDop y) = toDop (e y) := rfl

/-- Functions with two values are continuous if they are continuous on closed nowhere dense
sets. -/
def Generated (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ f : Y → Bool, (∀ N : Set Y, IsClosed N → interior N = ∅ → ContinuousOn f N) → Continuous f

private theorem continuous_of_generated [ZeroDimensionalSpace Y] (h : Generated Y)
    (e : Dop Y ≃ₜ Dop Y) : Continuous fun y : Y ↦ ofDop (e (toDop y)) := by
  classical
  refine isTopologicalBasis_isClopen.continuous_iff.mpr fun U hU ↦ ?_
  have key (V : Set Y) (hV : IsClosed V) (N : Set Y) (hN : IsClosed N) (hi : interior N = ∅) :
      IsClosed ((fun y : Y ↦ ofDop (e (toDop y))) ⁻¹' V ∩ N) := by
    rcases isEmpty_or_nonempty Y with hY | hY
    · rw [Set.eq_empty_of_isEmpty (_ ∩ N)]
      exact isClosed_empty
    have h1 : IsClosed (e.symm ⁻¹' (ofDop ⁻¹' N)) :=
      (isClosed_of_nowhereDense hN hi).preimage e.symm.continuous
    have h2 : e.symm ⁻¹' (ofDop ⁻¹' N) ≠ univ := by
      intro h2
      have h3 : N = univ := eq_univ_of_forall fun y ↦ by
        have : e (toDop y) ∈ e.symm ⁻¹' (ofDop ⁻¹' N) := h2 ▸ mem_univ _
        rwa [mem_preimage, e.symm_apply_apply] at this
      rw [h3, interior_univ] at hi
      exact univ_nonempty.ne_empty hi
    obtain ⟨h3, h4⟩ := nowhereDense_of_isClosed h1 h2
    have h5 := isClosed_of_nowhereDense (h3.inter hV)
      (subset_empty_iff.mp ((interior_mono inter_subset_left).trans h4.subset))
    have h6 := (h5.preimage e.continuous).preimage continuous_toDop
    convert h6 using 1
    ext y
    change _ ∧ _ ↔ ofDop (e.symm (e (toDop y))) ∈ N ∧ ofDop (e (toDop y)) ∈ V
    rw [e.symm_apply_apply]
    exact and_comm
  have h1 : Continuous fun y : Y ↦ decide (ofDop (e (toDop y)) ∈ U) := by
    refine h _ fun N hN hi ↦ continuousOn_iff_isClosed.mpr fun t _ ↦ ?_
    refine ⟨(fun y : Y ↦ decide (ofDop (e (toDop y)) ∈ U)) ⁻¹' t ∩ N, ?_, by
      rw [inter_assoc, inter_self]⟩
    have h2 : (fun y : Y ↦ decide (ofDop (e (toDop y)) ∈ U)) ⁻¹' t =
        (fun y : Y ↦ ofDop (e (toDop y))) ⁻¹' ((fun y ↦ decide (y ∈ U)) ⁻¹' t) := rfl
    rw [h2]
    refine key _ (IsClosed.preimage ?_ (isClosed_discrete t)) N hN hi
    refine (continuous_bool_rng true).mpr ?_
    convert (show IsClopen U from hU) using 1
    ext y
    simp
  have h2 := (isOpen_discrete {true}).preimage h1
  convert h2 using 1
  ext y
  simp

/-- The coarser topology has no new homeomorphisms. -/
theorem exists_lift [ZeroDimensionalSpace Y] (h : Generated Y) (e : Dop Y ≃ₜ Dop Y) :
    ∃ e' : Y ≃ₜ Y, e = lift e' :=
  ⟨{ toFun := fun y ↦ ofDop (e (toDop y))
     invFun := fun y ↦ ofDop (e.symm (toDop y))
     left_inv := fun y ↦ e.symm_apply_apply y
     right_inv := fun y ↦ e.apply_symm_apply y
     continuous_toFun := continuous_of_generated h e
     continuous_invFun := continuous_of_generated h e.symm }, Homeomorph.ext fun _ ↦ rfl⟩

/-- In a zero-dimensional homogeneous Hausdorff space two points can be exchanged by a
homeomorphism that moves points only between given neighbourhoods of the two points. -/
theorem exists_exchange [T2Space Y] [ZeroDimensionalSpace Y] [HomogeneousSpace Y] {a b : Y}
    (hab : a ≠ b) {V W : Set Y} (hV : IsOpen V) (hW : IsOpen W) (ha : a ∈ V) (hb : b ∈ W) :
    ∃ e : Y ≃ₜ Y, e a = b ∧ ∀ y, e y = y ∨ y ∈ V ∧ e y ∈ W ∨ y ∈ W ∧ e y ∈ V := by
  obtain ⟨τ, hτ⟩ := HomogeneousSpace.out a b
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hab
  have hN : IsOpen (P ∩ V ∩ τ ⁻¹' (W ∩ Q)) :=
    (hP.inter hV).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show a ∈ P ∩ V ∩ τ ⁻¹' (W ∩ Q) from ⟨⟨haP, ha⟩, by rw [mem_preimage, hτ]; exact ⟨hb, hbQ⟩⟩) hN
  have hd : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    disjoint_left.mp hPQ (hAN hz').1.1 (hAN hz).2.2
  open OpenProblems.Solutions.ClopenTranslationSwap in
  refine ⟨clopenSwap τ A hA hd, by rw [clopenSwap_apply_of_mem _ _ _ _ haA, hτ], fun y ↦ ?_⟩
  open OpenProblems.Solutions.ClopenTranslationSwap in
  by_cases h1 : y ∈ A
  · rw [clopenSwap_apply_of_mem _ _ _ _ h1]
    exact .inr (.inl ⟨(hAN h1).1.2, (hAN h1).2.1⟩)
  by_cases h2 : τ.symm y ∈ A
  · have h3 : clopenSwap τ A hA hd y = τ.symm y := by simp [clopenSwap, h1, h2]
    rw [h3]
    refine .inr (.inr ⟨?_, (hAN h2).1.2⟩)
    have := (hAN h2).2.1
    rwa [τ.apply_symm_apply] at this
  · exact .inl (clopenSwap_apply_of_not_mem _ _ _ _ h1 h2)

end TopologyByExample.DenseOpen
