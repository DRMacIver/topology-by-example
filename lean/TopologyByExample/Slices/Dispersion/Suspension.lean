/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Spaces.CWManifoldBase
import all TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The double suspension of a countably infinite antichain

At each suspension the two bottom points define an open contractible
cover with the previous space as intersection. Van Kampen gives simple
connectivity and Mayer–Vietoris detects infinite generation in degree two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PilotSuspension

open FinitePoset.Suspension CWComplexes

/-- A countably infinite antichain. -/
structure Atom where
  /-- The index of a point in the antichain. -/
  index : ℕ

instance : Nonempty Atom := ⟨⟨0⟩⟩
instance : Infinite Atom := Infinite.of_injective Atom.mk fun _ _ ↦ Atom.mk.inj
instance : Countable Atom := ⟨Atom.index, fun ⟨_⟩ ⟨_⟩ h ↦ congrArg Atom.mk h⟩

instance : PartialOrder Atom where
  le := Eq
  le_refl _ := rfl
  le_trans _ _ _ := Eq.trans
  le_antisymm _ _ h _ := h

instance : TopologicalSpace Atom := Topology.upperSet _
instance : Topology.IsUpperSet Atom := ⟨rfl⟩

instance : DiscreteTopology Atom := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ (h : _ = _) hx ↦ h ▸ hx

/-- Adjoin two new incomparable minimal points below every old point. -/
abbrev PairBelow := FinitePoset.Suspension

/-- The space obtained in two such steps. -/
abbrev Space := PairBelow (PairBelow Atom)

section Cover

attribute [-instance] AddCommGroup.toIntModule

variable {V : Type} [PartialOrder V]

/-- A principal upper set at one of the two new points. -/
def cap (V : Type) [PartialOrder V] (b : Bool) : Set (PairBelow V) := Ici (bot b)

/-- Principal upper sets are open. -/
theorem isOpen_cap (b : Bool) : IsOpen (cap V b) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)

/-- Each cap contracts to its least point. -/
theorem contractible_cap (b : Bool) : ContractibleSpace (cap V b) :=
  FinitePoset.contractibleSpace_Ici _

/-- The two caps cover the suspension. -/
theorem cover : cap V false ∪ cap V true = univ := by
  refine eq_univ_of_forall ?_
  rintro (b | x)
  · cases b <;> simp [cap]
  · exact Or.inl (bot_le_of false x)

/-- The intersection consists of all the old points. -/
theorem inter : cap V false ∩ cap V true = range (of : V → PairBelow V) := by
  ext x
  cases x with
  | bot b => cases b <;> simp [cap]
  | of v => simp [cap]

variable [TopologicalSpace V] [Topology.IsUpperSet V]

/-- Inserting the old points embeds the original upper-set topology. -/
theorem embedding_of : IsOpenEmbedding (of : V → PairBelow V) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦ of_le_of.mpr h)
    (fun _ _ ↦ of.inj) ?_
  intro U hu
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro _ y h ⟨v, hv, rfl⟩
  obtain ⟨w, rfl⟩ := exists_eq_of_of_le h
  exact ⟨w, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (of_le_of.mp h) hv, rfl⟩

/-- A homeomorphism identifying the intersection with the original space. -/
def middle : (cap V false ∩ cap V true : Set (PairBelow V)) ≃ₜ V :=
  (Homeomorph.setCongr inter).trans embedding_of.isEmbedding.toHomeomorph.symm

/-- A suspension over a path-connected order is simply connected. -/
theorem simply_of_paths [PathConnectedSpace V] : SimplyConnectedSpace (PairBelow V) := by
  have := contractible_cap (V := V) false
  have := contractible_cap (V := V) true
  have := (middle (V := V)).symm.pathConnectedSpace
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (isOpen_cap false) (isOpen_cap true) cover

/-- Read Mayer–Vietoris one step backwards to detect failure of finite generation. -/
theorem finite_of_suspension (n : ℕ)
    (h : Module.Finite ℤ (SingularHomology ℤ (PairBelow V) (n + 1))) :
    Module.Finite ℤ (SingularHomology ℤ V n) := by
  have hf (b : Bool) : Module.Finite ℤ (SingularHomology ℤ (cap V b) n) := by
    have := contractible_cap (V := V) b
    have := contractible_acyclic (X := cap V b)
    exact (acyclic_finitelyGeneratedHomology (X := cap V b)).fg n
  have := hf false
  have := hf true
  have := FiniteOpens.fg_exact (mayerVietoris_exact_left ℤ
    (isOpen_cap (V := V) false) (isOpen_cap true) cover n)
  exact Module.Finite.equiv (Homeomorph.singularHomologyEquiv ℤ middle n)

end Cover

/-- The two new minima of the first suspension have common upper bounds. -/
theorem first_paths : PathConnectedSpace (PairBelow Atom) :=
  pathConnectedSpace_iff_connectedSpace.mpr connectedSpace

/-- The second suspension has trivial fundamental group. -/
theorem simply : SimplyConnectedSpace Space := by
  have := first_paths
  exact simply_of_paths

/-- The second homology cannot be finitely generated. -/
theorem infinite_homology : ¬Module.Finite ℤ (SingularHomology ℤ Space 2) := by
  intro h
  have : Finite Atom := (TotallyPathDisconnectedSpace.finite_zero_iff ℤ).mp
    (finite_of_suspension 0 (finite_of_suspension 1 h))
  exact _root_.not_finite Atom

/-- Failure already in degree two rules out finite generation of total homology. -/
theorem not_finitelyGeneratedHomology : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ infinite_homology (h.fg 2)

assert_standard_axioms simply
assert_standard_axioms not_finitelyGeneratedHomology

end TopologyByExample.PilotSuspension
