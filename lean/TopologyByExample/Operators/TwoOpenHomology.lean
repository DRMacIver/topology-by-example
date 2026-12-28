/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoOpenSmall
public import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.FiniteHomologyKernel
import TopologyByExample.Theorems.IndependentHomology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.DendriteRecognition

/-!
# Homology after adjoining a pair of isolated points

If the original T₁ space is smaller than the compact partition number,
compact recolouring detects each pseudocircle in first homology. Collapse
any finite list of old points in a cofinite target to kill the associated
classes while keeping an additional one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace CategoryTheory Cardinal

namespace TopologyByExample.TwoOpenPoints

open Pseudocircle CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem spec (x : X) (b : Bool) : tip b ⤳ old x :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 x hx b

/-- Every two points can be joined using the isolated tips. -/
theorem path_connected [Nonempty X] : PathConnectedSpace (TwoOpenPoints X) := by
  have join (x : X) (b) : Joined (old x) (tip b) :=
    ((spec x b).joinedIn (mem_univ _) (mem_univ _)).joined.symm
  obtain ⟨a⟩ := ‹Nonempty X›
  have reach (z : TwoOpenPoints X) : Joined (old a) z := by
    cases z with
    | old u => exact (join _ false).trans (join _ false).symm
    | tip b => exact join a b
  exact ⟨inferInstance, fun x y ↦ (reach x).symm.trans (reach y)⟩

/-- The extension of a nonempty space is path preconnected. -/
theorem pathPreconnected [Nonempty X] : PathPreconnectedSpace (TwoOpenPoints X) :=
  ⟨path_connected.joined⟩

/-- A pseudocircle in the same universe as the extension. -/
def diagram (x y : X) : C(ULift.{u} Pseudocircle, TwoOpenPoints X) :=
  (corners x y).comp Homeomorph.ulift.toContinuousMap

variable [T1Space X]

/-- A pseudocircle on any distinct original points injects on homology
if the original space is smaller than the compact partition number. -/
theorem corners_injective (h : #X < lift.{u} compactPartitionNumber) {x y : X} (hn : x ≠ y)
    (R : Type) [CommRing R] (n : ℕ) :
    Function.Injective (singularHomologyMap R (diagram x y) n) := by
  rw [injective_iff_map_eq_zero]
  intro v hv
  obtain ⟨A, B, tA, tB, -, -, hA, hB, -, hm, i, j, r, w, hr, hw, hz⟩ :=
    finite_homology_diagram (diagram x y) n v
  let := metrizableSpaceMetric B
  have hp : PartitionTest X B := by
    intro C hc F hf hd ho D hD hk
    have : CompactSpace C := isCompact_iff_compactSpace.mp hc.isCompact
    have : PolishSpace C := hc.polishSpace
    exact SmallPartitions.subsingleton_of_lt h hf hd ho hD hk
  obtain ⟨k, hk⟩ := recolour_of_partitionTest hp j.continuous hn
  have he : (Homeomorph.ulift.symm.toContinuousMap.comp k).comp r = i :=
    ContinuousMap.ext fun a ↦ ULift.ext <|
      hk _ (i a).down (congrArg (fun g : C(A, TwoOpenPoints X) ↦ g a) hr)
  rw [← hw, ← he, singularHomologyMap_comp, ConcreteCategory.comp_apply, hz.mp hv, map_zero]

private def changeOld {Y : Type u} [TopologicalSpace Y] (g : C(X, Y)) :
    C(TwoOpenPoints X, TwoOpenPoints Y) where
  toFun
    | old x => old (g x)
    | tip b => tip b
  continuous_toFun := continuous_def.mpr fun _ hu ↦
    ⟨hu.1.preimage g.continuous, fun x hx b ↦ hu.2 (g x) hx b⟩

omit [T1Space X] in
private theorem change_corners {Y : Type u} [TopologicalSpace Y] (g : C(X, Y)) (x y : X) :
    (changeOld g).comp (diagram x y) = diagram (g x) (g y) := by
  ext p
  rcases p with ⟨p⟩
  cases p <;> rfl

private theorem merge [Infinite X] (S : Set X) (hf : S.Finite) (x : X) :
    ∃ g : C(X, _root_.CofiniteTopology X), (∀ y ∈ S, g y = g x) ∧
      ∃ y, g x ≠ g y := by
  classical
  let e := _root_.CofiniteTopology.of (X := X)
  let g (y : X) := if y ∈ S then e x else e y
  have hg : Continuous g := by
    refine CofiniteTopology.continuous_of_isClosed_preimage_singleton fun y ↦
      ((hf.insert (e.symm y)).subset ?_).isClosed
    intro z hz
    by_cases h : z ∈ S
    · exact mem_insert_of_mem _ h
    have he : e z = y := by simpa [g, h] using (show g z = y from hz)
    exact mem_insert_iff.mpr (.inl (e.eq_symm_apply.mpr he))
  have hx : g x = e x := by simp [g]
  refine ⟨⟨g, hg⟩, fun y hy ↦ ?_, ?_⟩
  · exact (show g y = e x by simp [g, hy]).trans hx.symm
  obtain ⟨y, hy⟩ := (hf.insert x).exists_notMem
  simp only [mem_insert_iff, not_or] at hy
  exact ⟨y, fun he ↦ hy.1 (e.injective ((show g y = e y by simp [g, hy.2]).symm.trans
    ((show g x = g y from he).symm.trans hx)))⟩

omit [T1Space X] in
private theorem repeated_null (x : X) : (diagram x x).Nullhomotopic := by
  refine ⟨old x, SpecializationContractions.homotopic_of_specializes fun z ↦ ?_⟩
  rcases z with ⟨z⟩
  cases z
  · exact specializes_rfl
  · exact specializes_rfl
  · exact spec x false
  · exact spec x true

/-- For infinite inputs below the compact partition number the first
homology group cannot be finitely generated. -/
theorem not_fg_first [Infinite X] (h : #X < lift.{u} compactPartitionNumber) :
    ¬ Module.Finite ℤ (SingularHomology ℤ (TwoOpenPoints X) 1) := by
  intro _
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨e⟩ := Pseudocircle.h1 ℤ
  let e := (Homeomorph.singularHomologyEquiv ℤ Homeomorph.ulift.{u} 1).trans e
  let w := e.symm 1
  let v (y : X) := singularHomologyMap ℤ (diagram x y) 1 w
  obtain ⟨F, hs, he⟩ := (Submodule.fg_span_iff_fg_span_finset_subset (R := ℤ) (range v)).mp
    (IsNoetherian.noetherian _)
  choose a ha using fun c : F ↦ hs c.property
  obtain ⟨g, hg, y, hy⟩ := merge (range a) (finite_range _) x
  let φ := (singularHomologyMap ℤ (changeOld g) 1).hom
  have hk : Submodule.span ℤ (range v) ≤ LinearMap.ker φ := by
    rw [he, Submodule.span_le]
    intro c hc
    rw [← show v (a ⟨c, hc⟩) = c from ha ⟨c, hc⟩]
    change (singularHomologyMap ℤ (diagram x _) 1 ≫ singularHomologyMap ℤ (changeOld g) 1) w = 0
    rw [← singularHomologyMap_comp, change_corners, hg _ (mem_range_self _)]
    exact IndependentHomology.map_zero_of_nullhomotopic ℤ (repeated_null _) le_rfl w
  have hz : (singularHomologyMap ℤ (diagram x y) 1 ≫ singularHomologyMap ℤ (changeOld g) 1)
      w = 0 := hk (Submodule.subset_span (mem_range_self y))
  rw [← singularHomologyMap_comp, change_corners] at hz
  have he' := (mk_congr (_root_.CofiniteTopology.of (X := X))).symm.trans_lt h
  have hw := corners_injective he' hy ℤ 1 (hz.trans (map_zero _).symm)
  exact one_ne_zero (e.symm.injective (hw.trans (map_zero e.symm).symm))

/-- Both the total homology and the fundamental group fail finite
generation under the same bound. -/
theorem not_fg [Infinite X] (h : #X < lift.{u} compactPartitionNumber) :
    ¬ FinitelyGeneratedHomologySpace (TwoOpenPoints X) ∧
      ¬ FinitelyGeneratedFundamentalGroupSpace (TwoOpenPoints X) := by
  have := path_connected (X := X)
  exact ⟨fun hh ↦ not_fg_first h (hh.fg 1),
    fun _ ↦ not_fg_first h PolishSpaces.fg_first_of_fg_pi⟩

/-- The countably infinite case. -/
theorem not_fg_countable (h : #X = ℵ₀) :
    ¬ FinitelyGeneratedHomologySpace (TwoOpenPoints X) ∧
      ¬ FinitelyGeneratedFundamentalGroupSpace (TwoOpenPoints X) := by
  have : Infinite X := infinite_iff.mpr h.ge
  apply not_fg
  rw [h]
  have hl := aleph0_lt_aleph_one.trans_le (aleph_one_le_boundingNumber.trans
    (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber))
  simpa using lift_lt.{0, u}.mpr hl

/-- The case of ℵ₁ in the absence of an interval partition of this size. -/
theorem not_fg_one (hn : ¬ IntervalAlephOnePartition) (h : #X = ℵ₁) :
    ¬ FinitelyGeneratedHomologySpace (TwoOpenPoints X) ∧
      ¬ FinitelyGeneratedFundamentalGroupSpace (TwoOpenPoints X) := by
  have : Infinite X := infinite_iff.mpr (aleph0_lt_aleph_one.le.trans_eq h.symm)
  apply not_fg
  rw [h]
  have hl := lt_of_le_of_ne (aleph_one_le_boundingNumber.trans
    (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber))
    (fun e ↦ hn (compactPartitionNumber_eq_aleph_one_iff.mp e.symm))
  simpa using lift_lt.{0, u}.mpr hl

/-- Under Martin's axiom for σ-centred posets, the argument works below the continuum. -/
theorem not_fg_ma (hma : SetTheory.MartinsAxiomSigmaCentredFull)
    (h : #X < 𝔠) (hf : ¬ Finite X) :
    ¬ FinitelyGeneratedHomologySpace (TwoOpenPoints X) ∧
      ¬ FinitelyGeneratedFundamentalGroupSpace (TwoOpenPoints X) := by
  have : Infinite X := not_finite_iff_infinite.mp hf
  exact not_fg (by simpa [compactPartitionNumber_eq_continuum_of_ma hma] using h)

end TopologyByExample.TwoOpenPoints
