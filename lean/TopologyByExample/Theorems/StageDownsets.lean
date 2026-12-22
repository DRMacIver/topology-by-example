/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageCover
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.PartialGroup
import TopologyByExample.Theorems.PartialSober

/-!
# Finite point closures of staged labellings

Project a specialisation to the word and the stage. The word can only
lose labels and the stage has at most three choices. This gives finite
point closures, first upstairs and then in the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StageLabels

open Stage

private theorem vertex_closed (n : ℕ) : IsClosed ({v n} : Set Stage) := by
  apply isOpen_compl_iff.mp
  rw [open_iff]
  simp

private theorem stage_t0 : T0Space Stage := by
  constructor
  rintro (n | n) y h
  · exact (mem_singleton_iff.mp ((h.mem_closed_iff (vertex_closed n)).mp rfl)).symm
  · have ho : IsOpen ({e n} : Set Stage) := by simp [open_iff]
    exact (mem_singleton_iff.mp ((h.mem_open_iff ho).mp rfl)).symm

private theorem stage_closure (s : Stage) : (closure {s}).Finite := by
  cases s with
  | v n => rw [(vertex_closed n).closure_eq]; exact finite_singleton _
  | e n =>
    let S : Set Stage := {e n, v n, v (n + 1)}
    have hc : IsClosed S := by
      apply isOpen_compl_iff.mp
      rw [open_iff]
      constructor <;> intro i hi he <;> simp [S] at he <;> subst i <;> simp [S] at hi
    exact (show S.Finite by simp [S]).subset (closure_minimal (by simp [S]) hc)

variable {G : Type*} [Group G] [Countable G]

/-- The admissible subspace inherits T₀ from the words and the incidence ray. -/
theorem total_t0 : T0Space (Total G) := by
  have : T0Space (PartialLabels.Total G) := PartialLabels.total_t0
  have := stage_t0
  infer_instance

/-- There are only finitely many restrictions and specialisations of the stage. -/
theorem finite_closure_total (a : Total G) : (closure {a}).Finite := by
  have hw := PartialLabels.finite_closure_of_finite a.val.1.property
  refine (hw.prod (stage_closure a.val.2)).of_injOn
    (f := fun z : Total G ↦ (z.val.1.val, z.val.2)) ?_ ?_
  · intro b hb
    have h := (subtype_specializes_iff a b).mp (specializes_iff_mem_closure.mpr hb)
    exact ⟨specializes_iff_mem_closure.mp
      ((subtype_specializes_iff _ _).mp (h.map continuous_fst)),
      specializes_iff_mem_closure.mp (h.map continuous_snd)⟩
  · intro b _ c _ he
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    exact Subtype.ext (Prod.ext (Subtype.ext h₁) h₂)

/-- The quotient topology is Alexandrov. -/
theorem alexandrov : AlexandrovDiscrete (Space G) :=
  alexandrovDiscrete_coinduced (f := project (G := G))

/-- The open charts of the quotient are T₀. -/
theorem t0 : T0Space (Space G) := by
  have : T0Space (Total G) := total_t0
  apply T0Space.of_open_cover
  intro x
  obtain ⟨a, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, ha, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph a
  exact ⟨e.target, he.symm ▸ e.map_source ha, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

/-- Every specialisation of an orbit lifts to a specialisation of a given representative. -/
theorem finite_closure (x : Space G) : (closure {x}).Finite := by
  have hq := quotient_covering (G := G)
  obtain ⟨a, rfl⟩ := hq.surjective x
  refine ((finite_closure_total a).image project).subset ?_
  intro y hy
  obtain ⟨b, rfl⟩ := hq.surjective y
  have ho : IsOpen (project '' nhdsKer {b}) := hq.isCoveringMap.isOpenMap _ isOpen_nhdsKer
  obtain ⟨c, hc, he⟩ := (specializes_iff_mem_closure.mpr hy).mem_open ho
    (mem_image_of_mem _ (subset_nhdsKer (mem_singleton b)))
  obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp he.symm
  refine ⟨g • b, specializes_iff_mem_closure.mp ?_, hq.map_smul g⟩
  rw [← hg]
  exact (mem_nhdsKer_singleton.mp hc).map (hq.continuous_const_smul g)

/-- The least open neighbourhoods refine every open cover and form a point-finite family. -/
theorem metacompact : MetacompactSpace (Space G) where
  pointFinite_refinement U ho hc := by
    have : AlexandrovDiscrete (Space G) := alexandrov
    let V (x : Space G) := nhdsKer {x}
    refine ⟨range V, forall_mem_range.mpr (fun _ ↦ isOpen_nhdsKer), ?_, ?_, ?_⟩
    · exact eq_univ_of_forall fun x ↦
        ⟨V x, mem_range_self x, mem_nhdsKer_singleton.mpr specializes_rfl⟩
    · intro x
      refine ((finite_closure x).image V).of_injOn
        (f := Subtype.val) ?_ Subtype.val_injective.injOn
      rintro ⟨_, y, rfl⟩ hx
      exact ⟨y, specializes_iff_mem_closure.mp (mem_nhdsKer_singleton.mp hx), rfl⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu, hx⟩ := (show x ∈ ⋃₀ U by rw [hc]; trivial)
      exact ⟨u, hu, (ho u hu).nhdsKer_subset.mpr (singleton_subset_iff.mpr hx)⟩

/-- Points with the same finite closure size form a discrete subspace. -/
theorem countableDimensional : CountableDimensionalSpace (Space G) := by
  have : AlexandrovDiscrete (Space G) := alexandrov
  have : T0Space (Space G) := t0
  let S (n : ℕ) := {x : Space G | (closure {x}).ncard = n}
  refine ⟨S, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, rfl⟩, fun n ↦ ?_⟩
  have : DiscreteTopology (S n) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have he : Subtype.val ⁻¹' nhdsKer {x.val} = ({x} : Set (S n)) := by
      refine Subset.antisymm ?_
        (singleton_subset_iff.mpr (mem_nhdsKer_singleton.mpr specializes_rfl))
      intro y hy
      have hs := specializes_iff_closure_subset.mp (mem_nhdsKer_singleton.mp hy)
      have he := eq_of_subset_of_ncard_le hs (y.property.trans x.property.symm).le
        (finite_closure y.val)
      exact Subtype.ext (inseparable_iff_closure_eq.mpr he.symm).eq
    rw [← he]
    exact isOpen_nhdsKer.preimage continuous_subtypeVal
  infer_instance

/-- The compact-open homeomorphism group has continuous composition and inversion. -/
theorem compactOpen : CompactOpenHomeoGroup (Space G) := by
  have : AlexandrovDiscrete (Space G) := alexandrov
  refine compactOpen_of_finite_downsets fun x _ _ hx ↦
    ⟨x, hx, specializes_rfl, ?_, finite_closure x⟩
  rw [saturation, ← nhdsKer_def]
  exact isOpen_nhdsKer

end TopologyByExample.StageLabels
