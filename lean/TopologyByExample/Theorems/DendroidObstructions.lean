/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidSteadiness
public import TopologyByExample.Theorems.DendriteMaps
import TopologyByExample.Theorems.DendroidTrees.Approximation
import Mathlib.Topology.Homotopy.Path

/-!
# Obstructions to disjoint deformations of the identity

Two deformations into opposite closed sides of a one-point cut imply
contractibility, as does a single deformation into a locally connected
image in a dendroid. We also relate invariance under deformations to
the kernel of steadiness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open ContinuousMap
open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- Deforming the identity into each of two closed sides joined at
a point makes the space contractible. -/
theorem contractible_of_cut {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hu : A ∪ B = univ) {p : X} (hp : A ∩ B ⊆ {p}) {f g : C(X, X)}
    (hf : (ContinuousMap.id X).Homotopic f) (hg : (ContinuousMap.id X).Homotopic g)
    (hfa : range f ⊆ A) (hgb : range g ⊆ B) : ContractibleSpace X := by
  classical
  let r : X → X := fun x => if x ∈ A then x else p
  have ea : EqOn r id A := fun _ hx => ite_eq_left hx
  have eb : EqOn r (fun _ => p) B := by
    intro x hx
    by_cases h : x ∈ A
    · exact (ea h).trans (hp ⟨h, hx⟩)
    exact ite_eq_right h
  have hr : Continuous r := by
    rw [← continuousOn_univ, ← hu, continuousOn_union_iff_of_isClosed ha hb]
    exact ⟨continuous_id.continuousOn.congr ea, continuous_const.continuousOn.congr eb⟩
  let R : C(X, X) := ⟨r, hr⟩
  have a : R.comp f = f := ContinuousMap.ext fun x => ea (hfa (mem_range_self x))
  have b : R.comp g = ContinuousMap.const X p :=
    ContinuousMap.ext fun x => eb (hgb (mem_range_self x))
  have H := (Homotopic.refl R).comp (hf.symm.trans hg)
  rw [a, b] at H
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨p, hf.trans H⟩

variable {Y : Type} [TopologicalSpace Y]

/-- A nonempty proper subset preserved by all deformations of the identity
obstructs contractibility. -/
theorem not_contractible_of_invariant {A : Set Y} (hn : A.Nonempty) (hp : A ≠ univ)
    (ha : ∀ x ∈ A, orbit x ⊆ A) : ¬ ContractibleSpace Y := by
  intro h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨z, hz⟩ := id_nullhomotopic Y
  apply hp
  refine eq_univ_of_forall fun y => ha x hx ?_
  exact ⟨ContinuousMap.const Y y,
    hz.trans (ContinuousMap.homotopic_const_iff.mpr (PathConnectedSpace.joined z y)), rfl⟩

/-- On a noncontractible dendroid every deformation of the identity
has a final image which fails to be locally connected. -/
theorem not_locallyConnected_range (hY : Dendroid Y) (hn : ¬ ContractibleSpace Y)
    {f : C(Y, Y)} (hf : (ContinuousMap.id Y).Homotopic f) :
    ¬ LocallyConnectedSpace (range f) := by
  intro hl
  have : MetrizableSpace Y := hY.1.2
  let := metrizableSpaceMetric Y
  have : CompactSpace Y := hY.1.1.2.1
  have : ConnectedSpace Y := hY.1.1.2.2.1
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
  have : ConnectedSpace (range f) :=
    isConnected_iff_connectedSpace.mp (isConnected_range f.continuous)
  let i : C(range f, Y) := ⟨_, continuous_subtypeVal⟩
  have hi := (DendroidTrees.hereditary hY).noSimpleClosedCurve.nullhomotopic i
  obtain ⟨p, hp⟩ := hi.comp_left ⟨_, f.continuous.rangeFactorization⟩
  exact hn ((contractible_iff_id_nullhomotopic Y).mpr ⟨p, hf.trans hp⟩)

/-- The usual cylinder formulation of a homotopically fixed set
is exactly closure under the orbits of its points. -/
theorem invariant_iff {A : Set Y} :
    (∀ H : Y × I → Y, Continuous H → (∀ y, H (y, 0) = y) →
      H '' (A ×ˢ univ) = A) ↔ ∀ x ∈ A, orbit x ⊆ A := by
  constructor
  · rintro h x hx z ⟨f, ⟨H⟩, rfl⟩
    have he := h (fun p => H (p.2, p.1)) (H.continuous.comp continuous_swap) H.apply_zero
    rw [← he]
    exact ⟨(x, 1), ⟨hx, trivial⟩, H.apply_one x⟩
  intro h H hc hz
  let f : C(Y, Y) := ⟨_, hc.comp (continuous_id.prodMk (continuous_const (y := (1 : I))))⟩
  let G : Homotopy (ContinuousMap.id Y) f :=
    ⟨⟨fun p => H (p.2, p.1), hc.comp continuous_swap⟩, hz, fun _ => rfl⟩
  refine Subset.antisymm ?_ (fun y hy => ⟨(y, 0), ⟨hy, trivial⟩, hz y⟩)
  rintro _ ⟨⟨x, t⟩, ⟨hx, -⟩, rfl⟩
  exact h x hx ⟨G.curry t, homotopic_slice G t, rfl⟩

/-- The steady subsets are precisely the subsets of the kernel. -/
theorem steady_iff {B : Set Y} :
    (∀ H : Y × I → Y, Continuous H → (∀ y, H (y, 0) = y) →
      ∀ b ∈ B, ∃ y : Y, H (y, 1) = b) ↔ B ⊆ kernel Y := by
  constructor
  · rintro h b hb f ⟨H⟩
    obtain ⟨y, he⟩ := h (fun p => H (p.2, p.1))
      (H.continuous.comp continuous_swap) H.apply_zero b hb
    exact ⟨y, (H.apply_one y).symm.trans he⟩
  intro h H hc hz b hb
  let f : C(Y, Y) := ⟨fun y => H (y, 1), hc.comp (continuous_id.prodMk continuous_const)⟩
  exact h hb f ⟨⟨⟨_, hc.comp continuous_swap⟩, hz, fun _ => rfl⟩⟩

end TopologyByExample.Dendroids
