/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactComplementHomology
public import TopologyByExample.Theorems.PunctureMotion
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Piecewise
import TopologyByExample.Theorems.IndependentHomology

/-!
# Detection of singular homology by punctures

To pass from compact complements to arbitrary open sets, cut off an open
set by a ball containing a cycle. Remove the part of the closed ball outside
that open piece. The resulting space is the disjoint union of the piece
and the exterior of the closed ball. The latter can be collapsed to a point
of the original open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric CategoryTheory

namespace TopologyByExample

namespace EuclideanDetection

open LocalModels.Fundamental

universe u

variable {F : Type} [Field F] {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {U K : Set E} {n m : ℕ}

/-- The inclusion of a subset of an open piece of a closed set factors
through the complement of the part of the closed set left over. -/
theorem cutoff {X : Type*} [TopologicalSpace X] {C V W A : Set X} (h : C ⊆ V)
    (ha : V ⊆ A) (hw : V ⊆ W) (ho : IsOpen V) (hc : IsClosed W) (a : A) :
    ∃ e : C ⊆ (W \ V)ᶜ, ∃ f : C(↥((W \ V)ᶜ : Set X), A),
      f.comp (ContinuousMap.inclusion e) = ContinuousMap.inclusion (h.trans ha) := by
  classical
  let B := (W \ V)ᶜ
  have he : C ⊆ B := fun _ hx hx' ↦ hx'.2 (h hx)
  have ht : IsClopen {x : B | x.val ∈ V} := by
    refine ⟨?_, ho.preimage continuous_subtypeVal⟩
    have hi : {x : B | x.val ∈ V} = (Subtype.val : B → X) ⁻¹' W := by
      ext x
      exact ⟨fun h ↦ hw h, fun h ↦ by
        by_contra hh
        exact x.property ⟨h, hh⟩⟩
    rw [hi]
    exact hc.preimage continuous_subtypeVal
  let r (x : B) := if x.val ∈ V then x.val else a.val
  have hr : Continuous r := Continuous.if (fun _ hx ↦ by
    rw [ht.frontier_eq] at hx
    exact hx.elim) continuous_subtypeVal continuous_const
  have hr' (x : B) : r x ∈ A := by
    unfold r
    split
    · exact ha ‹_›
    · exact a.property
  refine ⟨he, ⟨fun x ↦ ⟨r x, hr' x⟩, hr.subtype_mk _⟩, ?_⟩
  ext x
  exact ite_eq_left (h x.property)

private theorem compact_detect (hd : Module.finrank ℝ E = n + 1) (hn : 1 ≤ n) (hm : n ≤ m)
    (hk : IsCompact K) (z : SingularHomology F (Kᶜ : Set E) m)
    (h : n = m → ∀ p ∈ K, ∀ a : (Kᶜ : Set E) ⊆ {p}ᶜ,
      singularHomologyMap F (ContinuousMap.inclusion a) m z = 0) :
    z = 0 := by
  let l : E ≃L[ℝ] (Fin (n + 1) → ℝ) := .ofFinrankEq (by simpa using hd)
  let e := l.toHomeomorph.trans Homeomorph.ulift.{u, 0}.symm
  let D := e '' K
  have hc : IsCompact D := hk.image e.continuous
  let f : (Kᶜ : Set E) ≃ₜ (Dᶜ : Set _) := e.subtype (fun x ↦
    not_congr (e.injective.mem_set_image.symm))
  suffices singularHomologyMap F f.toContinuousMap m z = 0 by
    have he : f.symm.toContinuousMap.comp f.toContinuousMap = ContinuousMap.id _ :=
      ContinuousMap.ext fun x ↦ f.symm_apply_apply x
    have hz := congrArg (singularHomologyMap F f.symm.toContinuousMap m) this
    change (singularHomologyMap F f.toContinuousMap m ≫
      singularHomologyMap F f.symm.toContinuousMap m) z = _ at hz
    rwa [← singularHomologyMap_comp, he, singularHomologyMap_id, map_zero] at hz
  rcases hm.eq_or_lt with rfl | hlt
  · apply euclidean_detection hn hc
    rintro _ ⟨p, hp, rfl⟩ a
    let g : C(({p}ᶜ : Set E), ({e p}ᶜ : Set _)) :=
      ⟨fun x ↦ ⟨e x, fun hx ↦ x.property (e.injective hx)⟩, by fun_prop⟩
    have hs : (Kᶜ : Set E) ⊆ {p}ᶜ := compl_subset_compl.mpr (singleton_subset_iff.mpr hp)
    have hz := congrArg (singularHomologyMap F g n) (h rfl p hp hs)
    change (singularHomologyMap F (ContinuousMap.inclusion hs) n ≫
      singularHomologyMap F g n) z = _ at hz
    rw [← singularHomologyMap_comp, map_zero] at hz
    change (singularHomologyMap F f.toContinuousMap n ≫
      singularHomologyMap F (ContinuousMap.inclusion (compl_subset_compl.mpr a)) n) z = _
    rw [← singularHomologyMap_comp]
    exact hz
  · exact (euclidean_higher F hn hc hlt).elim _ _


/-- For an open set in dimension `n + 1 ≥ 2`, a homology class in
degree at least `n` is zero provided that, in the borderline degree `n`,
it dies on removing any one point outside the set. -/
theorem detect (hd : Module.finrank ℝ E = n + 1) (hn : 1 ≤ n) (hm : n ≤ m)
    (ho : IsOpen U) (z : SingularHomology F U m)
    (h : n = m → ∀ p ∉ U, ∀ a : U ⊆ {p}ᶜ,
      singularHomologyMap F (ContinuousMap.inclusion a) m z = 0) :
    z = 0 := by
  cases isEmpty_or_nonempty U with
  | inl he => exact (isEmpty_singularHomology_subsingleton (X := U) F m).elim _ _
  | inr he =>
    obtain ⟨C, hc, hcu, hl⟩ := supported z
    obtain ⟨w, hw⟩ := hl C hcu (subset_refl _)
    change singularHomologyMap F (ContinuousMap.inclusion hcu) m w = z at hw
    obtain ⟨r, hr, hb⟩ := hc.isBounded.subset_ball_lt 0 0
    let V := U ∩ ball (0 : E) r
    let D := closedBall (0 : E) r \ V
    have hv : IsOpen V := ho.inter isOpen_ball
    have hk : IsCompact D := (isCompact_closedBall _ _).diff hv
    obtain ⟨e, f, hf⟩ := cutoff (subset_inter hcu hb) inter_subset_left
      (inter_subset_right.trans ball_subset_closedBall) hv isClosed_closedBall he.some
    suffices singularHomologyMap F (ContinuousMap.inclusion e) m w = 0 by
      rw [← hw, ← hf, singularHomologyMap_comp, ModuleCat.comp_apply, this, map_zero]
    apply compact_detect hd hn hm hk
    intro heq p hp a
    change (singularHomologyMap F (ContinuousMap.inclusion e) m ≫
      singularHomologyMap F (ContinuousMap.inclusion a) m) w = _
    rw [← singularHomologyMap_comp]
    by_cases hu : p ∈ U
    · have he' : ball (0 : E) r ⊆ {p}ᶜ := fun x hx (hx' : x = p) ↦
        hp.2 ⟨hu, hx' ▸ hx⟩
      have := (convex_ball (0 : E) r).contractibleSpace ⟨0, mem_ball_self hr⟩
      have hz := ((id_nullhomotopic _).comp_left (ContinuousMap.inclusion hb)).comp_right
        (ContinuousMap.inclusion he')
      exact IndependentHomology.map_zero_of_nullhomotopic F hz (hn.trans hm) w
    · have he' : U ⊆ {p}ᶜ := fun x hx (hx' : x = p) ↦ hu (hx' ▸ hx)
      have hz := h heq p hu he'
      rw [← hw] at hz
      change (singularHomologyMap F (ContinuousMap.inclusion hcu) m ≫
        singularHomologyMap F (ContinuousMap.inclusion he') m) w = _ at hz
      rw [← singularHomologyMap_comp] at hz
      exact hz

end EuclideanDetection

/-- Homology of open subsets of finite-dimensional real normed spaces
in dimension at least two vanishes from the ambient dimension up. -/
theorem singularHomology_open_higher (F : Type) [Field F] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {U : Set E}
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U) {m : ℕ} (hm : Module.finrank ℝ E ≤ m) :
    Subsingleton (SingularHomology F U m) := by
  refine subsingleton_of_forall_eq 0 fun z ↦ EuclideanDetection.detect
    (n := Module.finrank ℝ E - 1) (by omega) (by omega) (by omega) ho z ?_
  intro he
  omega

/-- If every component of the complement of an open set in dimension
`d ≥ 2` is unbounded, its homology over a field vanishes from degree `d - 1` up. -/
theorem singularHomology_open_of_unbounded_components (F : Type) [Field F] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {U : Set E}
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U)
    (hu : ∀ p ∉ U, ¬ Bornology.IsBounded (connectedComponentIn Uᶜ p))
    {m : ℕ} (hm : Module.finrank ℝ E ≤ m + 1) :
    Subsingleton (SingularHomology F U m) := by
  refine subsingleton_of_forall_eq 0 fun z ↦ EuclideanDetection.detect
    (n := Module.finrank ℝ E - 1) (by omega) (by omega) (by omega) ho z ?_
  intro _ p hp a
  obtain ⟨C, hc, hcu, hl⟩ := LocalModels.Fundamental.supported z
  obtain ⟨w, hw⟩ := hl C hcu (subset_refl _)
  have hb : ¬ Bornology.IsBounded (connectedComponentIn Cᶜ p) :=
    fun h ↦ hu p hp (h.subset (connectedComponentIn_mono _ (compl_subset_compl.mpr hcu)))
  have hn := nullhomotopic_inclusion_puncture hc (fun h ↦ hp (hcu h)) hb (hcu.trans a)
  rw [← hw]
  change (singularHomologyMap F (ContinuousMap.inclusion hcu) m ≫
    singularHomologyMap F (ContinuousMap.inclusion a) m) w = _
  rw [← singularHomologyMap_comp]
  exact IndependentHomology.map_zero_of_nullhomotopic F hn (by omega) w

end TopologyByExample
