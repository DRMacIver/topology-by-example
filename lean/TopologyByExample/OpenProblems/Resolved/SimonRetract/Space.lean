/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp2150
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# The closure of Simon's tree

Simon's system gives a compact space with a countable dense tree.
The tree has no isolated points, and the complement of the tree is
dense. Each countable subset of this complement is nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

open Solutions.TbeOp2150

/-- The compactum of Simon’s system. -/
abbrev K := ↥simonSystem.Y

/-- The clopen set of points containing the set of naturals `A`. -/
def patch (A : Set ℕ) : Set K := {x | A ∈ x.val}

/-- The point of the dense tree with address `φ`. -/
noncomputable def point (φ : List ℕ) : K := ⟨simonSystem.x φ, fun _ h ↦ ⟨φ, h⟩⟩

instance : Nonempty K := ⟨point []⟩

theorem clopen_patch (A : Set ℕ) : IsClopen (patch A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

theorem patch_compl (A : Set ℕ) : patch Aᶜ = (patch A)ᶜ := by
  ext
  exact Ultrafilter.compl_mem_iff_notMem

theorem patch_subset {U : Set K} (ho : IsOpen U) {x : K} (hx : x ∈ U) :
    ∃ A, x ∈ patch A ∧ patch A ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨_, ⟨A, rfl⟩, ha, ht⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx hv
  exact ⟨A, ha, fun _ h ↦ ht h⟩

instance : CompactSpace K := by
  have h : IsClosed simonSystem.Y := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    change ¬ ∀ Q ∈ x, ∃ φ, Q ∈ simonSystem.x φ at hx
    push Not at hx
    obtain ⟨Q, hQ, hm⟩ := hx
    refine ⟨_, ?_, ultrafilter_isOpen_basic Q, hQ⟩
    intro p hp he
    obtain ⟨φ, hφ⟩ := he Q hp
    exact hm φ hφ
  exact isCompact_iff_compactSpace.mp h.isCompact

theorem dense_point : DenseRange point := by
  intro x
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨A, ha, hs⟩ := patch_subset hu hx
  obtain ⟨φ, hφ⟩ := x.prop A ha
  exact ⟨point φ, hs hφ, mem_range_self φ⟩

instance : TopologicalSpace.SeparableSpace K :=
  ⟨⟨range point, countable_range _, dense_point⟩⟩

theorem free (x : K) : (x.val : Filter ℕ) ≤ cofinite := by
  rcases x.val.le_cofinite_or_eq_pure with h | ⟨n, h⟩
  · exact h
  obtain ⟨φ, hφ⟩ := x.prop {n} (by rw [h]; exact Ultrafilter.mem_pure.mpr rfl)
  exact (Ultrafilter.compl_notMem_iff.mpr hφ
    (simonSystem.x_free φ (finite_singleton n).compl_mem_cofinite)).elim

theorem dense_outside : Dense (range point)ᶜ := by
  have hd (φ : List ℕ) : Dense ({point φ}ᶜ : Set K) := by
    intro x
    by_cases h : x = point φ
    · subst x
      rw [mem_closure_iff]
      intro U hu hx
      obtain ⟨A, ha, hs⟩ := patch_subset hu hx
      obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (simonSystem.lim φ A ha)
      refine ⟨point (φ ++ [n]), hs hn, ?_⟩
      intro h
      have he : φ ++ [n] = φ := simonSystem.x_injective (congrArg Subtype.val h)
      simpa using congrArg List.length he
    · exact subset_closure h
  rw [← iUnion_singleton_eq_range, compl_iUnion]
  exact dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl) hd

theorem avoid_countable {C : Set K} (hc : C.Countable) (hd : C ⊆ (range point)ᶜ)
    {U : Set K} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ A, (patch A).Nonempty ∧ patch A ⊆ U ∧ Disjoint (patch A) C := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨Q, hQ, hs⟩ := patch_subset hu hx
  obtain ⟨φ, hφ⟩ := x.prop Q hQ
  have ha : simonSystem.ND (Subtype.val '' C) := by
    refine simonSystem.nd_of_countable _ (hc.image _) ?_ ?_
    · rintro _ ⟨y, hy, rfl⟩ ⟨ψ, hψ⟩
      exact hd hy ⟨ψ, Subtype.ext hψ⟩
    · rintro _ ⟨y, _, rfl⟩
      exact free y
  obtain ⟨ψ, A, hA, hψ, hh⟩ := ha φ Q hφ
  exact ⟨A, ⟨point ψ, hψ⟩, fun _ h ↦ hs (mem_of_superset h hA),
    disjoint_left.mpr fun y hy hy' ↦ hh _ ⟨y, hy', rfl⟩ hy⟩

end TopologyByExample.OpenProblems.Resolved.SimonRetract
