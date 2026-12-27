/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Bases
import Mathlib.Topology.Constructions

/-!
# When taking a closure commutes with taking a fibre

For a relation with a second countable target the closure of a
typical fibre agrees with the fibre of the closure, provided the
parameters at which the fibre meets an open set form an open set.
One useful example is a union of graphs of continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [SecondCountableTopology Y]

/-- If meeting an open set is an open condition on the parameter,
then on a residual set of parameters every point approximable via
nearby fibres is approximable in the fibre itself. -/
theorem eventually_approximation_in_fibre {S : X → Set Y}
    (h : ∀ V, IsOpen V → IsOpen {x | (S x ∩ V).Nonempty}) :
    ∀ᶠ x in residual X, ∀ y : Y, (∀ V ∈ 𝓝 y, x ∈ closure {z | (S z ∩ V).Nonempty}) →
      y ∈ closure (S x) := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Y
  have := hc.to_subtype
  have hs : ∀ᶠ x in residual X, ∀ V : B, x ∈ closure {z | (S z ∩ V.val).Nonempty} →
      (S x ∩ V.val).Nonempty := by
    apply eventually_countable_forall.mpr
    intro V
    have he := eventuallyEqSet_iff.mp
      (closure_residualEq (h V.val (hb.isOpen V.property)).isLocallyClosed)
    exact he.mono fun _ hx ↦ hx.mp
  filter_upwards [hs] with x hx y hy
  rw [mem_closure_iff]
  intro V ho hyv
  obtain ⟨W, hw, hyw, hsub⟩ := hb.exists_subset_of_mem_open hyv ho
  obtain ⟨z, hz, hzw⟩ := hx ⟨W, hw⟩ (hy W (hb.mem_nhds hw hyw))
  exact ⟨z, hsub hzw, hz⟩

/-- Vertical sections of the closure of a relation coincide with
closures of the vertical sections on a residual set. -/
theorem eventually_closure_fibre_eq {R : Set (X × Y)}
    (h : ∀ V, IsOpen V → IsOpen {x | ∃ y ∈ V, (x, y) ∈ R}) :
    ∀ᶠ x in residual X, closure {y | (x, y) ∈ R} = {y | (x, y) ∈ closure R} := by
  let S (x : X) := {y | (x, y) ∈ R}
  have ho (V) (hv : IsOpen V) : IsOpen {x | (S x ∩ V).Nonempty} := by
    simpa only [S, Set.Nonempty, mem_inter_iff, mem_ofPred_eq, and_comm] using h V hv
  filter_upwards [eventually_approximation_in_fibre ho] with x hx
  refine Subset.antisymm (closure_minimal (fun _ hy ↦ subset_closure hy)
    (isClosed_closure.preimage (continuous_const.prodMk continuous_id))) ?_
  intro y hy
  apply hx y
  intro V hv
  rw [mem_closure_iff]
  intro U hu hxu
  obtain ⟨W, hw, hw', hyw⟩ := mem_nhds_iff.mp hv
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := mem_closure_iff.mp
    (show (x, y) ∈ closure R from hy) _ (hu.prod hw') ⟨hxu, hyw⟩
  exact ⟨a, ha, b, hab, hw hb⟩

/-- Application to arbitrary unions of continuous graphs. -/
theorem eventually_approximation_in_range {ι : Type*} {F : ι → X → Y}
    (h : ∀ i, Continuous (F i)) :
    ∀ᶠ x in residual X, ∀ y : Y, (∀ V ∈ 𝓝 y, x ∈ closure {z | ∃ i, F i z ∈ V}) →
      y ∈ closure (range fun i ↦ F i x) := by
  let S (x : X) := range fun i ↦ F i x
  have he (V : Set Y) : {x | (S x ∩ V).Nonempty} = {x | ∃ i, F i x ∈ V} := by
    ext x
    exact ⟨fun ⟨_, ⟨i, rfl⟩, hi⟩ ↦ ⟨i, hi⟩, fun ⟨i, hi⟩ ↦ ⟨_, ⟨i, rfl⟩, hi⟩⟩
  have ho (V) (hv : IsOpen V) : IsOpen {x | (S x ∩ V).Nonempty} := by
    rw [he, ofPred_exists]
    exact isOpen_iUnion fun i ↦ hv.preimage (h i)
  filter_upwards [eventually_approximation_in_fibre ho] with x hx y hy
  exact hx y fun V hv ↦ (he V).symm ▸ hy V hv

/-- The parameters whose fibres have empty interior form a Gδ set
when each horizontal section is closed. -/
theorem isGδ_setOf_empty_interior {S : X → Set Y} (h : ∀ y, IsClosed {x | y ∈ S x}) :
    IsGδ {x | interior (S x) = ∅} := by
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis Y
  have := hc.to_subtype
  have ha : {x | interior (S x) = ∅} = ⋂ V : B, {x | V.val ⊆ S x}ᶜ := by
    ext x
    constructor
    · intro hx
      apply mem_iInter.mpr
      intro V hs
      have hsub := interior_maximal (show V.val ⊆ S x from hs) (hb.isOpen V.property)
      rw [show interior (S x) = ∅ from hx] at hsub
      exact he (subset_empty_iff.mp hsub ▸ V.property)
    · intro hx
      apply not_nonempty_iff_eq_empty.mp
      rintro ⟨y, hy⟩
      obtain ⟨V, hv, _, hsub⟩ := hb.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hy)
      exact mem_iInter.mp hx ⟨V, hv⟩ hsub
  rw [ha]
  refine IsGδ.iInter_of_isOpen fun V ↦ isOpen_compl_iff.mpr ?_
  have heq : {x | V.val ⊆ S x} = ⋂ y ∈ V.val, {x | y ∈ S x} :=
    by ext x; simp only [mem_iInter, mem_ofPred_eq, subset_def]
  rw [heq]
  exact isClosed_biInter fun y _ ↦ h y

end TopologyByExample
