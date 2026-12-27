/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.LinearAlgebra.Finsupp.LSum
import TopologyByExample.Spaces.PointStar
import Mathlib.Order.Filter.Cofinite

/-!
# Independent summands in singular homology

Suppose each of a family of projections has a homotopy section killed by the
other projections, and only finitely many projections are homotopically nontrivial
on any compact set. Compact support of every singular homology class makes the
direct sum of the homology groups of the targets a summand in positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter CategoryTheory

namespace TopologyByExample

namespace IndependentHomology

variable {ι R : Type*} [CommRing R]

/-- Linear maps with independent sections and finite support on each vector
split off a direct sum. -/
theorem split_finsupp {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N] (r : ι → M →ₗ[R] N) (s : ι → N →ₗ[R] M)
    (hd : ∀ i, LeftInverse (r i) (s i))
    (ho : ∀ i j, i ≠ j → ∀ a, r i (s j a) = 0)
    (hc : ∀ a, ∀ᶠ i in cofinite, r i a = 0) :
    ∃ u : (ι →₀ N) →ₗ[R] M, ∃ v : M →ₗ[R] (ι →₀ N), LeftInverse v u := by
  let u : (ι →₀ N) →ₗ[R] M := Finsupp.lsum R s
  let v : M →ₗ[R] (ι →₀ N) := {
    toFun a := Finsupp.ofSupportFinite (fun i ↦ r i a) (hc a)
    map_add' := fun a b ↦ Finsupp.ext fun i ↦ map_add (r i) a b
    map_smul' := fun c a ↦ Finsupp.ext fun i ↦ map_smul (r i) c a }
  refine ⟨u, v, fun a ↦ ?_⟩
  induction a using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero]
  | add a b ha hb => rw [map_add, map_add, ha, hb]
  | single j a =>
    unfold u
    rw [Finsupp.lsum_single]
    ext i
    change r i (s j a) = Finsupp.single j a i
    by_cases h : i = j
    · subst i
      rw [hd j _, Finsupp.single_eq_same]
    rw [ho i j h, Finsupp.single_eq_of_ne h]

section

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (A : Type) [CommRing A] {n : ℕ}

/-- A nullhomotopic map kills homology in every positive degree. -/
theorem map_zero_of_nullhomotopic {f : C(X, Y)} (h : f.Nullhomotopic) (hn : 1 ≤ n)
    (a : SingularHomology A X n) : singularHomologyMap A f n a = 0 := by
  obtain ⟨y, hy⟩ := h
  let g := ContinuousMap.const X (PUnit.unit : PUnit.{u+1})
  let k := ContinuousMap.const PUnit.{u+1} y
  rw [singularHomologyMap_congr_homotopic A hy,
      show ContinuousMap.const X y = k.comp g from rfl, singularHomologyMap_comp]
  change singularHomologyMap A k n (singularHomologyMap A g n a) = 0
  have := contractible_singularHomology_subsingleton A (X := PUnit.{u+1}) hn
  rw [Subsingleton.elim (singularHomologyMap A g n a) 0, map_zero]

/-- Any family eventually nullhomotopic on compacta kills each fixed
homology class eventually. -/
theorem eventually_map_zero (r : ι → C(X, Y)) {l : Filter ι}
    (h : ∀ K : Set X, IsCompact K → ∀ᶠ i in l, ((r i).restrict K).Nullhomotopic)
    (hn : 1 ≤ n) (a : SingularHomology A X n) :
    ∀ᶠ i in l, singularHomologyMap A (r i) n a = 0 := by
  obtain ⟨K, hk, b, rfl⟩ := compact_support_singularHomology A n a
  filter_upwards [h K hk] with i hi
  let f : C(K, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change (singularHomologyMap A f n ≫ singularHomologyMap A (r i) n) b = 0
  rw [← singularHomologyMap_comp]
  exact map_zero_of_nullhomotopic A hi hn b

/-- For splitting it suffices to know vanishing in the degree being computed. -/
theorem split_of_vanishing {N : Type*} [AddCommGroup N] [Module A N]
    (r : ι → C(X, Y)) (s : ι → C(Y, X))
    (hd : ∀ i, ((r i).comp (s i)).Homotopic (ContinuousMap.id Y))
    (ho : ∀ i j, i ≠ j → ∀ a, singularHomologyMap A ((r i).comp (s j)) n a = 0)
    (hc : ∀ a, ∀ᶠ i in cofinite, singularHomologyMap A (r i) n a = 0)
    (e : SingularHomology A Y n ≃ₗ[A] N) :
    ∃ u : (ι →₀ N) →ₗ[A] SingularHomology A X n,
    ∃ v : SingularHomology A X n →ₗ[A] (ι →₀ N), LeftInverse v u := by
  refine split_finsupp (fun i ↦ e.toLinearMap.comp (singularHomologyMap A (r i) n).hom)
    (fun i ↦ (singularHomologyMap A (s i) n).hom.comp e.symm.toLinearMap) ?_ ?_ ?_
  · intro i a
    change e ((singularHomologyMap A (s i) n ≫ singularHomologyMap A (r i) n) (e.symm a)) = a
    rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic A (hd i),
      singularHomologyMap_id]
    exact e.apply_symm_apply a
  · intro i j hij a
    change e ((singularHomologyMap A (s j) n ≫ singularHomologyMap A (r i) n) (e.symm a)) = 0
    rw [← singularHomologyMap_comp, ho i j hij, map_zero]
  intro a
  filter_upwards [hc a] with i hi
  exact (congrArg e hi).trans (map_zero e)

/-- Split off a direct sum of copies of a chosen model of the homology of the target.
No connectivity, local contractibility or finiteness assumption is needed. -/
theorem split {N : Type*} [AddCommGroup N] [Module A N]
    (r : ι → C(X, Y)) (s : ι → C(Y, X))
    (hd : ∀ i, ((r i).comp (s i)).Homotopic (ContinuousMap.id Y))
    (ho : ∀ i j, i ≠ j → ((r i).comp (s j)).Nullhomotopic)
    (hc : ∀ K : Set X, IsCompact K → ∀ᶠ i in cofinite, ((r i).restrict K).Nullhomotopic)
    (hn : 1 ≤ n) (e : SingularHomology A Y n ≃ₗ[A] N) :
    ∃ u : (ι →₀ N) →ₗ[A] SingularHomology A X n,
    ∃ v : SingularHomology A X n →ₗ[A] (ι →₀ N), LeftInverse v u := by
  exact split_of_vanishing A r s hd (fun i j hij ↦ map_zero_of_nullhomotopic A (ho i j hij) hn)
    (eventually_map_zero A r hc hn) e

variable {Z : Type u} [TopologicalSpace Z]

/-- If one coordinate contracts, the map on homology factors through the other
coordinate. This kills all classes when the other factor has vanishing homology. -/
theorem map_zero_prodMk {f : C(X, Y)} (h : f.Nullhomotopic) (g : C(X, Z))
    (hz : Subsingleton (SingularHomology A Z n)) (a : SingularHomology A X n) :
    singularHomologyMap A (f.prodMk g) n a = 0 := by
  obtain ⟨y, h⟩ := h
  let i : C(Z, Y × Z) := (ContinuousMap.const _ y).prodMk (ContinuousMap.id _)
  rw [singularHomologyMap_congr_homotopic A (h.prodMk (.refl g)),
    show (ContinuousMap.const X y).prodMk g = i.comp g from rfl, singularHomologyMap_comp]
  change singularHomologyMap A i n (singularHomologyMap A g n a) = 0
  rw [hz.elim (singularHomologyMap A g n a) 0, map_zero]

/-- For projections to a product, partial contractions suffice if the
remaining coordinate has no homology in the given degree. -/
theorem split_prod {N : Type*} [AddCommGroup N] [Module A N]
    (r : ι → C(X, Y)) (q : ι → C(X, Z)) (s : ι → C(Y × Z, X))
    (hd : ∀ i, LeftInverse ((r i).prodMk (q i)) (s i))
    (ho : ∀ i j, i ≠ j → ((r i).comp (s j)).Nullhomotopic)
    (hc : ∀ K : Set X, IsCompact K → ∀ᶠ i in cofinite, ((r i).restrict K).Nullhomotopic)
    (hz : Subsingleton (SingularHomology A Z n)) (e : SingularHomology A (Y × Z) n ≃ₗ[A] N) :
    ∃ u : (ι →₀ N) →ₗ[A] SingularHomology A X n,
    ∃ v : SingularHomology A X n →ₗ[A] (ι →₀ N), LeftInverse v u := by
  refine split_of_vanishing A (fun i ↦ (r i).prodMk (q i)) s ?_ ?_ ?_ e
  · intro i
    rw [show ((r i).prodMk (q i)).comp (s i) = ContinuousMap.id _ from ContinuousMap.ext (hd i)]
  · exact fun i j hij ↦ map_zero_prodMk A (ho i j hij) ((q i).comp (s j)) hz
  intro a
  obtain ⟨K, hk, b, rfl⟩ := compact_support_singularHomology A n a
  filter_upwards [hc K hk] with i hi
  let f : C(K, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change (singularHomologyMap A f n ≫ singularHomologyMap A ((r i).prodMk (q i)) n) b = 0
  rw [← singularHomologyMap_comp]
  exact map_zero_prodMk A hi ((q i).restrict K) hz b

end

end IndependentHomology

end TopologyByExample
