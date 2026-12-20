/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoConverse
public import TopologyByExample.Theorems.DeltaPytkeevClopen
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.NatEmbedding

/-!
# The clopen grouping criterion

On a zero-dimensional T₁ domain a clopen interpolation with disjoint exceptional
sets permits the use of the point-finite approximation argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- On a zero-dimensional domain, grouping clopen ω-subcovers implies the
countable ω-subcover property for arbitrary open ω-covers. -/
theorem omegaLindelof_of_clopen_groupable [ZeroDimensionalSpace X]
    (h : ∀ U ∈ omegaCovers X, (∀ u ∈ U, IsClopen u) → ∃ V ⊆ U, OmegaGroupable V) :
    CountableSubcover .omega X := by
  constructor
  intro U hu
  let V := {v : Set X | IsClopen v ∧ ∃ u ∈ U, v ⊆ u}
  have hv : V ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ hv ↦ hv.1.isOpen) ?_ fun s ↦ ?_
    · rintro ⟨-, u, hm, he⟩
      exact hu.2.2.1 (by simp) ((univ_subset_iff.mp he) ▸ hm)
    obtain ⟨u, hm, hs⟩ := hu.2.2.2 s s.finite_toSet
    choose W hw hx hu' using fun x : s ↦
      exists_isClopen_mem_of_isOpen (hu.2.1 _ hm) (hs x.property)
    refine ⟨⋃ x, W x, ⟨isClopen_iUnion_of_finite hw, u, hm, iUnion_subset hu'⟩, ?_⟩
    exact fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx ⟨x, hx'⟩⟩
  obtain ⟨W, hw, ho, B, hb, -, he, -⟩ := h V hv (fun _ hm ↦ hm.1)
  have hc : W.Countable := he ▸ countable_iUnion (fun n ↦ (hb n).1.countable)
  have : Countable W := hc.to_subtype
  choose u hm hs using fun w : W ↦ (hw w.property).2
  refine ⟨range u, range_subset_iff.mpr hm, countable_range _, fun s hf ↦ ?_⟩
  obtain ⟨w, hmem, hsub⟩ := ho.2.finite_subset hf.toFinset
  refine ⟨_, mem_range_self (f := u) ⟨w, hmem⟩, ?_⟩
  simpa only [hf.coe_toFinset] using hsub.trans (hs ⟨w, hmem⟩)

/-- Clopen ω-covers suffice on a zero-dimensional T₁ domain when the target
is metrizable. -/
theorem reznichenko_of_clopen_groupable [ZeroDimensionalSpace X] [T1Space X]
    [MetrizableSpace Y]
    (h : ∀ U ∈ omegaCovers X, (∀ u ∈ U, IsClopen u) → ∃ V ⊆ U, OmegaGroupable V) :
    ReznichenkoSpace (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  cases finite_or_infinite X with
  | inl hfin =>
    have : FirstCountableTopology (PointwiseFunctionSpace X Y) :=
      firstCountable inferInstance inferInstance
    have : T1Space (PointwiseFunctionSpace X Y) := t1Space inferInstance
    exact ReznichenkoSpace.of_frechet
  | inr hinf =>
    have hl := omegaLindelof_of_clopen_groupable h
    have : LindelofSpace X :=
      (Homeomorph.lindelofSpace_iff (_root_.Homeomorph.funUnique (Fin 1) X)).mp
        (hl.lindelof_pi _)
    have := ultra_of_zero_lindelof (X := X)
    obtain ⟨E, hi, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
    choose z hz using fun n ↦ (hi n).nonempty
    apply ReznichenkoSpace.of_pointFinite
    intro A f hf hn
    refine pointFinite_of_groupable hl IsClopen (fun _ hu ↦ hu.isOpen) h z E ?_ ?_ hf hn
    · intro x
      have hs : {n | x ∈ E n}.Subsingleton := fun _ hi _ hj ↦
        by_contra fun hne ↦ Set.disjoint_left.mp (hd hne) hi hj
      rw [← Nat.cofinite_eq_atTop]
      exact hs.finite.compl_mem_cofinite
    intro n V W hc hw hs
    refine UltraparacompactSpace.clopen_interpolation _ _
      (hc.sdiff (ho n)) (hw.sdiff isClosed_singleton) fun x hx ↦ ⟨hs hx.1, ?_⟩
    exact fun hxz ↦ hx.2 ((show x = z n from hxz).symm ▸ hz n)

/-- For zero-dimensional T₁ domains the clopen criterion characterises
the Reznichenko property of pointwise convergence into any nontrivial
metrizable target. -/
theorem reznichenko_iff_clopen [ZeroDimensionalSpace X] [T1Space X]
    [MetrizableSpace Y] [Nontrivial Y] :
    ReznichenkoSpace (PointwiseFunctionSpace X Y) ↔
      ∀ U ∈ omegaCovers X, (∀ u ∈ U, IsClopen u) → ∃ V ⊆ U, OmegaGroupable V :=
  ⟨clopen_groupable_of_reznichenko, reznichenko_of_clopen_groupable⟩

end TopologyByExample.PointwiseFunctionSpace
