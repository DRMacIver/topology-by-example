/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Internal P-points on the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A free ultrafilter on ω in the model, with pseudointersections for all
families countable in the model. -/
structure IsPPointIn (M : Set ZFSet.{u}) [TransitiveModel M] (U : ZFSet.{u}) : Prop where
  /-- The ultrafilter itself belongs to the model. -/
  mem : U ∈ M
  /-- All members are infinite subsets of ω. -/
  infinite : ∀ ⦃A⦄, A ∈ U → IsInfiniteSubOmega A
  /-- Membership is upward closed among internal subsets of ω. -/
  upward : ∀ ⦃A B⦄, A ∈ U → B ∈ M → B ⊆ ZFSet.omega → A ⊆ B → B ∈ U
  /-- The intersection of two members belongs to the filter. -/
  inter : ∀ ⦃A B⦄, A ∈ U → B ∈ U → A ∩ B ∈ U
  /-- Every internal subset of ω or its complement belongs to the filter. -/
  dichotomy : ∀ ⦃A⦄, A ∈ M → A ⊆ ZFSet.omega → A ∈ U ∨ ZFSet.omega \ A ∈ U
  /-- Every internal countable subfamily has a pseudointersection in the filter. -/
  pseudo : ∀ ⦃C⦄, C ∈ M → C ⊆ U → IsCountableIn M C →
    ∃ Y ∈ U, ∀ A ∈ C, AlmostSubset Y A

namespace IsPPointIn

variable {M : Set ZFSet.{u}} [TransitiveModel M] {U A B : ZFSet.{u}}

theorem subset (hu : IsPPointIn M U) (ha : A ∈ U) : A ⊆ ZFSet.omega :=
  (hu.infinite ha).1

theorem mem_model (hu : IsPPointIn M U) (ha : A ∈ U) : A ∈ M :=
  TransitiveModel.trans hu.mem ha

theorem nonempty (hu : IsPPointIn M U) (ha : A ∈ U) : ∃ n, n ∈ A := by
  obtain ⟨n, hn, -⟩ := (hu.infinite ha).2 _ ZFSet.omega_zero
  exact ⟨n, hn⟩

theorem omega_mem (hu : IsPPointIn M U) : ZFSet.omega ∈ U := by
  rcases hu.dichotomy TransitiveModel.omega_mem (fun _ h ↦ h) with h | h
  · exact h
  obtain ⟨_, hx⟩ := hu.nonempty h
  obtain ⟨ha, hb⟩ := ZFSet.mem_sdiff.mp hx
  exact (hb ha).elim

theorem inter_nonempty (hu : IsPPointIn M U) (ha : A ∈ U) (hb : B ∈ U) :
    ∃ n ∈ A, n ∈ B := by
  obtain ⟨n, hn⟩ := hu.nonempty (hu.inter ha hb)
  exact ⟨n, ZFSet.mem_inter.mp hn⟩

/-- Deleting a bounded initial segment preserves membership. -/
theorem tail (hu : IsPPointIn M U) (ha : A ∈ U) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    A \ n ∈ U := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rcases hu.dichotomy (TransitiveModel.trans hw hn)
    (isOrdinal_omega.isTransitive _ hn) with h | h
  · obtain ⟨x, hx, hnx⟩ := (hu.infinite h).2 _ hn
    exact (ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hn).isTransitive _ hx hnx)).elim
  refine hu.upward (hu.inter ha h)
    (TransitiveModel.sdiff_mem (hu.mem_model ha) (TransitiveModel.trans hw hn))
    (fun _ hx ↦ hu.subset ha (ZFSet.mem_sdiff.mp hx).1) fun _ hx ↦ ?_
  obtain ⟨hx, hy⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_sdiff.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).2⟩

end IsPPointIn

/-- The upward closure of the family U in the internal powerset of ω. -/
def generatedPPoint (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) :=
  ZFSet.sep (fun X ↦ ∃ A ∈ U, A ⊆ X) (TransitiveModel.powersetIn N ZFSet.omega)

theorem mem_generatedPPoint {N : Set ZFSet.{u}} [TransitiveModel N]
    {U X : ZFSet.{u}} : X ∈ generatedPPoint N U ↔
      X ∈ N ∧ X ⊆ ZFSet.omega ∧ ∃ A ∈ U, A ⊆ X := by
  rw [generatedPPoint, ZFSet.mem_sep, TransitiveModel.mem_powersetIn TransitiveModel.omega_mem,
    and_assoc]

end TopologyByExample.Forcing
