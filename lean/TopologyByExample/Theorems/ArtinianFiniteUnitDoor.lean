/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoorRecognitionGroups
public import TopologyByExample.Theorems.TinyBundle048
import TopologyByExample.Spaces.OrbitPairs
import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Theorems.StabilizerEvaluation
import Mathlib.Tactic.TypeStar

/-!
# Transpositions in door spaces

Two points of a door space can be interchanged, with all other points
fixed, whenever they agree as to whether their singletons are open and
whether they are closed. This restricts the possible automorphism groups,
point stabilizers and dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DoorSpace

variable {X : Type*} [TopologicalSpace X] [DoorSpace X] {a b c : X}

/-- The two singleton tests which govern transpositions. -/
def SameKind (a b : X) : Prop :=
  (IsOpen ({a} : Set X) ↔ IsOpen ({b} : Set X)) ∧
  (IsClosed ({a} : Set X) ↔ IsClosed ({b} : Set X))

omit [DoorSpace X] in
private theorem same_image (e : X ≃ₜ X) (x : X) : SameKind x (e x) := by
  unfold SameKind
  rw [← image_singleton, e.isOpen_image, e.isClosed_image]
  exact ⟨Iff.rfl, Iff.rfl⟩

private theorem nonisolated (ha : ¬ IsOpen ({a} : Set X)) (hb : ¬ IsOpen ({b} : Set X)) :
    SameKind a b :=
  ⟨iff_of_false ha hb, iff_of_true ((out _).resolve_left ha) ((out _).resolve_left hb)⟩

private theorem nonclosed (ha : ¬ IsClosed ({a} : Set X)) (hb : ¬ IsClosed ({b} : Set X)) :
    SameKind a b :=
  ⟨iff_of_true ((out _).resolve_right ha) ((out _).resolve_right hb), iff_of_false ha hb⟩

/-- A transposition preserving the two singleton tests is continuous. -/
theorem continuous_swap [dec : DecidableEq X] (h : SameKind a b) :
    Continuous (Equiv.swap a b) := by
  rw [Subsingleton.elim dec (Classical.typeDecidableEq X)]
  exact DoorSpace.swap h.1 h.2

/-- Interchange two points of the same kind and fix every other point. -/
def interchange [DecidableEq X] (h : SameKind a b) : X ≃ₜ X :=
  ⟨Equiv.swap a b, continuous_swap h, continuous_swap h⟩

/-- A trivial stabilizer forces every homeomorphism to be a transposition
or the identity. In particular the group is abelian. -/
theorem abelian_of_trivial
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    AbelianHomeomorphismGroup X := by
  classical
  obtain ⟨x, hx⟩ := PointStabilizers.exists_injective_eval h
  have inv (e : X ≃ₜ X) : e.symm = e := by
    have he : interchange (same_image e x) = e := hx (Equiv.swap_apply_left _ _)
    have hh : (interchange (same_image e x)).symm = interchange (same_image e x) := by
      apply Homeomorph.ext
      intro z
      exact DFunLike.congr_fun (Equiv.symm_swap _ _) z
    rwa [he] at hh
  constructor
  intro e f
  calc
    e.trans f = (e.trans f).symm := (inv _).symm
    _ = f.symm.trans e.symm := rfl
    _ = f.trans e := by rw [inv, inv]

/-- Two nonisolated points can be exchanged. -/
theorem not_rigid (hd : ¬ DiscreteTopology X) (ha : ¬ AlmostDiscreteSpace X) :
    ¬ RigidSpace X := by
  classical
  intro hr
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hd
  obtain ⟨x, hx⟩ := hd
  apply ha
  refine ⟨x, hx, fun y hy ↦ by_contra fun hy' ↦ hy ?_⟩
  exact (Equiv.swap_apply_left x y).symm.trans
    (DFunLike.congr_fun (hr.out (interchange (nonisolated hx hy'))) x)

private theorem not_three [AbelianHomeomorphismGroup X]
    (h : SameKind a b) (k : SameKind a c) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    False := by
  classical
  have he := DFunLike.congr_fun (AbelianHomeomorphismGroup.out (interchange h) (interchange k)) a
  change Equiv.swap a c (Equiv.swap a b a) = Equiv.swap a b (Equiv.swap a c a) at he
  rw [Equiv.swap_apply_left, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hab.symm hbc,
    Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm] at he
  exact hbc he

/-- In the principal case there is exactly one nonclosed point. -/
private theorem unique_nonclosed (ht : ¬ T1Space X) (ha : ¬ AlmostDiscreteSpace X) :
    ∃ p : X, ¬ IsClosed ({p} : Set X) ∧ ∀ y, y ≠ p → IsClosed ({y} : Set X) := by
  have hd : ¬ DiscreteTopology X := by
    intro h
    exact ht inferInstance
  obtain ⟨p, hp⟩ := principalPresentation hd ha ht
  have hh (y : X) (hy : y ≠ p) : IsClosed ({y} : Set X) :=
    isOpen_compl_iff.mp ((hp _).mpr (Or.inl hy.symm))
  refine ⟨p, fun h ↦ ht ⟨fun y ↦ ?_⟩, hh⟩
  by_cases hy : y = p
  · rwa [hy]
  exact hh y hy

/-- When the space fails T₁, either the unique nonisolated point or
the unique nonclosed point is fixed by every homeomorphism. -/
theorem fixed_point (ht : ¬ T1Space X) : HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  by_cases ha : AlmostDiscreteSpace X
  · obtain ⟨p, hp, hm⟩ := ha.exists_not_isOpen_singleton
    exact ⟨p, by_contra fun hn ↦ hp ((same_image e p).1.mpr (hm _ hn))⟩
  obtain ⟨p, hp, hm⟩ := unique_nonclosed ht ha
  exact ⟨p, by_contra fun hn ↦ hp ((same_image e p).2.mpr (hm _ hn))⟩

/-- Three different minimal predecessors of one point would give
three nonisolated points and therefore noncommuting transpositions. -/
theorem dimension [AbelianHomeomorphismGroup X] : DimAtMostOneSpace X := by
  have : Finite X := finite_of_abelian
  have : T0Space X := t0
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  apply FinitePoset.dimAtMostOneSpace_iff.mpr
  intro x
  by_contra! h
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ :=
    (Set.two_lt_ncard_iff (Set.toFinite _)).mp h
  have hn (u v : X) (hu : u ∈ FinitePoset.minimalBelow x)
      (hv : v ∈ FinitePoset.minimalBelow x) (hne : u ≠ v) : ¬ IsOpen ({u} : Set X) := by
    intro ho
    have hux := (FiniteT0.isOpen_singleton_iff_isMax u).mp ho hu.2
    exact hne (le_antisymm (hu.1 (hv.2.trans hux)) (hv.2.trans hux))
  exact not_three (nonisolated (hn a b ha hb hab) (hn b c hb hc hbc))
    (nonisolated (hn a b ha hb hab) (hn c a hc ha hac.symm)) hab hac hbc

/-- A connected door space on at least four points has noncommuting homeomorphisms. -/
theorem nonabelian_connected [PreconnectedSpace X] (h4 : 4 ≤ Cardinal.mk X) :
    ¬ AbelianHomeomorphismGroup X := by
  intro h
  have : Finite X := finite_of_abelian
  have : Nontrivial X := Cardinal.one_lt_iff_nontrivial.mp
    ((by norm_num : (1 : Cardinal) < 4).trans_le h4)
  have h4' : 4 ≤ Nat.card X := by
    rw [← Nat.cast_card] at h4
    exact_mod_cast h4
  have three (p : X) :
      ∃ a b c : X, a ≠ p ∧ b ≠ p ∧ c ≠ p ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
    have hh := Set.ncard_add_ncard_compl ({p} : Set X)
    rw [Set.ncard_singleton] at hh
    exact (Set.two_lt_ncard_iff (Set.toFinite _)).mp
      (show 2 < ({p}ᶜ : Set X).ncard by omega)
  have single (p : X) (ho : IsOpen ({p} : Set X)) (hc : IsClosed ({p} : Set X)) : False := by
    rcases preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace X) {p}
        ⟨hc, ho⟩ with he | he
    · exact (singleton_nonempty _).ne_empty he
    obtain ⟨q, hq⟩ := exists_ne p
    exact hq (show q ∈ ({p} : Set X) by rw [he]; exact mem_univ _)
  by_cases ha : AlmostDiscreteSpace X
  · obtain ⟨p, _, hp⟩ := ha.exists_not_isOpen_singleton
    obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := three p
    exact not_three (nonclosed (single a (hp _ ha)) (single b (hp _ hb)))
      (nonclosed (single a (hp _ ha)) (single c (hp _ hc))) hab hac hbc
  have ht : ¬ T1Space X := by
    intro ht
    let x := Classical.arbitrary X
    exact single x (isOpen_discrete _) isClosed_singleton
  obtain ⟨p, _, hp⟩ := unique_nonclosed ht ha
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := three p
  have hn (x : X) (hx : x ≠ p) : ¬ IsOpen ({x} : Set X) :=
    fun h ↦ single x h (hp _ hx)
  exact not_three (nonisolated (hn a ha) (hn b hb)) (nonisolated (hn a ha) (hn c hc)) hab hac hbc

/-- The two singleton tests classify the homeomorphism orbits, and each
pair of points of one orbit can be exchanged by a transposition. -/
theorem swap_iff (x y : X) :
    (∃ e : X ≃ₜ X, e x = y ∧ e y = x ∧ ∀ z, z ≠ x → z ≠ y → e z = z) ↔
      ((IsOpen ({x} : Set X) ↔ IsOpen ({y} : Set X)) ∧
        (IsClosed ({x} : Set X) ↔ IsClosed ({y} : Set X))) := by
  classical
  constructor
  · rintro ⟨e, rfl, _⟩
    exact same_image e x
  intro h
  exact ⟨interchange h, Equiv.swap_apply_left _ _, Equiv.swap_apply_right _ _,
    fun _ ↦ Equiv.swap_apply_of_ne_of_ne⟩

end TopologyByExample.DoorSpace
