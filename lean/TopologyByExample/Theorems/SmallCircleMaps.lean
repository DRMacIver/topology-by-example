/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleSeparation
public import TopologyByExample.Theorems.SparseTwin017
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Connected.PathConnected

/-!
# Small circles constrain homotopies of injections

When the target is a normal Hausdorff space of dimension at
most one, an injective continuous map cannot move under a
homotopy at any point that has circles in every neighbourhood.
The argument gives a clopen separation in the mapping space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Embedded circles in nonempty open sets supply embedded circles in
the subtype of every neighbourhood. -/
theorem not_noSimpleClosedCurve_of_circles
    (h : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ e : C(Circle, X), Injective e ∧ range e ⊆ V)
    (x : X) (U : Set X) (hu : U ∈ 𝓝 x) : ¬NoSimpleClosedCurve U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨e, he, hs⟩ := h V ho ⟨x, hx⟩
  exact fun hn ↦ hn ⟨fun z ↦ ⟨e z, hv (hs (mem_range_self z))⟩,
    e.continuous.subtype_mk _⟩
    (fun _ _ h ↦ he (congrArg Subtype.val h))

variable [T2Space Y] [NormalSpace Y] [DimAtMostOneSpace Y]

/-- An injection can be separated by a clopen set from any map that
disagrees with it at a point with arbitrarily small circles. -/
theorem exists_isClopen_of_small_circles {x : X}
    (hx : ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U) {f g : C(X, Y)}
    (hf : Injective f) (hne : f x ≠ g x) :
    ∃ S : Set C(X, Y), IsClopen S ∧ f ∈ S ∧ g ∉ S := by
  obtain ⟨V, W, ho, ho', hf', hg', hd⟩ := t2_separation hne
  let U := f ⁻¹' V ∩ g ⁻¹' W
  have hu : U ∈ 𝓝 x := inter_mem ((ho.preimage f.continuous).mem_nhds hf')
    ((ho'.preimage g.continuous).mem_nhds hg')
  obtain ⟨e, he⟩ := not_forall.mp (hx U hu)
  let k := (ContinuousMap.subtypeVal U).comp e
  apply exists_isClopen_of_disjoint_circle_images f g k
    (hf.comp (Subtype.val_injective.comp (not_not.mp he)))
  exact hd.mono (range_subset_iff.mpr fun z ↦ (e z).property.1)
    (range_subset_iff.mpr fun z ↦ (e z).property.2)

/-- All maps in the component of an injection agree with it at any
point with circles in all neighbourhoods. -/
theorem eq_at_of_connectedComponent_of_small_circles {x : X}
    (hx : ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U) {f g : C(X, Y)}
    (hf : Injective f) (hg : g ∈ connectedComponent f) : f x = g x := by
  by_contra hne
  obtain ⟨_, hs, h, h'⟩ := exists_isClopen_of_small_circles hx hf hne
  exact h' (hs.connectedComponent_subset h hg)

/-- An injective map from a space with circles in every neighbourhood
has a singleton connected component in the compact-open topology. -/
theorem connectedComponent_eq_singleton_of_small_circles
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U)
    {f : C(X, Y)} (hf : Injective f) : connectedComponent f = {f} := by
  apply Subset.antisymm _ (singleton_subset_iff.mpr mem_connectedComponent)
  intro g hg
  exact mem_singleton_iff.mpr (ContinuousMap.ext fun x ↦
    (eq_at_of_connectedComponent_of_small_circles (h x) hf hg).symm)

/-- Every continuous map homotopic to an injection agrees with the
injection at any point with circles in all neighbourhoods. -/
theorem eq_at_of_homotopic_of_small_circles {x : X}
    (hx : ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U) {f g : C(X, Y)}
    (hf : Injective f) (hg : f.Homotopic g) : f x = g x := by
  obtain ⟨H⟩ := hg
  apply eq_at_of_connectedComponent_of_small_circles hx hf
  apply pathComponent_subset_component
  exact ⟨⟨H.toContinuousMap.curry, ContinuousMap.ext H.apply_zero,
    ContinuousMap.ext H.apply_one⟩⟩

end TopologyByExample
