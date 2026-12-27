/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff

/-!
# Convergent sequences away from compact sets

Find a limit with a neighbourhood whose complement in the dense set
is not relatively compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

variable {Y : Type*} [TopologicalSpace Y]

/-- Every infinite subset contains an injective sequence converging
somewhere in the ambient space. -/
def HasConvergingSequences (D : Set Y) : Prop :=
  ∀ S ⊆ D, S.Infinite → ∃ (a : ℕ → Y) (p : Y), Injective a ∧ (∀ n, a n ∈ S) ∧
    Tendsto a atTop (𝓝 p)

variable [T2Space Y] {D : Set Y}

theorem outside_compacts (hd : Dense D) (hc : ¬CompactSpace Y) {K : Set Y}
    (hk : IsCompact K) : ¬ D ⊆ K := by
  intro h
  have he : K = univ :=
    eq_univ_of_forall fun y ↦ closure_minimal h hk.isClosed (hd y)
  exact hc (isCompact_univ_iff.mp (he ▸ hk))

theorem other_sequence (hd : Dense D) (hc : ¬CompactSpace Y) (hs : HasConvergingSequences D)
    (p : Y) : ∃ (a : ℕ → Y) (q : Y), Injective a ∧ (∀ n, a n ∈ D) ∧
      Tendsto a atTop (𝓝 q) ∧ p ≠ q := by
  have h : ∃ U ∈ 𝓝 p, (D \ U).Infinite := by
    by_contra! hn
    have ht : Tendsto ((↑) : D → Y) cofinite (𝓝 p) := by
      intro U hu
      rw [mem_map, mem_cofinite]
      exact ((hn U hu).preimage (Subtype.val_injective.injOn)).subset fun x hx ↦
        ⟨x.property, hx⟩
    apply outside_compacts hd hc ht.isCompact_insert_range_of_cofinite
    intro x hx
    exact mem_insert_of_mem _ ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨U, hu, hU⟩ := h
  obtain ⟨a, q, hi, ha, ht⟩ := hs _ sdiff_subset hU
  refine ⟨a, q, hi, fun n ↦ (ha n).1, ht, ?_⟩
  rintro rfl
  obtain ⟨n, hn⟩ := (ht.eventually hu).exists
  exact (ha n).2 hn

theorem far_limit (hd : Dense D) (hc : ¬CompactSpace Y) (hs : HasConvergingSequences D) :
    ∃ (a : ℕ → Y) (p : Y) (U : Set Y), Injective a ∧ (∀ n, a n ∈ D) ∧
      Tendsto a atTop (𝓝 p) ∧ IsOpen U ∧ p ∈ U ∧
        ∀ K : Set Y, IsCompact K → (D \ (U ∪ K)).Infinite := by
  have h : D.Infinite := fun h ↦ outside_compacts hd hc h.isCompact Subset.rfl
  obtain ⟨a, p, ia, ha, ta⟩ := hs _ Subset.rfl h
  obtain ⟨b, q, ib, hb, tb, he⟩ := other_sequence hd hc hs p
  obtain ⟨U, V, ho, hv, hp, hq, hdis⟩ := t2_separation he
  by_cases h : ∀ K : Set Y, IsCompact K → (D \ (U ∪ K)).Infinite
  · exact ⟨a, p, U, ia, ha, ta, ho, hp, h⟩
  refine ⟨b, q, V, ib, hb, tb, hv, hq, fun L hl hL ↦ ?_⟩
  push Not at h
  obtain ⟨K, hk, hK⟩ := h
  apply outside_compacts hd hc ((hk.union hK.isCompact).union (hl.union hL.isCompact))
  intro y hy
  by_cases h : y ∈ U
  · exact .inr (or_iff_not_imp_left.mpr fun he ↦
      ⟨hy, not_or.mpr ⟨disjoint_left.mp hdis h, he⟩⟩)
  exact .inl (or_iff_not_imp_left.mpr fun he ↦ ⟨hy, not_or.mpr ⟨h, he⟩⟩)

end TopologyByExample.IsolatedSequences
