/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Converge
public import TopologyByExample.Theorems.CountableSpread

/-!
# Discrete selection in the ambient topology

Basic sets with countable traces on a distinguished list give bounded
columns after numbering. Every isolated subtable lifts to a discrete
subspace of the same cardinality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Set Cardinal Function Filter Topology TopologicalSpace

variable {Z : Type} {r : OmegaOne → Z} {O : OmegaOne → Set Z}

variable [TopologicalSpace Z]

namespace Numbering

variable (s : Numbering r)

/-- An actual base gives the incidence conditions. -/
theorem base [RegularSpace Z] (hb : IsTopologicalBasis (range O))
    (h : ∀ i, (r ⁻¹' O i).Countable) : Base first s.points (s.table O) := by
  have ho (i) := hb.isOpen (mem_range_self i)
  constructor
  · intro a ha b hb' x hx hx₁ hx₂
    obtain ⟨i, rfl⟩ := of_idx ha
    obtain ⟨j, rfl⟩ := of_idx hb'
    obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hx
    have hz : z ∈ O i ∩ O j := ⟨(s.read O z i).mp hx₁, (s.read O z j).mp hx₂⟩
    obtain ⟨_, ⟨k, rfl⟩, hk, hs⟩ := hb.exists_subset_of_mem_open hz ((ho i).inter (ho j))
    exact ⟨_, idx_mem k, (s.read O _ _).mpr hk, s.sub (hs.trans inter_subset_left),
      s.sub (hs.trans inter_subset_right)⟩
  · intro x hx
    obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hx
    obtain ⟨_, ⟨j, rfl⟩, hj, _⟩ := hb.exists_subset_of_mem_open (mem_univ z) isOpen_univ
    obtain ⟨_, ⟨i, rfl⟩, hi, hs⟩ := hb.exists_closure_subset ((ho j).mem_nhds hj)
    refine ⟨_, idx_mem i, (s.read O _ _).mpr hi, _, idx_mem j, fun y hy hn ↦ ?_⟩
    obtain ⟨w, rfl⟩ := ZFSet.mem_range.mp hy
    have hw : w ∈ (closure (O i))ᶜ := fun h ↦ hn ((s.read O _ _).mpr (hs h))
    obtain ⟨_, ⟨k, rfl⟩, hk, hu⟩ := hb.exists_subset_of_mem_open hw isClosed_closure.isOpen_compl
    refine ⟨_, idx_mem k, (s.read O _ _).mpr hk, fun a ha ha' hn' ↦ ?_⟩
    obtain ⟨v, rfl⟩ := ZFSet.mem_range.mp ha
    exact hu ((s.read O v k).mp ha') (subset_closure ((s.read O v i).mp hn'))
  intro a ha
  obtain ⟨i, rfl⟩ := of_idx ha
  obtain ⟨b, ht⟩ := bound (h i)
  refine ⟨_, idx_mem b, fun x hx he ↦ ?_⟩
  obtain ⟨j, rfl⟩ := of_idx hx
  rw [← s.initial j] at he
  exact idx_lt.mpr (ht _ ((s.read O _ _).mp he))

/-- A discrete witness contradicts countable spread. -/
theorem excludes [CountableSpread Z] (hb : IsTopologicalBasis (range O))
    (hd : Discrete world first s.points (s.table O)) : False := by
  obtain ⟨B, _, hs, hn, hu⟩ := hd
  let D := {z | s.p z ∈ B}
  have h : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦ ?_
    obtain ⟨a, ha, hv, hi⟩ := hu _ hz
    obtain ⟨i, rfl⟩ := of_idx ha
    refine ⟨O i, hb.isOpen (mem_range_self _), Set.ext fun y ↦ ?_⟩
    rw [mem_singleton_iff]
    exact ⟨fun h ↦ (s.inj (hi _ h.2 ((s.read O _ _).mpr h.1))).symm,
      fun e ↦ e.symm ▸ And.intro ((s.read O _ _).mp hv) hz⟩
  refine hn (countable_iff.mpr (((CountableSpread.out D h).image s.p).mono ?_))
  intro x hx
  obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp (hs hx)
  exact ⟨z, hx, rfl⟩

end Numbering

/-- There is no small sequentially compact space of countable spread with expansions
and a basic cover meeting the distinguished sequence in countable sets. -/
theorem obstruction [RegularSpace Z] [SeqCompactSpace Z] [CountableSpread Z]
    (h : DiscreteIn world) (hz : #Z ≤ Cardinal.aleph 2) (hr : Injective r)
    (hb : IsTopologicalBasis (range O)) (hc : ∀ i, (r ⁻¹' O i).Countable)
    (he : Expands Z) : False := by
  obtain ⟨s⟩ := numbering hr hz
  exact s.excludes hb (h _ (mem_univ _) s.lower s.upper _ (mem_univ _)
    (s.base hb hc) (s.selection hb he))

end TopologyByExample.Forcing.IncidenceTable
