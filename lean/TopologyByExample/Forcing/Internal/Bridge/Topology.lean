/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Sets
public import Mathlib.Topology.Basic

/-!
# Interpreting topologies in the full universe

Each Lean topology has a code, and each internal topology on a given set
decodes to a Lean topology. `Internal.forall_spaces_iff` handles the outer
quantifiers of topological assertions once and for all. No claim about
an arbitrary transitive model having all ambient open sets is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Set TransitiveModel Internal

namespace UniverseCode

variable {α : Type} {X τ : ZFSet.{0}} (c : UniverseCode α X)

/-- Decode a topology, using the fact that *all* families of opens are available. -/
@[instance_reducible] def decodeTopology (h : IsTopology univ X τ) : TopologicalSpace α where
  IsOpen U := c.subsetCode U ∈ τ
  isOpen_univ := c.subsetCode_univ.symm ▸ h.univ_open
  isOpen_inter U V hU hV := c.subsetCode_inter U V ▸ h.inter hU hV
  isOpen_sUnion S hS := by
    rw [c.subsetCode_sUnion]
    refine h.sUnion (mem_powersetIn_univ.mpr ?_)
    intro z hz
    obtain ⟨U, hU, rfl⟩ := c.pow.mem_subsetCode.mp hz
    exact hS U hU

variable [TopologicalSpace α] {P : ZFSet.{0} → Prop}

/-- The topology as a set of subsets. -/
def opens : ZFSet.{0} := c.pow.subsetCode {U | IsOpen U}

/-- A subset represents an open set precisely when it is open. -/
theorem mem_opens {U : Set α} : c.subsetCode U ∈ c.opens ↔ IsOpen U := c.pow.enc_mem

/-- Quantification over the open sets. -/
theorem all_opens : (∀ U ∈ c.opens, P U) ↔ ∀ U, IsOpen U → P (c.subsetCode U) :=
  c.pow.all_subset_iff

/-- Existence of an open set. -/
theorem ex_open : (∃ U ∈ c.opens, P U) ↔ ∃ U, IsOpen U ∧ P (c.subsetCode U) :=
  c.pow.ex_subset_iff

/-- Quantification over open families. -/
theorem all_families :
    (∀ S ∈ powersetIn univ c.opens, P S) ↔
      ∀ S, (∀ U ∈ S, IsOpen U) → P (c.pow.subsetCode S) := by
  rw [opens, c.pow.all_below]
  exact forall_congr' fun _ ↦ imp_congr (by simp only [Set.subset_def, mem_ofPred_eq]) Iff.rfl

/-- Existence of an open family. -/
theorem ex_family :
    (∃ S ∈ powersetIn univ c.opens, P S) ↔
      ∃ S, (∀ U ∈ S, IsOpen U) ∧ P (c.pow.subsetCode S) := by
  rw [opens, c.pow.ex_below]
  exact exists_congr fun _ ↦ and_congr (by simp only [Set.subset_def, mem_ofPred_eq]) Iff.rfl

/-- A topology codes an internal topology. -/
theorem isTopology : IsTopology univ X c.opens := by
  refine ⟨c.all_opens.mpr fun U _ ↦ c.subsetCode_subset U,
    by simpa only [c.subsetCode_univ] using c.mem_opens.mpr isOpen_univ,
    c.all_opens.mpr fun U hU ↦ c.all_opens.mpr fun V hV ↦ ?_,
    c.all_families.mpr fun S hS ↦ ?_⟩
  · rw [← c.subsetCode_inter]
    exact c.mem_opens.mpr (hU.inter hV)
  · rw [← c.subsetCode_sUnion]
    exact c.mem_opens.mpr (isOpen_sUnion hS)

omit [TopologicalSpace α] in
/-- Decoding and recoding recovers exactly the given set of opens. -/
theorem opens_decodeTopology (h : IsTopology univ X τ) :
    @opens α X c (c.decodeTopology h) = τ := by
  let := c.decodeTopology h
  ext z
  constructor
  · intro hz
    obtain ⟨U, hU, rfl⟩ := c.pow.mem_subsetCode.mp hz
    exact hU
  · intro hz
    have e := c.subsetCode_preim (h.subset hz)
    rw [← e, c.mem_opens]
    exact show c.subsetCode (c.preim z) ∈ τ from e.symm ▸ hz

end UniverseCode

/-- It suffices to compare properties on codes of arbitrary Lean topological spaces. -/
theorem Internal.forall_spaces_iff {P : ZFSet.{0} → ZFSet.{0} → Prop}
    {Q : (α : Type) → [TopologicalSpace α] → Prop}
    (h : ∀ {α : Type} [TopologicalSpace α] {X : ZFSet.{0}} (c : UniverseCode α X),
      P X c.opens ↔ Q α) :
    ForSpaces univ P ↔
      ∀ (α : Type) [TopologicalSpace α], Q α := by
  constructor
  · intro hP α t
    obtain ⟨X, ⟨c⟩⟩ := UniverseCode.exists_code α
    exact (h c).mp (hP X (mem_univ X) _ (mem_univ _) c.isTopology)
  · intro hQ X _ τ _ hτ
    obtain ⟨α, ⟨c⟩⟩ := UniverseCode.exists_type X
    let := c.decodeTopology hτ
    exact c.opens_decodeTopology hτ ▸ (h c).mpr (hQ α)

end TopologyByExample.Forcing
