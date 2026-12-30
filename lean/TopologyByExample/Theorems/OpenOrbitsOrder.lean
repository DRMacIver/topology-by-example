/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Order.Separable

/-!
# Open orbits in complete linear orders

A nonisolated compact open orbit contains a strictly decreasing sequence
converging inside the orbit. Moving the limit to the least point of the
orbit gives a countable neighbourhood base there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenOrbitsSpace

variable {X : Type*} [TopologicalSpace X]

section Order

variable [CompleteLinearOrder X] [OrderTopology X] {O : Set X} {p : X}

omit [OrderTopology X] in
private theorem approach (ho : IsOpen O) (hp : IsLeast O p)
    (hn : ¬ IsOpen ({p} : Set X)) {V : Set X} (hv : IsOpen V) (hx : p ∈ V) :
    ∃ y ∈ O, p < y ∧ y ∈ V := by
  by_contra! h
  apply hn
  have he : O ∩ V = {p} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨hp.1, hx⟩)
    exact le_antisymm (le_of_not_gt fun hlt ↦ h y hy.1 hlt hy.2) (hp.2 hy.1)
  exact he ▸ ho.inter hv

private theorem sequence_in_orbit (ho : IsClopen O) (hp : IsLeast O p)
    (hn : ¬ IsOpen ({p} : Set X)) :
    ∃ a ∈ O, ∃ u : ℕ → X, (∀ n, u n ∈ O) ∧ (∀ n, a < u n) ∧ Tendsto u atTop (𝓝 a) := by
  let T := O ∩ Ioi p
  obtain ⟨x, hx, hpx, -⟩ := approach ho.isOpen hp hn isOpen_univ (mem_univ p)
  have : Nonempty T := ⟨⟨x, hx, hpx⟩⟩
  have : NoMinOrder T := by
    constructor
    intro y
    obtain ⟨z, hz, hpz, hzy⟩ := approach ho.isOpen hp hn isOpen_Iio
      (show p ∈ Iio y.val from y.property.2)
    exact ⟨⟨z, hz, hpz⟩, hzy⟩
  obtain ⟨v, hv⟩ := Nat.exists_strictAnti T
  let u (n : ℕ) := (v n).val
  have ha : StrictAnti u := fun _ _ h ↦ hv h
  have hs (n) : u n ∈ O := (v n).property.1
  have ht := tendsto_atTop_iInf ha.antitone
  exact ⟨_, ho.isClosed.mem_of_tendsto ht (Eventually.of_forall hs), u, hs,
    fun n ↦ (iInf_le u (n + 1)).trans_lt (ha (Nat.lt_succ_self n)), ht⟩

private theorem basis_at_min (ho : IsOpen O) (hp : IsLeast O p)
    {u : ℕ → X} (hu : ∀ n, p < u n) (ht : Tendsto u atTop (𝓝 p)) :
    (𝓝 p).IsCountablyGenerated := by
  suffices (𝓝 p).HasBasis (fun _ ↦ True) (fun n ↦ O ∩ Iio (u n)) from
    this.isCountablyGenerated
  rw [hasBasis_iff]
  intro W
  constructor
  · intro hw
    obtain ⟨V, ⟨⟨hv, hc⟩, hx⟩, hs⟩ := (nhds_basis_isOpen_ordConnected p).mem_iff.mp hw
    obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr (hv.mem_nhds hx))).exists
    exact ⟨n, trivial, fun _ h ↦ hs (hc.out hx hn ⟨hp.2 h.1, le_of_lt h.2⟩)⟩
  rintro ⟨n, -, hn⟩
  exact mem_of_superset ((ho.inter isOpen_Iio).mem_nhds ⟨hp.1, hu n⟩) hn

end Order

/-- In a completely linearly orderable space with open homeomorphism
orbits every point has a countable neighbourhood base. -/
theorem first_of_completeOrder [h : OpenOrbitsSpace X]
    (hc : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toLinearOrder.toPreorder) :
    FirstCountableTopology X := by
  obtain ⟨o, ht⟩ := hc
  have : CompactSpace X := compactSpace_of_completeLinearOrder
  constructor
  intro x
  let O := {y | ∃ e : X ≃ₜ X, e x = y}
  have ho : IsClopen O := by
    refine ⟨?_, h.out x⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    refine mem_of_superset ((h.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
    rintro _ ⟨e, rfl⟩ ⟨f, hf⟩
    exact hy ⟨f.trans e.symm, by simp [hf]⟩
  obtain ⟨p, hp⟩ := ho.isClosed.isCompact.exists_isLeast ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨f, hf⟩ := hp.1
  have : (𝓝 p).IsCountablyGenerated := by
    by_cases hi : IsOpen ({p} : Set X)
    · rw [(isOpen_singleton_iff_nhds_eq_pure p).mp hi]
      infer_instance
    obtain ⟨a, ⟨g, hg⟩, u, hu, hlt, ht⟩ := sequence_in_orbit ho hp hi
    let e := g.symm.trans f
    have he : e a = p := by simp [e, ← hg, hf]
    have hm (n) : e (u n) ∈ O := by
      obtain ⟨k, hk⟩ := hu n
      exact ⟨k.trans e, by simp [hk]⟩
    apply basis_at_min ho.isOpen hp (u := e ∘ u)
    · intro n
      exact lt_of_le_of_ne (hp.2 (hm n)) (he ▸ e.injective.ne (hlt n).ne)
    · rw [← he]
      exact (e.continuous.tendsto a).comp ht
  rw [← f.symm_apply_apply x, ← f.symm.map_nhds_eq, hf]
  infer_instance

end TopologyByExample.OpenOrbitsSpace

end
