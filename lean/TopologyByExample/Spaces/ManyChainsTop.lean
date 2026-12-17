/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ManyChainsTop.Basic
import all TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Theorems.Category
import Mathlib.Tactic.TypeStar

/-!
# Countably many chains below a common top

Further properties of the space in Lucas Wiman's solution to TBE-OP-5131.
The topology, Scott property and failure of core compactness come from that
solution. Compact subspaces meet finitely many chains, each hereditarily
compact. A proper irreducible closed subset has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- Any part of an increasing sequence in the specialisation order is compact. -/
theorem compact_inter_range_of_specLE {X : Type*} [TopologicalSpace X] (K : Set X) (a : ℕ → X)
    (ha : ∀ i j, i ≤ j → SpecLE (a i) (a j)) : IsCompact (K ∩ range a) := by
  classical
  rcases (K ∩ range a).eq_empty_or_nonempty with h | ⟨_, hx, n, rfl⟩
  · rw [h]
    exact isCompact_empty
  have h : ∃ i, a i ∈ K := ⟨n, hx⟩
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨Nat.find_spec h, mem_range_self _⟩)
  refine ⟨{i}, ?_⟩
  rintro _ ⟨hk, j, rfl⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _,
    specLE_iff_forall_isOpen.mp (ha _ _ (Nat.find_min' h hk)) _ (ho i) hi⟩

namespace OpenProblems.Solutions.TbeOp5131.ManyChainsTop

/-- The common top and any point of a chain are distinct. -/
instance : Nontrivial ManyChainsTop := ⟨top, pt 0 0, fun h ↦ Option.some_ne_none _ h.symm⟩

/-- The common top witnesses hyperconnectedness. -/
theorem hyperconnected : PreirreducibleSpace ManyChainsTop := by
  constructor
  intro U V ho hv hu hw
  obtain ⟨x, _, hx⟩ := hu
  obtain ⟨y, _, hy⟩ := hw
  exact ⟨top, trivial, ho.1 x hx _ trivial, hv.1 y hy _ trivial⟩

/-- The dense singleton consisting of the common top is Baire. -/
theorem baire : BaireSpace ManyChainsTop :=
  baireSpace_of_dense (D := {top}) fun _ ↦ specLE_iff.mpr trivial

/-- A compact set cannot meet every chain. -/
theorem not_compact : ¬CompactSpace ManyChainsTop := by
  intro h
  apply Set.infinite_univ (α := ℕ)
  exact (finite_chains_of_isCompact isCompact_univ).subset fun m _ ↦ ⟨0, trivial⟩

/-- Every subset of a compact subspace is compact, giving coherence. -/
theorem coherent : CoherentSpace ManyChainsTop where
  isCompact_inter K L hk _ _ _ := by
    let S := {m : ℕ | ∃ k, pt m k ∈ K}
    have hf : S.Finite := finite_chains_of_isCompact hk
    let A := K ∩ L
    have he : A = (A ∩ {top}) ∪ ⋃ m ∈ S, A ∩ range (pt m) := by
      refine Subset.antisymm ?_ (union_subset inter_subset_left
        (iUnion₂_subset fun _ _ ↦ inter_subset_left))
      intro x hx
      rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
      · exact Or.inl ⟨hx, rfl⟩
      exact Or.inr (mem_iUnion₂.mpr ⟨m, ⟨k, hx.1⟩, hx, k, rfl⟩)
    change IsCompact A
    rw [he]
    exact ((finite_singleton top).inter_of_right A).isCompact.union
      (hf.isCompact_biUnion fun m _ ↦ compact_inter_range_of_specLE A (pt m)
        (fun _ _ h ↦ specLE_iff.mpr ⟨rfl, h⟩))

/-- A proper irreducible closed subset lies in a single bounded chain. -/
theorem sober : SoberSpace ManyChainsTop where
  toT0Space := inferInstance
  sober {F} hi hc := by
    have low {x y} (hy : y ∈ F) (hxy : mle x y) : x ∈ F :=
      closure_minimal (singleton_subset_iff.mpr hy) hc (specLE_iff.mpr hxy)
    by_cases h : top ∈ F
    · exact ⟨top, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr h) hc)
        (fun _ _ ↦ specLE_iff.mpr trivial)⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
    · exact (h hx).elim
    obtain ⟨n, hn⟩ := hc.isOpen_compl.2 h m
    let S := {j | pt m j ∈ F}
    have hf : S.Finite := (finite_lt_nat n).subset fun j hj ↦
      lt_of_not_ge fun hnj ↦ hn (low hj ⟨rfl, hnj⟩)
    obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, hx⟩
    have hclosed : IsClosed (F \ {pt m l}) := by
      rw [← isOpen_compl_iff]
      refine ⟨fun a ha b hab ⟨hb, hne⟩ ↦ ha ⟨low hb hab, ?_⟩,
        fun _ j ↦ ?_⟩
      · rintro rfl
        rcases pt_or_top b with rfl | ⟨u, v, rfl⟩
        · exact h hb
        obtain ⟨rfl, hlv⟩ := hab
        exact hne (congrArg (pt m) (le_antisymm (hmax hb hlv) hlv))
      · obtain ⟨i, hi⟩ := hc.isOpen_compl.2 h j
        exact ⟨i, fun he ↦ hi he.1⟩
    refine ⟨pt m l, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hl) hc) ?_⟩
    refine ((isPreirreducible_iff_isClosed_union_isClosed.mp hi.isPreirreducible) _ _
      isClosed_closure hclosed ?_).resolve_right (fun hs ↦ (hs hl).2 rfl)
    intro y hy
    by_cases he : y = pt m l
    · exact Or.inl (he.symm ▸ subset_closure (mem_singleton _))
    exact Or.inr ⟨hy, he⟩

end OpenProblems.Solutions.TbeOp5131.ManyChainsTop

end TopologyByExample
