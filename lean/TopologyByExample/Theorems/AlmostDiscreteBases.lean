/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SmallClasses

/-!
# Local bases at the nonisolated point of an almost discrete space

A weak base gives genuine neighbourhoods at the exceptional point.
A nonclosed countable set gives a countable local π-base there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [h : AlmostDiscreteSpace X]

/-- An almost discrete weakly first countable space is first countable. -/
theorem first_of_weak [hw : RadialMore.Weak X] : FirstCountableTopology X := by
  obtain ⟨p, -, hi⟩ := h.exists_not_isOpen_singleton
  obtain ⟨B, hb, -, ho⟩ := hw.out
  have hop (n : ℕ) : IsOpen (B p n) := by
    refine (ho _).mpr fun y hy ↦ ?_
    by_cases he : y = p
    · exact ⟨n, he ▸ Subset.rfl⟩
    obtain ⟨m, hm⟩ := (ho _).mp (hi y he) y rfl
    exact ⟨m, hm.trans (singleton_subset_iff.mpr hy)⟩
  constructor
  intro x
  by_cases he : x = p
  · subst x
    suffices (𝓝 p).HasBasis (fun _ ↦ True) (B p) from this.isCountablyGenerated
    rw [hasBasis_iff]
    intro U
    constructor
    · intro hu
      obtain ⟨V, hv, hv', hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := (ho V).mp hv' p hp
      exact ⟨n, trivial, hn.trans hv⟩
    rintro ⟨n, -, hn⟩
    exact mem_of_superset ((hop n).mem_nhds (hb p n)) hn
  rw [(isOpen_singleton_iff_nhds_eq_pure x).mp (hi x he)]
  infer_instance

/-- The singletons of a nonclosed countable set form a local π-base
at the only nonisolated point. -/
theorem piCharacter_of_not_countableSetsClosed (hn : ¬ CountableSetsClosed X) :
    CountablePiCharacter X := by
  obtain ⟨p, -, hi⟩ := h.exists_not_isOpen_singleton
  obtain ⟨s, hs, ho⟩ : ∃ s : Set X, s.Countable ∧ ¬ IsClosed s := by
    by_contra! hall
    exact hn ⟨hall⟩
  obtain ⟨z, hz, hzs⟩ := not_subset.mp (mt closure_subset_iff_isClosed.mp ho)
  have hp : z = p := by
    by_contra he
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hz _ (hi z he) rfl
    exact hzs h
  subst z
  constructor
  intro x
  by_cases he : x = p
  · subst x
    refine ⟨_, ⟨?_, ?_⟩, hs.image (fun y ↦ ({y} : Set X))⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact ⟨hi y (fun h ↦ hzs (h ▸ hy)), singleton_nonempty _⟩
    intro U hu hx
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hz U hu hx
    exact ⟨_, mem_image_of_mem _ hys, singleton_subset_iff.mpr hy⟩
  refine ⟨{{x}}, ⟨?_, fun _ _ hx ↦ ⟨_, rfl, singleton_subset_iff.mpr hx⟩⟩,
    countable_singleton _⟩
  rintro _ rfl
  exact ⟨hi _ he, singleton_nonempty _⟩

end TopologyByExample.AlmostDiscreteSpace

end
