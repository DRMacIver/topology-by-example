/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.ConnectorExtension

/-!
# A natural strong deformation retraction of the connector extension

Keep the two common points and all connectors. First move each private tip
to its connector. Then move the tips to the second common point and the
original points to the first. Each step uses a pointwise specialization
and is fixed on the retained subspace.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.ConnectorExtension

/-- Comparable maps that agree on a chosen set are homotopic relative to that set. -/
private theorem relative_jump {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f g : C(A, B)} {D : Set A} (h : ∀ a, f a ⤳ g a) (he : EqOn f g D) :
    f.HomotopicRel g D := by
  classical
  let S : Set (I × A) := Prod.fst ⁻¹' ({1} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hc.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := fun t x hx ↦ by simp [Set.piecewise, he hx] }⟩

variable {X Y : Type*}

/-- The two common points and every connector. -/
def core (X : Type*) : Set (ConnectorExtension X) := insert hub (insert pole (range gate))

/-- Move each tip to the connector below it. -/
def lowerTip : ConnectorExtension X → ConnectorExtension X
  | tip x => gate x
  | z => z

/-- Leave connectors fixed and move every other point to one of the two common points. -/
def collapse : ConnectorExtension X → ConnectorExtension X
  | base _ => hub
  | tip _ => pole
  | z => z

theorem collapse_mem (p : ConnectorExtension X) : collapse p ∈ core X := by
  cases p <;> simp [collapse, core]

theorem collapse_fixed : EqOn collapse id (core X) := by
  rintro _ (rfl | rfl | ⟨x, rfl⟩) <;> rfl

theorem lowerTip_fixed : EqOn lowerTip id (core X) := by
  rintro _ (rfl | rfl | ⟨x, rfl⟩) <;> rfl

/-- Naturality of the intermediate map. -/
theorem lowerTip_map (f : X → Y) (p : ConnectorExtension X) :
    lowerTip (map f p) = map f (lowerTip p) := by
  cases p <;> rfl

/-- Naturality of the retraction followed by inclusion. -/
theorem collapse_map (f : X → Y) (p : ConnectorExtension X) :
    collapse (map f p) = map f (collapse p) := by
  cases p <;> rfl

variable [TopologicalSpace X]

theorem continuous_lowerTip : Continuous (lowerTip (X := X)) := by
  refine continuous_def.mpr fun U h ↦ ⟨h.1, h.2.1, fun x hx ↦ ?_⟩
  exact ⟨(h.2.2 x hx).1, (h.2.2 x hx).2.1, hx⟩

theorem continuous_collapse : Continuous (collapse (X := X)) := by
  refine continuous_def.mpr fun U h ↦
    ⟨h.preimage (continuous_const (y := hub)), fun _ hx ↦ hx, fun x hx ↦ ?_⟩
  obtain ⟨a, b, _⟩ := h.2.2 x hx
  exact ⟨h.2.1 x a, b, b⟩

/-- The retraction with codomain restricted to the retained subspace. -/
def project (X : Type*) [TopologicalSpace X] : C(ConnectorExtension X, ↥(core X)) :=
  ⟨fun p ↦ ⟨collapse p, collapse_mem p⟩, continuous_collapse.subtype_mk _⟩

/-- The subspace inclusion. -/
def includeCore (X : Type*) [TopologicalSpace X] : C(↥(core X), ConnectorExtension X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

theorem project_include : (project X).comp (includeCore X) = ContinuousMap.id _ := by
  ext1 z
  exact Subtype.ext (collapse_fixed z.property)

/-- A deformation onto the connectors and the common points, fixed on that subspace. -/
theorem deformation :
    (ContinuousMap.id (ConnectorExtension X)).HomotopicRel
      ((includeCore X).comp (project X)) (core X) := by
  let r : C(ConnectorExtension X, ConnectorExtension X) := ⟨lowerTip, continuous_lowerTip⟩
  have h₁ (p : ConnectorExtension X) : p ⤳ r p := by
    cases p with
    | tip x => exact specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2 x hx).2.2
    | _ => exact specializes_rfl
  have h₂ (p : ConnectorExtension X) : collapse p ⤳ r p := by
    cases p with
    | base x => exact specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x
    | tip x => exact specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2 x hx).2.1
    | _ => exact specializes_rfl
  exact (relative_jump (g := r) h₁ lowerTip_fixed.symm).trans
    (relative_jump (f := (includeCore X).comp (project X)) h₂
      (collapse_fixed.trans lowerTip_fixed.symm)).symm

/-- The homotopy type depends only on the subspace of connectors and common points. -/
def coreEquiv (X : Type*) [TopologicalSpace X] : ConnectorExtension X ≃ₕ ↥(core X) where
  toFun := project X
  invFun := includeCore X
  left_inv := deformation.homotopic.symm
  right_inv := by rw [project_include]

end TopologyByExample.ConnectorExtension
