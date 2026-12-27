/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Matching
public import Mathlib.Topology.ShrinkingLemma

/-!
# Lifting chains to ambient neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {F : Set X} {n : ℕ}

/-- Lift an open cover while retaining one prescribed incidence and controlling closures. -/
theorem lift_cover (hF : IsCompact F) (A : Fin n → Set F) (ho : ∀ i, IsOpen (A i))
    (hc : ∀ x, ∃ i, x ∈ A i) (a : F) (j : Fin n) (ha : a ∈ A j) :
    ∃ L : Fin n → Set X, (∀ i, IsOpen (L i)) ∧ (∀ x ∈ F, ∃ i, x ∈ L i) ∧
      a.val ∈ L j ∧ ∀ i (x : F), x.val ∈ closure (L i) → x ∈ A i := by
  choose U hu he using fun i ↦ isOpen_induced_iff.mp (ho i)
  let V (i : Fin n) := if i = j then U i else U i \ {a.val}
  have hv (i) : IsOpen (V i) := by
    unfold V
    split
    · exact hu i
    · exact (hu i).sdiff isClosed_singleton
  have hsub : F ⊆ ⋃ i, V i := by
    intro x hx
    by_cases e : x = a.val
    · refine mem_iUnion.mpr ⟨j, ?_⟩
      rw [e, show V j = U j by simp [V]]
      exact (show a ∈ Subtype.val ⁻¹' U j by rwa [he])
    obtain ⟨i, hi⟩ := hc ⟨x, hx⟩
    rw [← he] at hi
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold V
    split
    · exact hi
    · exact ⟨hi, e⟩
  obtain ⟨L, hl, hol, hs⟩ := exists_subset_iUnion_closure_subset hF.isClosed hv
    (fun _ _ ↦ Set.toFinite _) hsub
  refine ⟨L, hol, fun _ hx ↦ mem_iUnion.mp (hl hx), ?_, ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hl a.property)
    have hai := hs i (subset_closure hi)
    by_cases hij : i = j
    · exact hij ▸ hi
    · simp [V, hij] at hai
  · intro i x hx
    rw [← he]
    have hxv := hs i hx
    unfold V at hxv
    split at hxv
    · exact hxv
    · exact hxv.1

/-- A target chain with both end links exclusive at some points. -/
def Marked (C : TautCoverChain X) : Prop :=
  ∀ k, k = 0 ∨ k = C.length - 1 → ∃ x, ∀ i, x ∈ C.link i → i.val = k

/-- Lift a pullback through a homeomorphism. Shrinking keeps the tips and a chosen label. -/
theorem lift_pullback {G : Set X} (hf : IsCompact F) (C : TautCoverChain G) (ht : Marked C)
    (u : F ≃ₜ G) (a : F) (j : Fin C.length) (ha : u a ∈ C.link j) :
    ∃ L : Fin C.length → Set X, Links F L ∧ a.val ∈ L j ∧
      ∀ i (x : F), x.val ∈ closure (L i) → u x ∈ C.link i := by
  obtain ⟨L, hl, hcov, hm, hs⟩ :=
    lift_cover hf (fun i ↦ u ⁻¹' C.link i) (fun i ↦ (C.isOpen_link i).preimage u.continuous)
      (fun x ↦ C.exists_mem (u x)) a j ha
  refine ⟨L, ⟨hl, hcov, ?_, ?_⟩, hm, hs⟩
  · intro x hx i k hi hk
    exact C.taut i k ⟨u ⟨x, hx⟩, subset_closure (hs i _ hi), subset_closure (hs k _ hk)⟩
  · intro k hk
    obtain ⟨z, hz⟩ := ht k hk
    obtain ⟨x, rfl⟩ := u.surjective z
    exact ⟨x, x.property, fun i hi ↦ hz i (hs i x hi)⟩

theorem Fibre.marked (hf : Fibre F) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain F, 2 ≤ C.length ∧ C.HasMesh ε ∧ Marked C := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  let := hf.plural
  obtain ⟨a⟩ := (inferInstance : Nonempty F)
  obtain ⟨b, -, hb⟩ := (indecomposable_of_nested hf.nested).exists_new_composant
    (countable_singleton a) isOpen_univ univ_nonempty
  obtain ⟨C, hc, hm, ha, hb'⟩ :=
    endpoints_of_nested hf.nested (taut_chains hf.fine) (hb a rfl) hε
  refine ⟨C, hc, hm, fun k hk ↦ ?_⟩
  rcases hk with rfl | rfl
  · exact ⟨a, ha⟩
  · exact ⟨b, hb'⟩

end TopologyByExample.FibreInterpolation
