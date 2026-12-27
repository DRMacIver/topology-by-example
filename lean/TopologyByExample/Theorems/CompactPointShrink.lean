/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBatches
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Thinning a countable batch without losing the newly covered region

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} {D : Set X}

/-- Finite initial segments of an injective numbering. -/
theorem finite_before {r : X → ℕ} (hr : InjOn r D) (n : ℕ) :
    {x ∈ D | r x < n}.Finite := by
  refine Finite.of_finite_image (f := r) ((finite_Iio n).subset ?_) (hr.mono ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact hx.2
  exact fun _ h ↦ h.1

variable [TopologicalSpace X] {O : Set X} {V C : X → Set X}

theorem shrink_batch [T2Space X] (hd : D.Countable) (ho : IsOpen O)
    (hv : ∀ x, IsOpen (V x)) (hk : ∀ x, IsCompact (C x)) (hs : ∀ x, V x ⊆ C x)
    (he : ∀ x ∈ D, C x ⊆ O ∪ area V D) :
    ∃ W : X → Set X, (∀ x, IsOpen (W x) ∧ W x ⊆ V x) ∧
      area V D ⊆ O ∪ area W D ∧ ∀ y, {x ∈ D | y ∈ W x}.Finite := by
  classical
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp hd
  let A (n : ℕ) := {x ∈ D | r x < n}
  let U (n) := O ∪ area V (A n)
  have hm : Monotone U := fun _ _ hn ↦ union_subset_union_right _
    (area_mono V fun _ h ↦ ⟨h.1, h.2.trans_le hn⟩)
  have covered (x) (hx : x ∈ D) : ∃ n, C x ⊆ U n := by
    refine (hk x).elim_directed_cover U (fun n ↦ ho.union (area_open hv _)) ?_ hm.directed_le
    intro y hy
    rcases he _ hx hy with h | h
    · exact mem_iUnion.mpr ⟨0, Or.inl h⟩
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp h
    exact mem_iUnion.mpr ⟨r z + 1, Or.inr
      (mem_iUnion₂.mpr ⟨z, ⟨hz, Nat.lt_succ_self _⟩, hyz⟩)⟩
  let E (n) := {x ∈ A n | C x ⊆ U n}
  let W (x) := V x \ area C (E (r x))
  have wf (x) : IsOpen (W x) ∧ W x ⊆ V x := by
    have hf : (E (r x)).Finite := (finite_before hr _).subset fun _ h ↦ h.1
    exact ⟨(hv x).sdiff (hf.isCompact_biUnion fun z _ ↦ hk z).isClosed, sdiff_subset⟩
  refine ⟨W, wf, ?_, ?_⟩
  · intro y hy
    apply or_iff_not_imp_left.mpr
    intro hn
    have hex : ∃ n, ∃ x ∈ D, y ∈ V x ∧ r x = n := by
      obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp hy
      exact ⟨_, x, hx, hxy, rfl⟩
    obtain ⟨x, hx, hxy, heq⟩ := Nat.find_spec hex
    refine mem_iUnion₂.mpr ⟨x, hx, hxy, ?_⟩
    intro h
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp h
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.mp ((hz.2 hyz).resolve_left hn)
    exact Nat.find_min hex (ht.2.trans_eq heq) ⟨t, ht.1, hyt, rfl⟩
  intro y
  by_cases hy : y ∈ area V D
  · obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
    obtain ⟨n, hn⟩ := covered z hz
    refine (finite_before hr (max (r z + 1) n)).subset ?_
    intro x hx
    refine ⟨hx.1, lt_of_not_ge fun ht ↦ hx.2.2 ?_⟩
    obtain ⟨ha, hb⟩ := max_le_iff.mp ht
    exact mem_iUnion₂.mpr ⟨z, ⟨⟨hz, ha⟩, hn.trans (hm hb)⟩, hs z hyz⟩
  exact (finite_empty.subset fun x hx ↦
    (hy (mem_iUnion₂.mpr ⟨x, hx.1, (wf x).2 hx.2⟩)).elim)

end TopologyByExample.CompactPoint
