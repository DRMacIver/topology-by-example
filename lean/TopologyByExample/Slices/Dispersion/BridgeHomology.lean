/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeCollars
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Integral homology of bridges

The two enlarged arms are homotopy equivalent to the original factors and meet
in a contractible open interval. Mayer–Vietoris therefore gives a surjection from
the sum of the two homologies in every degree and an isomorphism in positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open ContinuousMap Function CategoryTheory

/-- Include the left factor in the bridge. -/
def includeLeft (a : X) (b : Y) : C(X, Space a b) :=
  ⟨fun x ↦ inl (inl x), WedgeAt.continuous_inl.comp WedgeAt.continuous_inl⟩

/-- Include the right factor in the bridge. -/
def includeRight (a : X) (b : Y) : C(Y, Space a b) :=
  ⟨fun y ↦ inr (inl y), WedgeAt.continuous_inr.comp WedgeAt.continuous_inl⟩

/-- Collapse the interval and the right factor to the left attachment point. -/
def projectLeft (a : X) (b : Y) : C(Space a b, X) :=
  ⟨fun z ↦ retractLeft (retractLeft z), continuous_retractLeft.comp continuous_retractLeft⟩

/-- Collapse the interval and the left factor to the right attachment point. -/
def projectRight (a : X) (b : Y) : C(Space a b, Y) :=
  ⟨fun z ↦ retractLeft (retractRight z), continuous_retractLeft.comp continuous_retractRight⟩

/-- The left factor sits as a closed subspace. -/
theorem closed_left (a : X) (hb : IsClosed ({b} : Set Y)) :
    IsClosedEmbedding (includeLeft a b) :=
  (isClosedEmbedding_inl (x₀ := tip a) (closed_tip hb)).comp
    (isClosedEmbedding_inl (x₀ := a) (y₀ := (0 : I)) isClosed_singleton)

/-- The right factor sits as a closed subspace. -/
theorem closed_right (ha : IsClosed ({a} : Set X)) (b : Y) :
    IsClosedEmbedding (includeRight a b) :=
  (isClosedEmbedding_inr (y₀ := tip b) (closed_tip ha)).comp
    (isClosedEmbedding_inl (x₀ := b) (y₀ := (0 : I)) isClosed_singleton)

/-- The projection to the left factor is a retraction. -/
theorem left_inverse (a : X) (b : Y) : LeftInverse (projectLeft a b) (includeLeft a b) :=
  fun x ↦ by simp [projectLeft, includeLeft]

/-- The projection to the right factor is a retraction. -/
theorem right_inverse (a : X) (b : Y) : LeftInverse (projectRight a b) (includeRight a b) :=
  fun y ↦ by simp [projectRight, includeRight]

/-- Fundamental-group torsion in either factor survives passage to the bridge. -/
theorem torsionFree_of_bridge (a : X) (b : Y) [TorsionFreeFundamentalGroupSpace (Space a b)] :
    TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y :=
  ⟨torsionFreeFundamentalGroupSpace_of_retract _ _ (left_inverse a b),
    torsionFreeFundamentalGroupSpace_of_retract _ _ (right_inverse a b)⟩

universe u

section Homology

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]

private theorem mv_surj {U V : Set A} (hU : IsOpen U) (hV : IsOpen V)
    (hc : U ∪ V = univ) [ContractibleSpace (U ∩ V : Set A)] (n : ℕ) :
    Surjective (mayerVietorisOut ℤ U V n) := by
  cases n with
  | zero => exact mayerVietoris_surjective_zero ℤ hU hV hc
  | succ n =>
    intro z
    apply (mayerVietoris_exact_right ℤ hU hV hc n z).mp
    cases n with
    | succ n =>
      have : Subsingleton (SingularHomology ℤ (U ∩ V : Set A) (n + 1)) :=
        contractible_singularHomology_subsingleton ℤ (by omega)
      exact Subsingleton.elim _ _
    | zero =>
      have h : mayerVietorisIn ℤ U V 0 (mayerVietorisBoundary ℤ hU hV hc 0 z) = 0 :=
        (mayerVietoris_exact_left ℤ hU hV hc 0 _).mpr ⟨z, rfl⟩
      have he := congrArg Prod.fst h
      simp only [mayerVietorisIn_apply, Prod.fst_zero] at he
      have ht := congrArg (singularHomologyZeroAug ℤ (U : Set A)) he
      rw [singularHomologyZeroAug_naturality, map_zero] at ht
      apply (pathConnectedSingularHomologyZeroEquiv ℤ).injective
      rw [map_zero]
      exact ht

private theorem mv_inj {U V : Set A} (hU : IsOpen U) (hV : IsOpen V)
    (hc : U ∪ V = univ) [ContractibleSpace (U ∩ V : Set A)] {n : ℕ} (hn : 1 ≤ n) :
    Injective (mayerVietorisOut ℤ U V n) := by
  have : Subsingleton (SingularHomology ℤ (U ∩ V : Set A) n) :=
    contractible_singularHomology_subsingleton ℤ hn
  refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_
  obtain ⟨y, rfl⟩ := (mayerVietoris_exact_mid ℤ hU hV hc n x).mp hx
  rw [Subsingleton.elim y 0, map_zero]

attribute [local instance high] Prod.instModule

private def factorEquiv (a : A) (b : B) (n : ℕ) :=
  (homotopyEquivSingularHomologyEquiv ℤ (leftEquiv a b) n).symm.prodCongr
    (homotopyEquivSingularHomologyEquiv ℤ (rightEquiv a b) n).symm

/-- The map from the sum of the two factor homologies to bridge homology. -/
def assembly (a : A) (b : B) (n : ℕ) :
    SingularHomology ℤ A n × SingularHomology ℤ B n →ₗ[ℤ]
      SingularHomology ℤ (Space a b) n :=
  (mayerVietorisOut ℤ (leftOpen a b) (rightOpen a b) n).comp (factorEquiv a b n).toLinearMap

/-- Every homology class of the bridge comes from classes on the factors. -/
theorem assembly_surjective (a : A) (b : B) (n : ℕ) : Surjective (assembly a b n) := by
  have := overlap_contractible a b
  exact (mv_surj (open_left a b) (open_right a b) (open_cover a b) n).comp
    (factorEquiv a b n).surjective

/-- In every positive degree the two factors give a direct sum decomposition. -/
theorem assembly_injective (a : A) (b : B) {n : ℕ} (hn : 1 ≤ n) :
    Injective (assembly a b n) := by
  have := overlap_contractible a b
  exact (mv_inj (open_left a b) (open_right a b) (open_cover a b) hn).comp
    (factorEquiv a b n).injective


private theorem retract_surj (i : C(A, B)) (r : C(B, A)) (h : LeftInverse r i) (n : ℕ) :
    Surjective (singularHomologyMap ℤ r n).hom := by
  intro x
  refine ⟨singularHomologyMap ℤ i n x, ?_⟩
  have he : r.comp i = ContinuousMap.id A := ContinuousMap.ext h
  change (singularHomologyMap ℤ i n ≫ singularHomologyMap ℤ r n) x = x
  rw [← singularHomologyMap_comp, he, singularHomologyMap_id]
  rfl

private theorem retract_fg (i : C(A, B)) (r : C(B, A)) (h : LeftInverse r i)
    (hf : FinitelyGeneratedHomologySpace B) : FinitelyGeneratedHomologySpace A := by
  obtain ⟨N, hN⟩ := hf.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (retract_surj i r h n).subsingleton
  · have := hf.fg n
    exact Module.Finite.of_surjective _ (retract_surj i r h n)

/-- The bridge has trivial integral first homology iff both factors do. -/
theorem trivialFirstHomology_iff (a : A) (b : B) :
    TrivialFirstHomologySpace (Space a b) ↔
      TrivialFirstHomologySpace A ∧ TrivialFirstHomologySpace B := by
  constructor
  · intro h
    have := h.out
    exact ⟨⟨(retract_surj _ _ (left_inverse a b) 1).subsingleton⟩,
      ⟨(retract_surj _ _ (right_inverse a b) 1).subsingleton⟩⟩
  rintro ⟨hl, hr⟩
  have := hl.out
  have := hr.out
  exact ⟨(assembly_surjective a b 1).subsingleton⟩

/-- The bridge has finitely generated total homology iff both factors do. -/
theorem finitelyGeneratedHomology_iff (a : A) (b : B) :
    FinitelyGeneratedHomologySpace (Space a b) ↔
      FinitelyGeneratedHomologySpace A ∧ FinitelyGeneratedHomologySpace B := by
  constructor
  · exact fun h ↦ ⟨retract_fg _ _ (left_inverse a b) h, retract_fg _ _ (right_inverse a b) h⟩
  rintro ⟨hl, hr⟩
  obtain ⟨L, hL⟩ := hl.bounded
  obtain ⟨R, hR⟩ := hr.bounded
  refine ⟨⟨max L R, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hL n ((le_max_left _ _).trans hn)
    have := hR n ((le_max_right _ _).trans hn)
    exact (assembly_surjective a b n).subsingleton
  · have := hl.fg n
    have := hr.fg n
    exact Module.Finite.of_surjective (assembly a b n) (assembly_surjective a b n)

end Homology

end TopologyByExample.PilotBridge
