/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FinitePosetRefinement.Factors
public import Mathlib.Topology.Separation.Basic
import Mathlib.Data.Fintype.Pi

/-!
# The connected direct-factor test

A countable product of connected finite T₀ spaces is determined up to homeomorphism
by the requirement that every connected finite T₀ space be a direct factor. Such a
product absorbs any countable product of connected finite T₀ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Refinement

variable {I J A B : Type}

instance (P : PrimeOrder) : T0Space P.carrier := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

instance (P : PrimeOrder) : ConnectedSpace P.carrier := by
  have : PreconnectedSpace P.carrier := by
    apply preconnectedSpace_iff_clopen.mpr
    intro s hs
    rcases s.eq_empty_or_nonempty with he | ⟨x, hx⟩
    · exact Or.inl he
    right
    apply Set.eq_univ_iff_forall.mpr
    intro y
    apply P.connected (· ∈ s) _ x y hx
    intro a b hab
    exact ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.isOpen hab,
      fun hb ↦ by
        by_contra ha
        exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.isClosed.isOpen_compl hab ha hb⟩
  exact ⟨inferInstance⟩

/-- Every nonempty connected finite T₀ space occurs as a topological direct factor. -/
def UniversalFactors (A : Type) [TopologicalSpace A] : Prop :=
  ∀ (F : Type) [TopologicalSpace F] [Finite F] [T0Space F] [ConnectedSpace F],
    ∃ (B : Type) (_ : TopologicalSpace B), Nonempty (A ≃ₜ F × B)

theorem UniversalFactors.powers [TopologicalSpace A] (h : UniversalFactors A) :
    SplitsPowers A := by
  intro D n
  exact h (Fin n → D.carrier)

theorem UniversalFactors.transport [TopologicalSpace A] [TopologicalSpace B]
    (h : UniversalFactors A) (e : A ≃ₜ B) : UniversalFactors B := by
  intro F _ _ _ _
  obtain ⟨C, _, ⟨f⟩⟩ := h F
  exact ⟨C, inferInstance, ⟨e.symm.trans f⟩⟩

/-- Specialization orders turn a countable product of connected finite T₀ spaces
into a product of nontrivial finite connected indecomposables. -/
theorem decompose_connected_product [Countable I] (X : I → Type) [∀ i, TopologicalSpace (X i)]
    [∀ i, Finite (X i)] [∀ i, T0Space (X i)] [∀ i, ConnectedSpace (X i)] :
    ∃ (J : Type) (Y : J → PrimeOrder), Countable J ∧
      Nonempty ((∀ i, X i) ≃ₜ ∀ j, (Y j).carrier) := by
  let : ∀ i, PartialOrder (X i) := fun i ↦ specializationOrder (X i)
  have : ∀ i, Topology.IsUpperSet (X i) := by
    intro i
    constructor
    ext s
    rw [isOpen_iff_forall_specializes]
    change _ ↔ IsUpperSet s
    exact ⟨fun h x y hxy ↦ h y x hxy, fun h y x hyx ↦ h hyx⟩
  exact decompose_product X (fun i ↦ zigzagConnected_of_preconnected (X i))

/-- Testing only finite powers of indecomposables gives an abundant representation. -/
theorem abundant_representation [Countable I] (X : I → Type) [∀ i, TopologicalSpace (X i)]
    [∀ i, Finite (X i)] [∀ i, T0Space (X i)] [∀ i, ConnectedSpace (X i)]
    (hx : SplitsPowers (∀ i, X i)) :
    ∃ (J : Type) (Y : J → PrimeOrder), Countable J ∧ Abundant Y ∧
      Nonempty ((∀ i, X i) ≃ₜ ∀ j, (Y j).carrier) := by
  obtain ⟨J, Y, hj, ⟨e⟩⟩ := decompose_connected_product X
  refine ⟨J, Y, hj, abundant_of_topological_splitting Y ?_, ⟨e⟩⟩
  intro D n
  obtain ⟨B, _, ⟨f⟩⟩ := hx D n
  exact ⟨B, inferInstance, ⟨e.symm.trans f⟩⟩

variable [Countable I] [Countable J] (X : I → Type) (Y : J → Type)
  [∀ i, TopologicalSpace (X i)] [∀ i, Finite (X i)] [∀ i, T0Space (X i)]
  [∀ i, ConnectedSpace (X i)] [∀ j, TopologicalSpace (Y j)] [∀ j, Finite (Y j)]
  [∀ j, T0Space (Y j)] [∀ j, ConnectedSpace (Y j)]

/-- A product passing the power test absorbs any countable product of connected
finite T₀ spaces. -/
theorem connected_absorption (hx : SplitsPowers (∀ i, X i)) :
    Nonempty ((∀ i, X i) ≃ₜ (∀ j, Y j) × (∀ i, X i)) := by
  obtain ⟨K, U, hk, hu, ⟨e⟩⟩ := abundant_representation X hx
  obtain ⟨L, V, hl, ⟨f⟩⟩ := decompose_connected_product Y
  obtain ⟨g⟩ := absorb hu V
  exact ⟨(e.trans g).trans (f.symm.prodCongr e.symm)⟩

/-- Connected direct-factor classification relative to any product known to have
every connected finite T₀ space as a direct factor. -/
theorem connected_classification (hy : UniversalFactors (∀ j, Y j)) :
    UniversalFactors (∀ i, X i) ↔ Nonempty ((∀ i, X i) ≃ₜ ∀ j, Y j) := by
  constructor
  · intro hx
    obtain ⟨K, U, hk, hu, ⟨e⟩⟩ := abundant_representation X hx.powers
    obtain ⟨L, V, hl, hv, ⟨f⟩⟩ := abundant_representation Y hy.powers
    obtain ⟨g⟩ := abundant_homeomorph hu hv
    exact ⟨(e.trans g).trans f.symm⟩
  · rintro ⟨e⟩
    exact hy.transport e.symm

/-- The finite powers test is equivalent to testing all connected finite spaces. -/
theorem universalFactors_iff_powers :
    UniversalFactors (∀ i, X i) ↔ SplitsPowers (∀ i, X i) := by
  refine ⟨UniversalFactors.powers, fun hx F _ _ _ _ ↦ ?_⟩
  obtain ⟨e⟩ := connected_absorption X (fun _ : Unit ↦ F) hx
  exact ⟨(∀ i, X i), inferInstance,
    ⟨e.trans ((Homeomorph.piUnique (fun _ : Unit ↦ F)).prodCongr (Homeomorph.refl _))⟩⟩

omit [Countable J] [∀ j, Finite (Y j)] [∀ j, T0Space (Y j)] [∀ j, ConnectedSpace (Y j)] in
/-- A product containing a representative of every connected finite T₀ space has
every such space as a direct factor. -/
theorem universalFactors_of_representatives
    (hy : ∀ (F : Type) [TopologicalSpace F] [Finite F] [T0Space F] [ConnectedSpace F],
      ∃ j, Nonempty (Y j ≃ₜ F)) : UniversalFactors (∀ j, Y j) := by
  classical
  intro F _ _ _ _
  obtain ⟨j, ⟨e⟩⟩ := hy F
  exact ⟨(∀ k : {k // k ≠ j}, Y k), inferInstance,
    ⟨(Homeomorph.piSplitAt j Y).trans (e.prodCongr (Homeomorph.refl _))⟩⟩

end TopologyByExample.FinitePoset.Refinement
