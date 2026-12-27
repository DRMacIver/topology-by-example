/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTracePieces
public import Mathlib.Order.Filter.Cofinite

/-!
# Compact integer extensions

Compactness requires that finitely many traces cover almost all the integers.
Full representation of the finite patterns gives this automatically for a compact core.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- Some finite family of traces covers all but finitely many integers. -/
def Exhaustive : Prop :=
  ∃ T : Set M.base, T.Finite ∧ ∀ᶠ n in atTop, ∃ i ∈ T, n ∈ M.trace i

theorem exhaustive_of_compact [CompactSpace M.Space] : M.Exhaustive := by
  let C : M.base ⊕ ℕ → Set M.Space := Sum.elim (fun i ↦ M.patch i 0) (fun n ↦ {added n})
  have ho : ∀ a, IsOpen (C a) := by
    rintro (i | n)
    · exact M.patch_open _ _
    exact M.singleton_open _
  have hc : (univ : Set M.Space) ⊆ ⋃ a, C a := by
    rintro (x | n) _
    · obtain ⟨V, hv, hx, _⟩ := M.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
      exact mem_iUnion.mpr ⟨Sum.inl ⟨V, hv⟩, hx⟩
    exact mem_iUnion.mpr ⟨Sum.inr n, rfl⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover C ho hc
  have h₁ := T.finite_toSet.preimage Sum.inl_injective.injOn
  have h₂ := T.finite_toSet.preimage Sum.inr_injective.injOn
  refine ⟨_, h₁, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [h₂.eventually_cofinite_notMem] with n hn
  obtain ⟨i | m, hi, hp⟩ := mem_iUnion₂.mp (hT (mem_univ (added n)))
  · exact ⟨i, hi, hp.1⟩
  obtain rfl := Space.added.inj (mem_singleton_iff.mp hp)
  exact (hn hi).elim

theorem compact_iff : CompactSpace M.Space ↔ CompactSpace X ∧ M.Exhaustive := by
  refine ⟨fun _ ↦ ⟨M.embedding.compactSpace, M.exhaustive_of_compact⟩, ?_⟩
  rintro ⟨hc, T, ht, he⟩
  refine ⟨compact_of_near isCompact_univ (subset_univ _) (fun _ _ ↦ mem_univ _) ?_⟩
  intro U hu hs
  have ha : ∀ᶠ n in atTop, ∀ i ∈ T, n ∈ M.trace i → added n ∈ U :=
    ht.eventually_all.mpr fun i _ ↦ near_compact (i := i) isCompact_univ (subset_univ _) hu hs
  filter_upwards [he, ha] with n hn h
  obtain ⟨i, hi, hp⟩ := hn
  exact fun _ ↦ h i hi hp

theorem compact_of_patterns [CompactSpace X]
    (h : Represents (fun i : M.base ↦ i.val) M.trace univ) : CompactSpace M.Space := by
  have hc : (univ : Set X) ⊆ ⋃ i : M.base, i.val := by
    intro x hx
    obtain ⟨V, hv, hp, _⟩ := M.basis.exists_subset_of_mem_open hx isOpen_univ
    exact mem_iUnion.mpr ⟨⟨V, hv⟩, hp⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover (Subtype.val : M.base → Set X)
    (fun i ↦ M.basis.isOpen i.property) hc
  exact M.compact_iff.mpr ⟨inferInstance, T, T.finite_toSet,
    h.exhaustion T.finite_toSet (Subset.antisymm (subset_univ _) hT)⟩

end TopologyByExample.MooreTraces.Data
