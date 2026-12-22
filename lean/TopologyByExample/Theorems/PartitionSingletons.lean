/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationPoints
import TopologyByExample.Theorems.SparseTwin013

/-!
# Closed discrete subsets of partition spaces

If a set meets a block, every other point in the block is an accumulation
point of the set. The union of the singleton blocks is therefore the
largest closed discrete subset. Its cardinality decides limit point
compactness and countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X]
  {m : X → Cardinal.{u}} {p : Y → X} (h : IndiscreteFibres m p)

include h

/-- A set has no accumulation points exactly when it uses only singleton blocks. -/
theorem partition_no_accPt {s : Set Y} :
    (∀ z, ¬ AccPt z (𝓟 s)) ↔ s ⊆ {y | m (p y) = 1} := by
  constructor
  · intro hn y hy
    apply (h.preimage_singleton_iff y).mp
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr rfl)
    have he : p z = p y := hz
    by_contra hne
    apply hn z
    exact accPt_iff_nhds.mpr fun _ hU ↦
      ⟨y, ⟨h.fibre_subset hU he.symm, hy⟩, fun e ↦ hne e.symm⟩
  intro hs z hz
  have ho := (isOpen_discrete ({p z} : Set X)).preimage h.inducing.continuous
  obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp hz _ (ho.mem_nhds rfl)
  have he : p y = p z := hy
  apply hne
  exact Eq.symm (show z ∈ ({y} : Set Y) by
    rw [← (h.preimage_singleton_iff y).mpr (hs hys)]
    exact he.symm)

omit [DiscreteTopology X] in
/-- The singleton blocks and the points in their union are equinumerous. -/
theorem partition_singletons :
    #{y : Y // m (p y) = 1} = #{x : X // m x = 1} := by
  let f : {y : Y // m (p y) = 1} → {x : X // m x = 1} := fun y ↦ ⟨p y, y.property⟩
  refine mk_congr (Equiv.ofBijective f ⟨?_, ?_⟩)
  · intro y z e
    apply Subtype.ext
    change y.val ∈ ({z.val} : Set Y)
    rw [← (h.preimage_singleton_iff z.val).mpr z.property]
    exact congrArg Subtype.val e
  · rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨⟨y, hx⟩, rfl⟩

/-- Limit point compactness says there are finitely many singleton blocks. -/
theorem partition_lpc :
    (∀ s : Set Y, s.Infinite → ∃ y, AccPt y (𝓟 s)) ↔ #{x // m x = 1} < ℵ₀ := by
  let D := {y : Y | m (p y) = 1}
  rw [← h.partition_singletons]
  change _ ↔ #D < ℵ₀
  rw [lt_aleph0_iff_set_finite]
  constructor
  · intro hl
    by_contra hi
    obtain ⟨z, hz⟩ := hl D hi
    exact h.partition_no_accPt.mpr Subset.rfl z hz
  intro hf s hi
  by_contra! hn
  exact hi (hf.subset (h.partition_no_accPt.mp hn))

/-- Countable extent says there are at most countably many singleton blocks. -/
theorem partition_extent :
    (∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) ↔ #{x // m x = 1} ≤ ℵ₀ := by
  let D := {y : Y | m (p y) = 1}
  rw [← h.partition_singletons]
  change _ ↔ #D ≤ ℵ₀
  rw [le_aleph0_iff_set_countable]
  constructor
  · intro he
    by_contra hu
    obtain ⟨z, hz⟩ := he D hu
    exact h.partition_no_accPt.mpr Subset.rfl z hz
  intro hc s hu
  by_contra! hn
  exact hu (hc.mono (h.partition_no_accPt.mp hn))

/-- A closed discrete set of size at least continuum exists exactly when
there are at least continuum many singleton blocks. -/
theorem partition_closed_discrete :
    (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔ 𝔠 ≤ #{x // m x = 1} := by
  rw [← h.partition_singletons]
  constructor
  · rintro ⟨s, hc, hd, hs⟩
    exact hs.trans (mk_le_mk_of_subset (h.partition_no_accPt.mp
      (isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩)))
  intro hs
  have hd := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    (h.partition_no_accPt.mpr Subset.rfl)
  exact ⟨_, hd.1, hd.2, hs⟩

end TopologyByExample.IndiscreteFibres
