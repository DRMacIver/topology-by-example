/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteQuasiSober
public import TopologyByExample.Theorems.OpenFamilyCriteria
public import TopologyByExample.Theorems.PointGames

/-!
# Generic points and the strong Choquet game

Complete Baireness in a countable topology gives a generic point in
each irreducible closed set. If there are only finitely many irreducible
components then their generic points form a finite dense set. Such a
set meets every move in the strong Choquet game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible closed subspace is Baire, so one point meets all
its nonempty open sets. -/
theorem CompletelyBaire.quasiSober [CountablyManyOpenSets X] (h : CompletelyBaire X) :
    QuasiSober X := by
  constructor
  intro S hi hc
  have : BaireSpace S := h S hc
  have : IrreducibleSpace S := Subtype.irreducibleSpace hi
  have : CountablyManyOpenSets S := CountablyManyOpenSets.of_inducing IsInducing.subtypeVal
  let I := {U : Opens S // (U : Set S).Nonempty}
  have hd : Dense (⋂ U : I, (U.val : Set S)) :=
    dense_iInter_of_isOpen (fun U ↦ U.val.isOpen)
      fun U ↦ U.val.isOpen.dense U.property
  obtain ⟨q, hq⟩ := hd.nonempty
  refine ⟨q.val, isGenericPoint_def.mpr (subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr q.property) hc) ?_)⟩
  intro x hx
  apply specializes_iff_mem_closure.mp
  refine specializes_iff_forall_open.mpr fun U hu hux ↦ ?_
  exact mem_iInter.mp hq
    ⟨⟨_, hu.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ S))⟩, ⟨⟨x, hx⟩, hux⟩⟩

/-- Generic points of the finitely many components form a finite dense set. -/
theorem CountablyManyRegularOpenSets.finite_dense_of_quasiSober
    [h : CountablyManyRegularOpenSets X] [QuasiSober X] :
    ∃ D : Set X, D.Finite ∧ Dense D := by
  have hc := countablyManyRegularOpenSets_iff_components.mp h
  have := hc.to_subtype
  choose q hq using fun C : irreducibleComponents X ↦
    QuasiSober.sober C.property.1 (isClosed_of_mem_irreducibleComponents _ C.property)
  refine ⟨range q, finite_range q, dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_⟩
  let C : irreducibleComponents X :=
    ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents _⟩
  exact ⟨q C, ((hq C).mem_open_set_iff hu).mpr ⟨x, mem_irreducibleComponent, hx⟩,
    mem_range_self _⟩

/-- Simply repeating each marked neighbourhood wins when there is a finite dense set. -/
theorem StronglyChoquetSpace.of_finite_dense {D : Set X} (hf : D.Finite) (hd : Dense D) :
    StronglyChoquetSpace X := by
  refine ⟨fun _ _ p ↦ p.2, fun _ _ _ h ↦ ⟨h, Subset.rfl⟩, fun p hp hn ↦ ?_⟩
  have hm : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le hn
  have hh : ∃ᶠ n in atTop, ∃ d ∈ D, d ∈ (p n).2 := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    obtain ⟨d, h, he⟩ := mem_closure_iff_nhds.mp (hd (p n).1) _ (hp n)
    exact ⟨d, he, h⟩
  obtain ⟨d, _, hh⟩ := hf.frequently_exists.mp hh
  refine ⟨d, fun n ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := frequently_atTop.mp hh n
  exact hm hk he

/-- Quasi-sobriety and finite cellularity suffice in the strong Choquet game. -/
theorem CountablyManyRegularOpenSets.stronglyChoquet_of_quasiSober
    [CountablyManyRegularOpenSets X] [QuasiSober X] : StronglyChoquetSpace X := by
  obtain ⟨_, hf, hd⟩ := finite_dense_of_quasiSober (X := X)
  exact StronglyChoquetSpace.of_finite_dense hf hd

end TopologyByExample
