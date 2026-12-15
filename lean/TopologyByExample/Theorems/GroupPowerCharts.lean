/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrbits
public import TopologyByExample.Spaces.Circle
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.PowerGroups
import Mathlib.Topology.OpenPartialHomeomorph.Constructions

/-!
# Strong local homogeneity of powers of locally Euclidean groups

On a cylinder, use supported homeomorphisms in the finite block and
translate the remaining coordinates along a path controlled by that block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.GroupPowerCharts

variable {ι X : Type*} [TopologicalSpace X]

/-- A product of finitely many copies of a locally Euclidean space
is locally Euclidean. The dimensions can depend on the points. -/
theorem finitePower [Finite ι] (h : LocalModels.Variable false X) :
    LocalModels.Variable false (ι → X) := by
  classical
  let := Fintype.ofFinite ι
  refine ⟨fun x ↦ ?_⟩
  choose n hn using fun i ↦ h.out (x i)
  choose e he using (show ∀ i, ∃ e : OpenPartialHomeomorph X (Fin (n i) → ℝ),
    x i ∈ e.source from hn)
  let J := Σ i, Fin (n i)
  let c : (J → ℝ) ≃ₜ (∀ i, Fin (n i) → ℝ) :=
    { toEquiv := Equiv.piCurry (fun i (_ : Fin (n i)) ↦ ℝ)
      continuous_toFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (⟨i, j⟩ : J)
      continuous_invFun := continuous_pi fun i ↦
        (continuous_apply i.2).comp (continuous_apply i.1) }
  let d : (J → ℝ) ≃ₜ (Fin (Fintype.card J) → ℝ) :=
    _root_.Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) (Fintype.equivFin J)
  have he' : LocalModels.At x (∀ i, Fin (n i) → ℝ) :=
    ⟨OpenPartialHomeomorph.pi e, fun i _ ↦ he i⟩
  exact ⟨_, he'.change (c.symm.trans d)⟩

variable {A G : Type*} [TopologicalSpace A] [TopologicalSpace G]
  [Group G] [IsTopologicalGroup G]

private def translate (f : C(A, G)) : A × G ≃ₜ A × G where
  toFun z := (z.1, f z.1 * z.2)
  invFun z := (z.1, (f z.1)⁻¹ * z.2)
  left_inv _ := by simp
  right_inv _ := by simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem cylinder [CompletelyRegularSpace A] [PathConnectedSpace G] {U : Set A}
    (ho : IsOpen U) (hs : ∀ a ∈ U, ∀ b ∈ U, ∃ e : A ≃ₜ A, e a = b ∧ ∀ z ∉ U, e z = z)
    (x y : A × G) (hx : x.1 ∈ U) (hy : y.1 ∈ U) :
    ∃ e : A × G ≃ₜ A × G, e x = y ∧ ∀ z, z.1 ∉ U → e z = z := by
  obtain ⟨e, he, hfix⟩ := hs x.1 hx y.1 hy
  obtain ⟨u, hu, hz, ho'⟩ := completelyRegularSpace_iff_isOpen.mp inferInstance y.1 U ho hy
  obtain ⟨p⟩ := PathConnectedSpace.joined (y.2 * x.2⁻¹) (1 : G)
  let f : C(A, G) := ⟨p ∘ u, p.continuous.comp hu⟩
  refine ⟨(e.prodCongr (_root_.Homeomorph.refl G)).trans (translate f), ?_, ?_⟩
  · change (e x.1, p (u (e x.1)) * x.2) = y
    simp [he, hz]
  · intro z h
    change (e z.1, p (u (e z.1)) * z.2) = z
    have ht : u z.1 = 1 := ho' h
    simp [hfix _ h, ht]

/-- Every power of a path connected locally Euclidean topological group
is strongly locally homogeneous. -/
theorem slh (h : AdmitsTopologicalGroupStructure X) (hc : PathPreconnectedSpace X)
    (he : LocalModels.Variable false X) : StronglyLocallyHomogeneousSpace (ι → X) := by
  classical
  obtain ⟨g, hg⟩ := h.out
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  let A := (↥F → X)
  let e := _root_.Homeomorph.piEquivPiSubtypeProd (· ∈ F) (fun _ ↦ X)
  let B : Set A := univ.pi fun i ↦ V i.val
  have hb : IsOpen B := isOpen_set_pi finite_univ fun i _ ↦ (hv i i.property).1
  have ha : (e x).1 ∈ B := fun i _ ↦ (hv i i.property).2
  have hag : AdmitsTopologicalGroupStructure A := admitsTopologicalGroupStructure_power h
  have : CompletelyRegularSpace A := completelyRegularSpace_of_admitsGroup
  have hsl : StronglyLocallyHomogeneousSpace A := LocalModels.slh (finitePower he)
  obtain ⟨U, hu, hxu, hub, ht⟩ := hsl.out _ _ hb ha
  let r := Prod.fst ∘ e
  refine ⟨r ⁻¹' U, hu.preimage (continuous_fst.comp e.continuous), hxu, ?_, ?_⟩
  · exact fun v hv' ↦ hs fun i hi ↦ hub hv' ⟨i, hi⟩ trivial
  · intro a ha b hb
    obtain ⟨k, hk, hfix⟩ := cylinder hu ht (e a) (e b) ha hb
    exact ⟨e.trans (k.trans e.symm), by simp [hk], fun z hz ↦ by simp [hfix (e z) hz]⟩

/-- Constant sequences distinguish two points in the countable torus. -/
theorem torus_nontrivial : Nontrivial (ℕ → Circle) := by
  have := TopologyByExample.Circle.nontrivial
  infer_instance

end TopologyByExample.GroupPowerCharts
