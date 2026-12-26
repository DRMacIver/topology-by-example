/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsImages
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Most principal evaluations cannot move

On a set of evaluations every subset is cut out by a coordinate.
A countable set carries at most continuum many different columns,
so its closure cannot contain continuum many evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

open Cardinal
open scoped unitInterval

variable {A : Type}

/-- A countable set captures fewer than continuum many evaluations in its closure. -/
theorem few_points {T : Set (Space A)} (ht : T.Countable)
    {B : Set A} (hb : ∀ a ∈ B, point a ∈ closure T) : #B < 𝔠 := by
  classical
  let column (U : Set B) (x : T) := coord x.val (Subtype.val '' U)
  have hi : Function.Injective column := by
    intro U V h
    have he : EqOn (fun x ↦ coord x (Subtype.val '' U))
        (fun x ↦ coord x (Subtype.val '' V)) T :=
      fun x hx ↦ congrFun h ⟨x, hx⟩
    ext a
    have h' := he.closure (continuous_coord _) (continuous_coord _) (hb a a.property)
    change coord (point a.val) (Subtype.val '' U) =
      coord (point a.val) (Subtype.val '' V) at h'
    by_cases hu : a ∈ U <;> by_cases hv : a ∈ V <;>
      simp [hu, hv] at h' ⊢
  have hm := mk_le_of_injective hi
  rw [mk_set, mk_arrow, mk_real, lift_id, lift_id] at hm
  exact (Cardinal.cantor _).trans_le
    (hm.trans ((power_le_power_left continuum_ne_zero
      (mk_le_aleph0_iff.mpr ht.to_subtype)).trans_eq continuum_power_aleph0))

/-- In a deformation indexed by a connected separable parameter space and starting
at the identity, fewer than continuum many principal evaluations ever move. -/
theorem few_moved {P : Type*} [TopologicalSpace P] [PreconnectedSpace P] [SeparableSpace P]
    (H : C(P × Space A, Space A)) (p : P) (hp : ∀ x, H (p, x) = x) :
    #{a : A | ∃ q, H (q, point a) ≠ point a} < 𝔠 := by
  obtain ⟨T, ht, h⟩ := countable_carrier H p hp
  exact few_points ht h


/-- Every deformation of the identity fixes some evaluation for its entire duration. -/
theorem stationary (hA : 𝔠 ≤ #A) (f : C(Space A, Space A))
    (H : (ContinuousMap.id _).Homotopy f) :
    ∃ a : A, ∀ t, H (t, point a) = point a := by
  by_contra! h
  have ht := few_moved H.toContinuousMap 0 H.map_zero_left
  have he : {a : A | ∃ t, H.toContinuousMap (t, point a) ≠ point a} = Set.univ :=
    eq_univ_of_forall h
  rw [he, mk_univ] at ht
  exact ht.not_ge hA

/-- A self-map homotopic to the identity has a fixed point. -/
theorem fixed_of_homotopic (hA : 𝔠 ≤ #A) (f : C(Space A, Space A))
    (h : (ContinuousMap.id _).Homotopic f) : ∃ x, f x = x := by
  obtain ⟨H⟩ := h
  obtain ⟨a, ha⟩ := stationary hA f H
  exact ⟨point a, (H.map_one_left _).symm.trans (ha 1)⟩

/-- The obstruction to contractibility persists for all sets of at least continuum size. -/
theorem not_contractible (hA : 𝔠 ≤ #A) : ¬ ContractibleSpace (Space A) := by
  intro h
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (Space A)
  obtain ⟨T, ht, hm⟩ := countable_carrier H.toContinuousMap 0 H.map_zero_left
  have hf := few_points (ht.insert x) (B := Set.univ) (by
    intro a _
    by_cases ha : x = point a
    · exact subset_closure (Or.inl ha.symm)
    apply closure_mono (subset_insert _ _) (hm a ⟨1, ?_⟩)
    exact fun he ↦ ha ((H.map_one_left _).symm.trans he))
  rw [mk_univ] at hf
  exact hf.not_ge hA

end TopologyByExample.BingFunctions
