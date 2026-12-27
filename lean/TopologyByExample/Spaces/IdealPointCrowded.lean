/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointNowhere
public import TopologyByExample.Spaces.IdealPointFan
public import Mathlib.Topology.Sequences

/-!
# Tallness and fan tightness of the nowhere dense ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IdealPoint

variable {X : Type} [TopologicalSpace X] [T2Space X] [∀ x : X, NeBot (𝓝[≠] x)]
    [Countable X]

private theorem small_selection {x : X} (B : ℕ → Set X) (hf : ∀ n, (B n).Finite)
    (hx : ∀ n, x ∉ B n) (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, B n ⊆ U) :
    (nowhere X).Small (⋃ n, B n) := by
  apply nowhere_of_locally_finite
  intro y hy
  have hne : y ≠ x := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact fun he ↦ hx n (he ▸ hn)
  obtain ⟨U, V, hu, hv, hy', hx', hd⟩ := t2_separation hne
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht V (hv.mem_nhds hx'))
  refine ⟨U, hu.mem_nhds hy', ((finite_Iio m).biUnion (t := B) fun i _ ↦ hf i).subset ?_⟩
  rintro z ⟨hz, h⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ disjoint_left.mp hd hz (hm i h hi), hi⟩

variable [FirstCountableTopology X]

theorem nowhere_tall : (nowhere X).Tall := by
  intro A ha
  by_cases h : IsNowhereDense A
  · exact ⟨A, Subset.rfl, ha, h⟩
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp h
  have hm : x ∈ closure (A \ {x}) := by
    refine mem_closure_iff.mpr fun U hu hx' ↦ ?_
    have hi := infinite_trace (hu.inter isOpen_interior)
      (show (U ∩ interior (closure A)).Nonempty from ⟨x, hx', hx⟩)
      ((inter_subset_right).trans interior_subset)
    obtain ⟨y, ⟨hy, hy'⟩, he⟩ := hi.exists_notMem_finite (finite_singleton x)
    exact ⟨y, hy.1, hy', he⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
  refine ⟨range u, range_subset_iff.mpr fun n ↦ (hu n).1, ?_, ?_⟩
  · intro hf
    obtain ⟨n, hn⟩ := hf.isClosed.closure_subset (mem_closure_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_range_self n))
    exact (hu n).2 hn
  rw [range_eq_iUnion u]
  exact small_selection (x := x) _ (fun _ ↦ finite_singleton _) (fun n h ↦
    (hu n).2 (mem_singleton_iff.mp h).symm) fun _ h ↦
      (ht.eventually h).mono fun _ he ↦ singleton_subset_iff.mpr he

theorem nowhere_not_fan [Nonempty X] : ¬FanTightness .fin (nowhere X).Domain := by
  intro hf
  let x : X := Classical.arbitrary X
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let A n := interior (U n) \ {x}
  have hp (n) : ¬ (nowhere X).Small (A n) := by
    obtain ⟨y, hy, he⟩ := (infinite_of_mem_nhds x (interior_mem_nhds.mpr
      (hu.mem n))).exists_notMem_finite (finite_singleton x)
    intro h
    exact isNowhereDense_iff_forall_notMem_nhds.mp h y ⟨hy, he⟩
      (mem_of_superset ((isOpen_interior.sdiff isClosed_singleton).mem_nhds
        ⟨hy, he⟩) subset_closure)
  obtain ⟨B, hb, hc, he⟩ := (nowhere X).finite_choices hf A hp
  apply he
  refine small_selection (x := x) B hc (fun n h ↦ (hb n h).2 rfl) fun V hv ↦ ?_
  obtain ⟨m, hm⟩ := hu.mem_iff.mp hv
  exact (eventually_ge_atTop m).mono fun n hn _ h ↦ hm (hu.antitone hn
    (interior_subset (hb n h).1))

end TopologyByExample.IdealPoint
