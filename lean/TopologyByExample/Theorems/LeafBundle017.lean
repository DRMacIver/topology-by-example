/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin018
public import TopologyByExample.Spaces.SparseTwin027
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExtensionHSpace
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.GoodManifoldPairs
import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.TailCompactness

/-!
# `TopologyByExample.Theorems.LeafBundle017`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FunctionHomeoFixed
section _Consolidated_001

/-!
# Fixed points of homeomorphisms on function spaces

Postcompose by a homeomorphism of the target and evaluate any fixed map at a given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A fixed point of a diagonal homeomorphism gives a fixed point in any coordinate. -/
theorem power_hfpp_reflects {ι : Type*} [Nonempty ι] (h : HomeomorphismFixedPointProperty (ι → X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.out (Homeomorph.piCongrRight fun _ ↦ f)
  let i := Classical.arbitrary ι
  exact ⟨p i, congrFun hp i⟩

namespace PointwiseFunctionSpace

private def post (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) : PointwiseFunctionSpace X Y :=
  ⟨e.toContinuousMap.comp f.toContinuousMap⟩

private theorem continuous_post (e : Y ≃ₜ Y) :
    Continuous (post (X := X) e) :=
  continuous_induced_rng.mpr (continuous_pi fun i ↦
    e.continuous.comp ((continuous_apply i).comp isEmbedding_toFun.continuous))

private theorem undo (e : Y ≃ₜ Y) (f : PointwiseFunctionSpace X Y) :
    post e.symm (post e f) = f :=
  isEmbedding_toFun.injective (funext fun i ↦ e.symm_apply_apply (f.toFun i))

/-- With a nonempty domain, the homeomorphism fixed-point property passes to the codomain. -/
theorem reflectHFPP [Nonempty X]
    (h : HomeomorphismFixedPointProperty (PointwiseFunctionSpace X Y)) :
    HomeomorphismFixedPointProperty Y := by
  refine ⟨fun e ↦ ?_⟩
  let g : PointwiseFunctionSpace X Y ≃ₜ PointwiseFunctionSpace X Y :=
    ⟨⟨post e, post e.symm, undo e, undo e.symm⟩, continuous_post e, continuous_post e.symm⟩
  obtain ⟨p, hp⟩ := h.out g
  let x := Classical.arbitrary X
  exact ⟨p.toFun x, congrArg (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) hp⟩

end PointwiseFunctionSpace

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PowerGroups
section _Consolidated_002

/-!
# Group operations on powers and fixed-point-free translations

Products carry coordinatewise operations. For a single translation to be a homeomorphism
one only needs continuous addition, since the inverse is translation by a fixed element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure induces one on every power. -/
theorem admitsTopologicalGroupStructure_power {ι X : Type*} [TopologicalSpace X]
    (h : AdmitsTopologicalGroupStructure X) : AdmitsTopologicalGroupStructure (ι → X) := by
  obtain ⟨g, hg⟩ := h.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

/-- Boolean cubes carry the coordinatewise group operation. -/
theorem boolPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → Bool) :=
  admitsTopologicalGroupStructure_power PolishSpaces.bool_admitsTopologicalGroupStructure

/-- Powers of the discrete naturals carry compatible group structures. -/
theorem natPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → ℕ) :=
  admitsTopologicalGroupStructure_power PolishSpaces.nat_admitsTopologicalGroupStructure

/-- The Sorgenfrey line admits a fixed-point-free translation. -/
theorem SorgenfreyLine.not_homeomorphismFixedPointProperty :
    ¬ HomeomorphismFixedPointProperty SorgenfreyLine := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (0 : SorgenfreyLine)
  obtain ⟨x, hx⟩ := h.out (Homeomorph.addLeft a)
  exact ha (add_right_cancel ((show a + x = x from hx).trans (zero_add x).symm))

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ChartOrbits
section _Consolidated_003

/-!
# Strong local homogeneity from Euclidean charts

The homeomorphisms fixing the exterior of an open region act with
open orbits in that region. For a ball there is only one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric

namespace TopologyByExample.LocalModels

open CWComplexes

variable {n : ℕ}

local notation "E" => (Fin n → ℝ)

private theorem small_shift {x y : E} {r : ℝ} (hr : 0 < r)
    (hy : y ∈ ball x (r / 2)) :
    ∃ h : E ≃ₜ E, h x = y ∧ ∀ z ∉ ball x r, h z = z := by
  have ha : ‖y - x‖ ≤ r / 2 := by simpa [mem_ball, dist_eq_norm] using
    (show dist y x ≤ r / 2 from (mem_ball.mp hy).le)
  let t := _root_.Homeomorph.addRight (-x)
  let g := euclideanBallShift (y - x) hr ha
  refine ⟨t.trans (g.trans t.symm), ?_, fun z hz ↦ ?_⟩
  · change t.symm (g (t x)) = y
    apply t.symm_apply_eq.mpr
    have he : t x = 0 := by simp [t]
    rw [he, euclideanBallShift_zero]
    simp [t, sub_eq_add_neg]
  · change t.symm (g (t z)) = z
    apply t.symm_apply_eq.mpr
    apply euclideanBallShift_eq_self
    simpa [t, sub_eq_add_neg, dist_eq_norm] using (not_lt.mp (mt mem_ball.mpr hz))

private theorem supported_orbit {U : Set E} (hu : IsOpen U) (hc : IsPreconnected U)
    (a : E) (ha : a ∈ U) (b : E) (hb : b ∈ U) :
    ∃ h : E ≃ₜ E, h a = b ∧ ∀ z ∉ U, h z = z := by
  let V := {x ∈ U | ∃ f : E ≃ₜ E, f a = x ∧ ∀ z ∉ U, f z = z}
  have step (x : E) (hx : x ∈ U) :
      ∃ r > 0, ∀ y ∈ ball x r, y ∈ U ∧ (x ∈ V ↔ y ∈ V) := by
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hu x hx
    refine ⟨r / 2, half_pos hr, fun y hy ↦ ?_⟩
    have hyu := hsub (ball_subset_ball (half_le_self hr.le) hy)
    obtain ⟨g, hg, hg'⟩ := small_shift hr hy
    have hfix (z : E) (hz : z ∉ U) : g z = z := hg' z (mt (@hsub z) hz)
    refine ⟨hyu, ?_, ?_⟩
    · rintro ⟨_, f, hf, hf'⟩
      exact ⟨hyu, f.trans g, by simp [hf, hg], fun z hz ↦ by simp [hf' z hz, hfix z hz]⟩
    · rintro ⟨_, f, hf, hf'⟩
      refine ⟨hx, f.trans g.symm, ?_, fun z hz ↦ ?_⟩
      · simp [hf, ← hg]
      · simp [hf' z hz, g.symm_apply_eq.mpr (hfix z hz).symm]
  have ho : IsOpen V := by
    apply Metric.isOpen_iff.mpr
    intro x hx
    obtain ⟨r, hr, h⟩ := step x hx.1
    exact ⟨r, hr, fun y hy ↦ (h y hy).2.mp hx⟩
  have hw : IsOpen (U \ V) := by
    apply Metric.isOpen_iff.mpr
    intro x hx
    obtain ⟨r, hr, h⟩ := step x hx.1
    exact ⟨r, hr, fun y hy ↦ ⟨(h y hy).1, mt (h y hy).2.mpr hx.2⟩⟩
  have hv : a ∈ V := ⟨ha, _root_.Homeomorph.refl _, rfl, fun _ _ ↦ rfl⟩
  have hs : U ⊆ V ∪ (U \ V) := by grind
  have hd : Disjoint V (U \ V) := disjoint_left.mpr fun _ hx hy ↦ hy.2 hx
  exact (hc.subset_left_of_subset_union ho hw hd hs ⟨a, ha, hv⟩ hb).2

/-- Finite-dimensional Euclidean spaces admit local homeomorphisms moving points
transitively in every open ball and fixing its complement. -/
theorem euclidean_slh (n : ℕ) : StronglyLocallyHomogeneousSpace (Fin n → ℝ) := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp hw x hx
  exact ⟨ball x r, isOpen_ball, mem_ball_self hr, hs,
    supported_orbit isOpen_ball (convex_ball x r).isPreconnected⟩

/-- Regular locally Euclidean spaces are strongly locally homogeneous. -/
theorem slh {X : Type*} [TopologicalSpace X] [RegularSpace X] (h : Variable false X) :
    StronglyLocallyHomogeneousSpace X := by
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  obtain ⟨m, hm⟩ := h.out x
  obtain ⟨e, he⟩ := (show At x (Fin m → ℝ) from hm)
  have := euclidean_slh m
  exact ⟨e.source, e.open_source, he,
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff e.toHomeomorphSourceTarget).mpr
      (HomeoGroups.slh_open e.open_target)⟩

/-- A common chart dimension and an isolated point force all charts to have
dimension zero, even if boundary points are allowed. -/
theorem discrete_of_isolated {X : Type*} [TopologicalSpace X] (h : Fixed true X)
    [hi : HasIsolatedPoint X] : DiscreteTopology X := by
  obtain ⟨n, hn⟩ := h.out
  cases n with
  | zero =>
    rw [discreteTopology_iff_isOpen_singleton]
    intro z
    obtain ⟨e, hz⟩ := (show At z (Fin 0 → ℝ) from hn z)
    have he : e.source = {z} := by
      ext y
      exact ⟨fun hy ↦ e.injOn hy hz (Subsingleton.elim _ _),
        fun hy ↦ (show y = z from hy).symm ▸ hz⟩
    rw [← he]
    exact e.open_source
  | succ m =>
    obtain ⟨x, hx⟩ := hi
    obtain ⟨e, he⟩ := (show At x ((Fin m → ℝ) × Ici (0 : ℝ)) from hn x)
    have ho := isOpenMap_snd _ (e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he))
    rw [image_singleton, image_singleton] at ho
    exact (not_isOpen_singleton _ ho).elim

end TopologyByExample.LocalModels

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.GroupPowerCharts
section _Consolidated_004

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

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.HomogeneousMore
section _Consolidated_005

/-!
# Homogeneous extensions, planes and products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem transitive_of_to_point (p : X)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = p) : HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := h x
  obtain ⟨d, hd⟩ := h y
  exact ⟨e.trans d.symm, d.eq_symm_apply.mpr (hd.trans he.symm) |>.symm⟩

private theorem homogeneous_add {G : Type*} [AddCommGroup G]
    (p : X ≃ G) (hc : ∀ a : G, Continuous fun x ↦ p.symm (p x + a)) :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let e : X ≃ X := p.trans ((Equiv.addRight (p y - p x)).trans p.symm)
  refine ⟨⟨e, hc _, ?_⟩, ?_⟩
  · change Continuous fun z ↦ e.symm z
    simp only [e, Equiv.symm_trans_apply, Equiv.addRight_symm]
    exact hc _
  change p.symm (p x + (p y - p x)) = y
  rw [add_comm, sub_add_cancel, p.symm_apply_apply]

/-- Every translation preserves compact complements. -/
theorem CompactComplement.homogeneous : HomogeneousSpace CompactComplement := by
  apply homogeneous_add toReal
  intro a
  constructor
  intro U hu
  rcases isOpen_iff.mp hu with he | hc
  · simp [he]
  refine isOpen_iff.mpr (.inr ?_)
  convert hc.image (continuous_id.sub (continuous_const (y := a))) using 1
  ext r
  change r + a ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - a = r
  exact ⟨fun hr ↦ ⟨r + a, hr, by ring⟩,
    fun ⟨s, hs, he⟩ ↦ (show r + a = s by linarith) ▸ hs⟩

/-- Translations preserve discs with the prescribed horizontal deletions. -/
theorem DeletedDiscPlane.homogeneous {S : Set ℝ} : HomogeneousSpace (DeletedDiscPlane S) := by
  apply homogeneous_add (show DeletedDiscPlane S ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨r, hr, hs⟩ := isOpen_iff.mp hu (ofPlane (toPlane p + a)) hp
  refine ⟨r, hr, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  apply hs
  exact ⟨z + a, by simpa [nbhd, disc, deleted, add_sub_add_right_eq_sub] using hz, rfl⟩

/-- Translation sends lines to lines. -/
theorem RadialPlane.homogeneous : HomogeneousSpace RadialPlane := by
  apply homogeneous_add (show RadialPlane ≃ ℝ × ℝ from Equiv.refl _)
  intro a
  constructor
  intro U hu
  refine isOpen_iff.mpr fun p v ↦ ?_
  convert isOpen_iff.mp hu (p + a) v using 1
  ext t
  change ofPlane (p + t • v + a) ∈ U ↔ ofPlane (p + a + t • v) ∈ U
  rw [add_right_comm]

open Cardinal in
/-- Group the coordinates into countable blocks and use Hilbert cube homogeneity. -/
theorem ContinuumCube.homogeneous : HomogeneousSpace ContinuumCube := by
  have he : #(unitInterval × ℕ) = #unitInterval := by
    rw [mk_prod, mk_unitInterval, mk_nat, lift_id, lift_id, continuum_mul_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let d : (unitInterval → ℕ → unitInterval) ≃ₜ ContinuumCube :=
    Homeomorph.piCurry.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : unitInterval ↦ unitInterval) e)
  apply (Homeomorph.homogeneousSpace_iff d).mp
  refine ⟨fun x y ↦ ?_⟩
  choose g hg using fun i ↦ PolishSpaces.hilbertCube_homogeneous.out (x i) (y i)
  exact ⟨Homeomorph.piCongrRight g, funext hg⟩

/-- Every transposition preserves a free ultrafilter. -/
theorem UltrafilterTopology.homogeneous {F : Ultrafilter ℕ} (hF : (F : Filter ℕ) ≤ cofinite) :
    HomogeneousSpace (UltrafilterTopology F) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  have hc : Continuous (Equiv.swap x y) := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with hu | he
    · have hh : ({x, y} : Set (UltrafilterTopology F))ᶜ ∈ filter F :=
        Ultrafilter.compl_mem_iff_notMem.mpr (notMem_filter_of_finite hF (by simp))
      refine isOpen_iff.mpr (.inl (mem_of_superset (inter_mem hu hh) ?_))
      rintro z ⟨hz, hne⟩
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hne
      simpa [Equiv.swap_apply_of_ne_of_ne hne.1 hne.2] using hz
    simp [he]
  exact ⟨⟨Equiv.swap x y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

/-- The chosen free ultrafilter gives a homogeneous topology. -/
theorem UltrafilterTopology.homogeneous_hyperfilter :
    HomogeneousSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  homogeneous hyperfilter_le_cofinite

namespace PointedExtension

private theorem transfer {D : Set ℝ} {x : ℝ} {e : ℝ ≃ₜ ℝ}
    (he : ∀ t ≠ x, t ∈ D → e t ∈ D) :
    Continuous (fun z : PointedExtension D ↦
      (toReal.symm (e (toReal z)) : PointedExtension D)) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ tendsto_def.mpr fun V hv ↦ ?_
  obtain ⟨hz, U, hu, hs⟩ := mem_nhds_iff'.mp hv
  apply mem_nhds_iff'.mpr
  let W := e ⁻¹' U ∩ ({x} \ {toReal z})ᶜ
  have hw : W ∈ 𝓝 (toReal z) := by
    have hc : ({x} \ {toReal z} : Set ℝ).Finite := (finite_singleton _).subset sdiff_subset
    exact inter_mem (e.continuous.continuousAt hu) (hc.isClosed.isOpen_compl.mem_nhds (by simp))
  refine ⟨hz, W, hw, fun t ht ↦ ?_⟩
  change toReal t ∈ D ∩ W at ht
  by_cases h : t = z
  · subst t; exact hz
  exact hs (show e (toReal t) ∈ D ∩ U from
    ⟨he _ (fun h' ↦ ht.2.2 ⟨h', fun h'' ↦ h (toReal.injective h'')⟩) ht.1, ht.2.1⟩)

private theorem move_to_zero (x : ℝ) :
    ∃ e : ℝ ≃ₜ ℝ, e x = 0 ∧ ∀ t ≠ x,
      t ∈ range ((↑) : ℚ → ℝ) ↔ e t ∈ range ((↑) : ℚ → ℝ) := by
  let Q := range ((↑) : ℚ → ℝ)
  have hc : Q.Countable := countable_range _
  have hd : Dense Q := Rat.denseRange_cast
  obtain ⟨e, he⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (insert x Q) Q
    (hc.insert x) (hd.mono (subset_insert _ _)) hc hd
  obtain ⟨r, hr⟩ : e x ∈ Q := he ▸ mem_image_of_mem e (mem_insert x Q)
  refine ⟨e.trans (Homeomorph.addRight (-e x)), add_neg_cancel _, fun t ht ↦ ?_⟩
  have hh : e t ∈ Q ↔ t ∈ Q := by
    conv_lhs => rw [← he]
    rw [e.injective.mem_set_image, mem_insert_iff, or_iff_right ht]
  change t ∈ Q ↔ e t + -e x ∈ Q
  rw [← hh, ← hr]
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a - r, by push_cast; rw [ha]; ring⟩
  rintro ⟨a, ha⟩
  exact ⟨a + r, by push_cast; linarith⟩

private theorem homogeneous_of_cut (D : Set ℝ)
    (hD : ∀ t s : ℝ, (t ∈ range ((↑) : ℚ → ℝ) ↔ s ∈ range ((↑) : ℚ → ℝ)) →
      (t ∈ D ↔ s ∈ D)) : HomogeneousSpace (PointedExtension D) := by
  apply transitive_of_to_point (toReal.symm 0)
  intro x
  obtain ⟨e, hx, he⟩ := move_to_zero (toReal x)
  let d : PointedExtension D ≃ PointedExtension D :=
    (toReal (D := D)).trans (e.toEquiv.trans toReal.symm)
  have h : Continuous d := transfer (e := e) (x := toReal x)
    fun t ht ↦ (hD _ _ (he t ht)).mp
  have h' : Continuous d.symm := by
    apply transfer (e := e.symm) (x := e (toReal x))
    intro t ht
    have he' := hD _ _ (he (e.symm t) (fun h ↦ ht (e.symm_apply_eq.mp h)))
    rw [e.apply_symm_apply] at he'
    exact he'.mpr
  exact ⟨⟨d, h, h'⟩, congrArg toReal.symm hx⟩

/-- A Euclidean homeomorphism preserving rationality away from one point suffices. -/
theorem rational_homogeneous : HomogeneousSpace PointedRationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ h

/-- The same Euclidean homeomorphism preserves irrationality away from that point. -/
theorem irrational_homogeneous : HomogeneousSpace PointedIrrationalExtension :=
  homogeneous_of_cut _ fun _ _ h ↦ not_congr h

end PointedExtension

namespace EverywhereDoubledLine

private def shift (a : ℝ) (x : EverywhereDoubledLine) := pt (coord x + a) (toProd x).2

private theorem continuous_shift (a : ℝ) : Continuous (shift a) := by
  apply continuous_iff.mpr
  intro q
  convert (continuous_chart (shift a q)).comp (continuous_id.add (continuous_const (y := a)))
    using 1
  funext t
  change shift a (chart q t) = chart (shift a q) (t + a)
  by_cases h : t = coord q
  · rw [h, chart_coord]
    exact (chart_coord (shift a q)).symm
  rw [chart_of_ne h, chart_of_ne (show t + a ≠ coord (shift a q) from
    fun he ↦ h (add_right_cancel he))]
  rfl

private def translate (a : ℝ) : EverywhereDoubledLine ≃ₜ EverywhereDoubledLine where
  toFun := shift a
  invFun := shift (-a)
  left_inv x := by
    change pt (coord x + a + -a) (toProd x).2 = x
    rw [add_neg_cancel_right, pt_coord]
  right_inv x := by
    change pt (coord x + -a + a) (toProd x).2 = x
    rw [neg_add_cancel_right, pt_coord]
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

private theorem swapContinuous (x y : EverywhereDoubledLine) (h : coord x = coord y)
    [DecidableEq EverywhereDoubledLine] : Continuous (Equiv.swap x y) := by
  have := t1Space
  apply continuous_iff_continuousAt.mpr
  intro z
  have he : coord (Equiv.swap x y z) = coord z := by
    by_cases h₁ : z = x
    · subst z; simpa using h.symm
    by_cases h₂ : z = y
    · subst z; simpa using h
    rw [Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  rw [ContinuousAt, nhds_eq z, tendsto_map'_iff]
  apply (continuous_chart (Equiv.swap x y z) |>.tendsto (coord z) |>.congr' ?_).mono_right
  · rw [← he, chart_coord]
  have hev : ∀ᶠ t in 𝓝 (coord z), t ∉ ({coord x} \ {coord z} : Set ℝ) :=
    ((finite_singleton _).subset sdiff_subset).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [hev] with t ht
  by_cases ht' : t = coord z
  · rw [ht', Function.comp_apply, chart_coord, ← he, chart_coord]
  have htx : t ≠ coord x := fun h' ↦ ht ⟨h', ht'⟩
  rw [Function.comp_apply, chart_of_ne ht', chart_of_ne (he ▸ ht'),
    Equiv.swap_apply_of_ne_of_ne (x := pt t false) (a := x) (b := y)
      (fun h' ↦ htx (congrArg coord h'))
      (fun h' ↦ htx ((congrArg coord h').trans h.symm))]

/-- Translations and interchanges of individual pairs act transitively. -/
theorem homogeneous : HomogeneousSpace EverywhereDoubledLine := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e := translate (coord y - coord x)
  have h : coord (e x) = coord y := by
    change coord x + (coord y - coord x) = _
    abel
  have hc := swapContinuous _ _ h
  exact ⟨e.trans ⟨Equiv.swap (e x) y, hc, hc⟩, Equiv.swap_apply_left _ _⟩

end EverywhereDoubledLine

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.OrderedOrbitCountsPlus
section _Consolidated_006

/-!
# Orbits on the closed long ray of length continuum successor

The points strictly below the top with uncountable left cofinality form a
well-ordered set cofinal below the top. There are no points with uncountable
right coinitiality. Hence every homeomorphism is increasing and fixes each of
the indicated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal Prod.Lex

namespace TopologyByExample.ClosedLongRayCPlus

open ClosedOrdinalCPlus

private theorem large_interval (a : CPlus) :
    ∃ b : CPlus, ¬(Ioo a b).Countable := by
  have ht : #ℝ ≤ #(Ioi a) := by
    rw [mk_real]
    by_contra! h
    apply CPlus.not_card_le_continuum
    rw [← mk_univ, ← Iic_union_Ioi (a := a)]
    exact (mk_union_le _ _).trans ((add_le_add (CPlus.card_Iic_le_continuum a) h.le).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le))
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ht
  let f := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨c, hc⟩ := CPlus.bddAbove_of_card_le_continuum
    ((Cardinal.mk_range_le (f := f)).trans_eq Cardinal.mk_real)
  obtain ⟨b, hb⟩ := exists_gt c
  refine ⟨b, fun h ↦ ?_⟩
  have hs : range f ⊆ Ioo a b := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(e x).property, (hc (mem_range_self _)).trans_lt hb⟩
  have hm := Cardinal.mk_le_aleph0_iff.mpr (h.mono hs).to_subtype
  have hh : #ℝ ≤ #(range f) := Cardinal.mk_le_of_injective
    (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg (fun z : range f ↦ z.val) h))
  rw [Cardinal.mk_real] at hh
  replace hm := hh.trans hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

private theorem large_cofinality (a : CPlus) :
    ∃ b : CPlus, a < b ∧ ∀ S : Set CPlus, S ⊆ Iio b → S.Countable →
      ∃ c < b, ∀ d ∈ S, d < c := by
  let L := {b : CPlus | ¬(Ioo a b).Countable}
  have hL : L.Nonempty := large_interval a
  let b := wellFounded_lt.min L hL
  have hb : ¬(Ioo a b).Countable := wellFounded_lt.min_mem L hL
  have hab : a < b := by
    by_contra! h
    exact hb (by rw [Ioo_eq_empty_of_le h]; exact countable_empty)
  refine ⟨b, hab, fun S hs hc ↦ ?_⟩
  by_contra! h
  have hm : (⋃ d ∈ S, Ioc a d).Countable := by
    apply hc.biUnion
    intro d hd
    have hd' : (Ioo a d).Countable := by
      by_contra hn
      exact wellFounded_lt.not_lt_min L (x := d) hn (hs hd : d < b)
    exact (hd'.insert d).mono fun y hy ↦ hy.2.eq_or_lt.imp_right (fun hl ↦ ⟨hy.1, hl⟩)
  apply hb
  refine hm.mono fun y hy ↦ ?_
  obtain ⟨d, hd, hyd⟩ := h y hy.2
  exact mem_iUnion₂.mpr ⟨d, hd, hy.1, hyd⟩

private def start (a : CPlus) : Space := (toLex (a, icoZero) : LongRayCPlus)

private theorem start_strict : StrictMono start :=
  fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl h))

private def exceptional : Set Space :=
  {x | x < ⊤ ∧ ∀ S : Set Space, S ⊆ Iio x → S.Countable → ∃ y < x, ∀ z ∈ S, z < y}

private theorem exceptional_above (a : CPlus) : ∃ b > a, start b ∈ exceptional := by
  obtain ⟨b, hb, h⟩ := large_cofinality a
  refine ⟨b, hb, WithTop.coe_lt_top _, fun S hs hc ↦ ?_⟩
  let T : Set LongRayCPlus := WithTop.some ⁻¹' S
  let f := fun p : LongRayCPlus ↦ (ofLex p).1
  have ht : f '' T ⊆ Iio b := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨⟨u, v⟩, rfl⟩ := toLex.surjective p
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp (hs hp : _ < start b)) with hl | he
    · exact hl
    exact ((icoZero_le v).not_gt he.2).elim
  obtain ⟨c, hcb, hsc⟩ := h _ ht ((hc.preimage WithTop.coe_injective).image _)
  refine ⟨start c, start_strict hcb, fun z hz ↦ ?_⟩
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp
    (show z ≠ ⊤ from (hs hz : z < start b).ne_top)
  exact WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hsc _ (mem_image_of_mem f hz))))

private theorem exceptional_start {x : Space} (hx : x ∈ exceptional) :
    ∃ a, start a = x := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.1.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  rcases (icoZero_le t).eq_or_lt with rfl | h
  · exact ⟨a, rfl⟩
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_cofinal_Iio t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  obtain ⟨y, hy, hS⟩ := hx.2 (f '' S) (image_subset_iff.mpr fun _ hu ↦ hf (hs hu))
    (hc.image _)
  obtain ⟨q, rfl⟩ := WithTop.ne_top_iff_exists.mp (ne_top_of_lt hy)
  obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
  rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
  · obtain ⟨u, hu, _⟩ := hd _ h
    apply ((hS _ (mem_image_of_mem f hu)).not_ge ?_).elim
    exact WithTop.coe_le_coe.mpr (toLex_le_toLex.mpr (.inl hl))
  obtain ⟨u, hu, hle⟩ := hd _ hv
  exact ((hS _ (mem_image_of_mem f hu)).not_ge (hf.monotone hle)).elim

private theorem right_countable {x : Space} (hx : x < ⊤) :
    ∃ S ⊆ Ioi x, S.Countable ∧ ∀ y > x, ∃ z ∈ S, z ≤ y := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_coinitial_Ioi t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  refine ⟨f '' S, image_subset_iff.mpr (fun _ hu ↦ hf (hs hu)), hc.image _, fun y hy ↦ ?_⟩
  obtain ⟨w, hw⟩ := exists_gt t
  obtain ⟨u, hu, _⟩ := hd _ hw
  cases y using WithTop.recTopCoe with
  | top => exact ⟨_, mem_image_of_mem f hu, le_top⟩
  | coe q =>
    obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
    · refine ⟨_, mem_image_of_mem f hu, WithTop.coe_le_coe.mpr ?_⟩
      exact toLex_le_toLex.mpr (.inl hl)
    obtain ⟨z, hz, hle⟩ := hd _ hv
    exact ⟨_, mem_image_of_mem f hz, hf.monotone hle⟩

private theorem increasing (e : Space ≃ₜ Space) : StrictMono e := by
  refine (e.continuous.strictMono_of_inj e.injective).resolve_right fun he ↦ ?_
  obtain ⟨b, hb, h⟩ := exceptional_above ⊥
  obtain ⟨S, hs, hc, hd⟩ := right_countable (lt_of_lt_of_le (he (start_strict hb)) le_top)
  obtain ⟨y, hy, hS⟩ := h.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_gt.mp (hs hu)) (hc.preimage e.injective)
  obtain ⟨z, hz, hle⟩ := hd _ (he hy)
  have hm : e.symm z ∈ e ⁻¹' S := by simpa using hz
  exact (he (hS _ hm)).not_ge (by simpa using hle)

private theorem maps_exceptional (e : Space ≃ₜ Space) : MapsTo e exceptional exceptional := by
  intro x hx
  have he := increasing e
  refine ⟨(he hx.1).trans_le le_top, fun S hs hc ↦ ?_⟩
  obtain ⟨y, hy, hS⟩ := hx.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_lt.mp (hs hu)) (hc.preimage e.injective)
  refine ⟨e y, he hy, fun z hz ↦ ?_⟩
  simpa using he (hS (e.symm z) (by simpa))

private theorem exceptional_fixed (e : Space ≃ₜ Space) {x : Space} (hx : x ∈ exceptional) :
    e x = x := by
  choose idx hi using fun p : exceptional ↦ exceptional_start p.property
  have hm : StrictMono idx := by
    intro p q hpq
    rw [← start_strict.lt_iff_lt, hi p, hi q]
    exact hpq
  have := hm.wellFoundedLT
  have bound (f : Space ≃ₜ Space) (z : Space) (hz : z ∈ exceptional) : z ≤ f z := by
    let g := fun p : exceptional ↦ (⟨f p, maps_exceptional f p.property⟩ : exceptional)
    have hg : StrictMono g := fun _ _ h ↦ increasing f h
    exact hg.le_apply (x := ⟨z, hz⟩)
  exact le_antisymm (by simpa using bound e.symm (e x) (maps_exceptional e hx)) (bound e x hx)

/-- The unbounded well-ordered family of points with uncountable left
cofinality gives infinitely many singleton orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hr⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hsub : exceptional ⊆ S := by
    intro x hx
    obtain ⟨y, hy, e, rfl⟩ := hr x
    have hh := exceptional_fixed e.symm hx
    rw [e.symm_apply_apply] at hh
    exact hh ▸ hy
  obtain ⟨a, ha⟩ := ((hs.subset hsub).preimage start_strict.injective.injOn).bddAbove
  obtain ⟨b, hb, hb'⟩ := exceptional_above a
  exact hb.not_ge (ha hb')

end TopologyByExample.ClosedLongRayCPlus

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.BroomOrbits
section _Consolidated_007

/-!
# Finite orbit decompositions for the brooms

Parametrize the closed broom by distance along the horizontal axis and
slope. The motion fixes the midpoint and preserves the missing half-open
segment of the infinite broom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint unitInterval

namespace TopologyByExample.HomeoGroups

/-- Inside an open interval, any point can be moved to any other by a
homeomorphism of the line fixing the exterior pointwise. -/
theorem move_in_interval {a b x y : ℝ} (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) :
    ∃ h : ℝ ≃ₜ ℝ, h x = y ∧ ∀ z, z ∉ Ioo a b → h z = z := by
  let J := Ioo a b
  let S := {t ∈ J | ∃ h : ℝ ≃ₜ ℝ, h x = t ∧ ∀ z, z ∉ J → h z = z}
  have hs : x ∈ S := ⟨hx,Homeomorph.refl _,rfl,fun _ _ ↦ rfl⟩
  have hlocal (t) (ht : t ∈ J) : ∃ U, IsOpen U ∧ t ∈ U ∧ U ⊆ J ∧
      ∀ u ∈ U, t ∈ S ↔ u ∈ S := by
    obtain ⟨U,ho,hu,hsu,h⟩ := real_slh.out t _ isOpen_Ioo ht
    refine ⟨U,ho,hu,hsu,fun u hU ↦ ?_⟩
    have hm (v) (hv : v ∈ U) (w) (hw : w ∈ U) (hvs : v ∈ S) : w ∈ S := by
      obtain ⟨f,hf,hf'⟩ := hvs.2
      obtain ⟨g,hg,hg'⟩ := h v hv w hw
      refine ⟨hsu hw,f.trans g,by simp [hf,hg],fun z hz ↦ ?_⟩
      exact (congrArg g (hf' z hz)).trans (hg' z (fun h' ↦ hz (hsu h')))
    exact ⟨hm t hu u hU,hm u hU t hu⟩
  have hso : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,_,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu) fun u hu ↦ (h u hu).mp ht
  have hco : IsOpen (J \ S) := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,hsub,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu)
      fun u hu ↦ ⟨hsub hu,fun hh ↦ ht.2 ((h u hu).mpr hh)⟩
  by_cases h : y ∈ S
  · exact h.2
  obtain ⟨z,_,hz,_,hn⟩ := isPreconnected_Ioo S (J \ S) hso hco
    (fun t ht ↦ (em (t ∈ S)).imp_right (fun h ↦ ⟨ht,h⟩)) ⟨x,hx,hs⟩ ⟨y,hy,hy,h⟩
  exact (hn hz).elim

/-- A finite labelling whose fibres lie in orbits suffices. -/
theorem finite_orbits_of_labels {X A : Type*} [TopologicalSpace X] [Finite A] (c : X → A)
    (h : ∀ x y, c x = c y → ∃ e : X ≃ₜ X, e x = y) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ c q.out) ?_⟩
  intro q r he
  exact q.out_eq.symm.trans ((Quotient.sound (h _ _ he)).trans r.out_eq)

private theorem descend {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (q : X → Y) (hq : IsQuotientMap q) (e : X ≃ₜ X)
    (hf : ∀ x y, q x = q y ↔ q (e x) = q (e y)) :
    ∃ g : Y ≃ₜ Y, ∀ x, g (q x) = q (e x) := by
  choose s hs using hq.surjective
  let F := q ∘ e ∘ s
  let G := q ∘ e.symm ∘ s
  have hF (x) : F (q x) = q (e x) := (hf _ _).mp (hs _)
  have hG (x) : G (q x) = q (e.symm x) := (hf _ _).mpr (by simp [hs])
  have hc : Continuous F := hq.continuous_iff.mpr
    ((hq.continuous.comp e.continuous).congr fun x ↦ (hF x).symm)
  have hd : Continuous G := hq.continuous_iff.mpr
    ((hq.continuous.comp e.symm.continuous).congr fun x ↦ (hG x).symm)
  refine ⟨⟨⟨F,G,?_,?_⟩,hc,hd⟩,hF⟩
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hF,hG,e.symm_apply_apply]
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hG,hF,e.apply_symm_apply]

namespace BroomOrbits

private noncomputable def code (x : I) : Fin 5 :=
  if x.val = 0 then 0 else if x.val < 1/2 then 1 else if x.val = 1/2 then 2
  else if x.val < 1 then 3 else 4

private theorem motion {x y : I} (h : code x = code y) :
    ∃ e : I ≃ₜ I, e x = y ∧ ∀ z, code (e z) = code z := by
  have hx := x.property
  have hy := y.property
  have hcases : x = y ∨ (x.val ∈ Ioo (0 : ℝ) (1/2) ∧ y.val ∈ Ioo 0 (1/2)) ∨
      (x.val ∈ Ioo (1/2 : ℝ) 1 ∧ y.val ∈ Ioo (1/2) 1) := by
    simp only [code] at h
    simp only [Subtype.ext_iff,mem_Ioo]
    split_ifs at h <;> norm_num at h <;> grind
  rcases hcases with rfl|hc
  · exact ⟨Homeomorph.refl _,rfl,fun _ ↦ rfl⟩
  have hm : ∃ J : Set ℝ, x.val ∈ J ∧ y.val ∈ J ∧
      (J = Ioo 0 (1/2) ∨ J = Ioo (1/2) 1) :=
    hc.elim (fun h ↦ ⟨_,h.1,h.2,Or.inl rfl⟩) (fun h ↦ ⟨_,h.1,h.2,Or.inr rfl⟩)
  obtain ⟨J,hxJ,hyJ,hJ⟩ := hm
  obtain ⟨f,hf,hs⟩ : ∃ f : ℝ ≃ₜ ℝ, f x = y.val ∧ ∀ z, z ∉ J → f z = z := by
    rcases hJ with rfl|rfl <;> exact move_in_interval hxJ hyJ
  have hsub : J ⊆ I := by
    rcases hJ with rfl|rfl <;> intro z hz <;> exact ⟨by linarith [hz.1],by linarith [hz.2]⟩
  have hm (z) (hz : z ∈ J) : f z ∈ J := by
    by_contra hn
    exact hn ((f.injective (hs _ hn)).symm ▸ hz)
  have he (z) : z ∈ I ↔ f z ∈ I := by
    by_cases hz : z ∈ J
    · exact iff_of_true (hsub hz) (hsub (hm _ hz))
    rw [hs _ hz]
  refine ⟨f.subtype he,Subtype.ext hf,fun z ↦ ?_⟩
  by_cases hz : z.val ∈ J
  · have hw := hm _ hz
    change (if f z = 0 then 0 else if f z < 1/2 then 1 else if f z = 1/2 then 2
      else if f z < 1 then 3 else 4 : Fin 5) = code z
    unfold code
    rcases hJ with rfl|rfl <;> simp only [mem_Ioo] at hz hw <;> split_ifs <;> grind
  · exact congrArg code (Subtype.ext (hs _ hz))


open Broom

private abbrev D := I × FortSpaces.harmonicSet

private noncomputable def q (p : D) : ClosedInfiniteBroom :=
  ⟨spread (p.1,p.2),closedInfiniteBroom_eq.symm.subset
    ⟨(p.1.val,p.2.val),⟨p.1.property,p.2.property⟩,rfl⟩⟩

private theorem quotient : IsQuotientMap q := by
  have : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  have hc : Continuous q := (continuous_spread.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  refine hc.isClosedMap.isQuotientMap hc ?_
  intro x
  obtain ⟨⟨t,s⟩,⟨ht,hs⟩,he⟩ := closedInfiniteBroom_eq.subset x.property
  exact ⟨(⟨t,ht⟩,⟨s,hs⟩),Subtype.ext he⟩

private theorem code_zero (x : I) : code x = 0 ↔ x.val = 0 := by
  unfold code
  split_ifs <;> simp_all

private theorem fibres (p r : D) :
    q p = q r ↔ p = r ∨ code p.1 = 0 ∧ code r.1 = 0 := by
  rw [code_zero,code_zero]
  constructor
  · intro he
    have ht : p.1.val = r.1.val := congrArg (fun y ↦ y.val.1) he
    have hs : p.1.val * p.2.val = r.1.val * r.2.val := congrArg (fun y ↦ y.val.2) he
    by_cases hz : p.1.val = 0
    · exact Or.inr ⟨hz,ht.symm.trans hz⟩
    rw [← ht] at hs
    exact Or.inl (Prod.ext (Subtype.ext ht) (Subtype.ext (mul_left_cancel₀ hz hs)))
  · rintro (rfl|⟨hp,hr⟩)
    · rfl
    · exact Subtype.ext (by simp [q,spread,hp,hr])

private theorem slope_motion (s t : FortSpaces.harmonicSet) (he : s.val = 0 ↔ t.val = 0) :
    ∃ f : FortSpaces.harmonicSet ≃ₜ FortSpaces.harmonicSet, f s = t ∧
      ∀ z, (f z).val = 0 ↔ z.val = 0 := by
  obtain ⟨e,he0⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have h (z : FortSpaces.harmonicSet) : e.symm z = ∞ ↔ z.val = 0 := by
    rw [e.symm_apply_eq,Subtype.ext_iff,he0]
  obtain ⟨g,hg,hg'⟩ : ∃ g : OnePoint ℕ ≃ₜ OnePoint ℕ, g (e.symm s) = e.symm t ∧ g ∞ = ∞ := by
    have h' := (h s).trans (he.trans (h t).symm)
    generalize e.symm s = x, e.symm t = y at *
    induction x using OnePoint.rec with
    | infty => exact ⟨Homeomorph.refl _, (h'.mp rfl).symm, rfl⟩
    | coe a =>
      induction y using OnePoint.rec with
      | infty => exact (OnePoint.coe_ne_infty a (h'.mpr rfl)).elim
      | coe b =>
        let f := (Equiv.swap a b).toHomeomorphOfContinuousOpen continuous_of_discreteTopology
          (fun _ _ ↦ isOpen_discrete _)
        exact ⟨f.onePointCongr,congrArg (fun k : ℕ ↦ (k : OnePoint ℕ))
          (Equiv.swap_apply_left a b),rfl⟩
  refine ⟨(e.symm.trans g).trans e,by simp [hg],fun z ↦ ?_⟩
  change (e (g (e.symm z))).val = 0 ↔ _
  rw [← h, ← h z, e.symm_apply_apply]
  exact ⟨fun hz ↦ g.injective (hz.trans hg'.symm),fun hz ↦ hz.symm ▸ hg'⟩

private noncomputable def label (x : D) := (code x.1,decide (x.2.val = 0))

private theorem finite_restriction (S : Set ClosedInfiniteBroom)
    (hS : ∀ p r, label p = label r → (q p ∈ S ↔ q r ∈ S)) :
    FinitelyManyOrbitsSpace S := by
  choose s hs using quotient.surjective
  refine finite_orbits_of_labels (fun x : S ↦ label (s x.val)) ?_
  intro x y h
  obtain ⟨f,hf,hfc⟩ := motion (congrArg Prod.fst h :
    code (s x.val).1 = code (s y.val).1)
  obtain ⟨g,hg,hgc⟩ := slope_motion (s x.val).2 (s y.val).2
    (by simpa [label] using congrArg Prod.snd h)
  let F : D ≃ₜ D := f.prodCongr g
  have hl (p) : label p = label (F p) :=
    Prod.ext (hfc _).symm (by simp [label,F,hgc])
  have he (p r) : q p = q r ↔ q (F p) = q (F r) := by
    rw [fibres,fibres,F.injective.eq_iff]
    exact or_congr Iff.rfl (by simp [F,hfc])
  obtain ⟨H,hH⟩ := descend q quotient F he
  have hsub (z) : z ∈ S ↔ H z ∈ S := by
    obtain ⟨p,rfl⟩ := quotient.surjective z
    rw [hH]
    exact hS _ _ (hl p)
  refine ⟨H.subtype hsub,Subtype.ext ?_⟩
  change H x.val = y.val
  have hq : F (s x.val) = s y.val := Prod.ext hf hg
  exact (congrArg H (hs x.val)).symm.trans ((hH _).trans
    ((congrArg q hq).trans (hs y.val)))

private theorem half_code (x : I) : 1/2 < x.val ↔ code x = 3 ∨ code x = 4 := by
  unfold code
  split_ifs <;> norm_num <;> grind

private theorem mem_infinite (p : D) :
    (q p).val ∈ infiniteBroom ↔
      (code p.1 = 3 ∨ code p.1 = 4) ∨ p.2.val ≠ 0 ∨ code p.1 = 0 := by
  rw [← half_code,code_zero,infiniteBroom_eq]
  refine (and_iff_right (q p).property).trans ?_
  change ((1/2 < p.1.val ∨ p.1.val * p.2.val ≠ 0) ∨ p.1.val ≤ 0) ↔ _
  rw [mul_ne_zero_iff,show p.1.val ≤ 0 ↔ p.1.val = 0 from
    ⟨fun h ↦ le_antisymm h p.1.property.1,fun h ↦ h.le⟩]
  tauto

/-- The closed infinite broom has finitely many homeomorphism orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedInfiniteBroom :=
  (Homeomorph.finitelyManyOrbitsSpace_iff (Homeomorph.Set.univ _)).mp
    (finite_restriction univ (by simp))

/-- The infinite broom has finitely many homeomorphism orbits. -/
theorem infinite_finitelyManyOrbits : FinitelyManyOrbitsSpace InfiniteBroom := by
  let S := {x : ClosedInfiniteBroom | x.val ∈ infiniteBroom}
  let e : S ≃ₜ InfiniteBroom :=
    { toFun := fun x ↦ ⟨x.val.val,x.property⟩
      invFun := fun x ↦ ⟨⟨x.val,infiniteBroom_subset x.property⟩,x.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  refine (Homeomorph.finitelyManyOrbitsSpace_iff e).mp (finite_restriction S ?_)
  intro p r h
  simp only [label,Prod.mk.injEq,decide_eq_decide] at h
  simp only [S,mem_ofPred_eq,mem_infinite,h.1,ne_eq,h.2]

end BroomOrbits

end TopologyByExample.HomeoGroups

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.SineOrbits
section _Consolidated_008

/-!
# Finite orbit decompositions on sine curves

Slide points along the graph by reparametrizing compact subarcs. A motion on
the limiting segment extends to the graph by reparametrizing every monotone
half-wave in the same way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Real

namespace TopologyByExample.HomeoGroups.SineOrbits

open SineCurves

private structure Shift where
  e : ℝ ≃ₜ ℝ
  lo : e (-1) = -1
  hi : e 1 = 1
  stop : e (sin 1) = sin 1
  floor : e (-2) = -2

namespace Shift

private def rev (f : Shift) : Shift where
  e := f.e.symm
  lo := f.e.symm_apply_eq.mpr f.lo.symm
  hi := f.e.symm_apply_eq.mpr f.hi.symm
  stop := f.e.symm_apply_eq.mpr f.stop.symm
  floor := f.e.symm_apply_eq.mpr f.floor.symm

private theorem increasing (f : Shift) : StrictMono f.e := by
  refine (f.e.continuous.strictMono_of_inj f.e.injective).resolve_right ?_
  intro h
  have hh := h (show (-1 : ℝ) < 1 by norm_num)
  rw [f.lo,f.hi] at hh
  norm_num at hh

private theorem mem (f : Shift) (t : ℝ) : f.e (sin t) ∈ Icc (-1) 1 :=
  ⟨f.lo ▸ f.increasing.monotone (neg_one_le_sin t),
    f.hi ▸ f.increasing.monotone (sin_le_one t)⟩

private def phase (f : Shift) (t : ℝ) :=
  if 0 ≤ cos t then t - arcsin (sin t) + arcsin (f.e (sin t))
  else t + arcsin (sin t) - arcsin (f.e (sin t))

private theorem fixed (f : Shift) {t : ℝ} (ht : f.e (sin t) = sin t) : f.phase t = t := by
  unfold phase
  rw [ht]
  split <;> ring

private theorem continuous_phase (f : Shift) : Continuous f.phase := by
  unfold phase
  apply Continuous.if_le _ _ continuous_const continuous_cos
  · intro t ht
    have hs : f.e (sin t) = sin t := by
      rcases cos_eq_zero_iff_sin_eq.mp ht.symm with h|h
      · rw [h,f.hi]
      · rw [h,f.lo]
    rw [hs]
    ring
  · fun_prop
  · fun_prop

private theorem trig (f : Shift) (t : ℝ) :
    sin (f.phase t) = f.e (sin t) ∧
    cos (f.phase t) = if 0 ≤ cos t then cos (arcsin (f.e (sin t)))
      else -cos (arcsin (f.e (sin t))) := by
  have h : cos (arcsin (sin t)) = |cos t| := by
    rw [cos_arcsin, ← Real.cos_sq',Real.sqrt_sq_eq_abs]
  have h1 := sin_sq_add_cos_sq t
  have h2 := sin_arcsin' (f.mem t)
  have h3 := sin_arcsin' (sin_mem_Icc t)
  unfold phase
  split_ifs with ht
  · rw [abs_of_nonneg ht] at h
    rw [sin_add,cos_add,sin_sub,cos_sub,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination cos (arcsin (f.e (sin t))) * h1
  · rw [abs_of_neg (lt_of_not_ge ht)] at h
    rw [sin_sub,cos_sub,sin_add,cos_add,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination -cos (arcsin (f.e (sin t))) * h1

private theorem phase_rev (f : Shift) (t : ℝ) : f.rev.phase (f.phase t) = t := by
  have ht : 0 ≤ cos (f.phase t) ↔ 0 ≤ cos t := by
    rw [(f.trig t).2]
    split
    · exact iff_of_true (cos_arcsin_nonneg _) (by assumption)
    next hn =>
      refine iff_of_false ?_ hn
      intro hh
      have he := le_antisymm (neg_nonneg.mp hh) (cos_arcsin_nonneg _)
      have hs := cos_eq_zero_iff_sin_eq.mp he
      rw [sin_arcsin' (f.mem t)] at hs
      apply hn
      apply le_of_eq
      symm
      apply cos_eq_zero_iff_sin_eq.mpr
      exact hs.imp (fun h ↦ f.e.injective (h.trans f.hi.symm))
        (fun h ↦ f.e.injective (h.trans f.lo.symm))
  rw [phase, if_congr ht rfl rfl,(f.trig t).1]
  simp only [rev,Homeomorph.symm_apply_apply]
  unfold phase
  split <;> ring

private theorem phase_mono (f : Shift) : StrictMono f.phase := by
  have h : LeftInverse f.rev.phase f.phase := f.phase_rev
  refine (f.continuous_phase.strictMono_of_inj h.injective).resolve_right ?_
  intro ha
  have hl : 1 < π/2 := by linarith [pi_gt_three]
  have he := ha hl
  rw [f.fixed f.stop, f.fixed (by rw [sin_pi_div_two,f.hi])] at he
  exact (not_lt_of_ge hl.le) he

private def horiz (f : Shift) (x : ℝ) :=
  if x ∈ Ioc (0 : ℝ) 1 then (f.phase x⁻¹)⁻¹ else x

private theorem bound (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    1 ≤ f.phase x⁻¹ :=
  (f.fixed f.stop).symm.le.trans (f.phase_mono.monotone
    (one_le_inv₀ hx.1 |>.mpr hx.2))

private theorem horiz_mem (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    f.horiz x ∈ Ioc (0 : ℝ) 1 := by
  rw [horiz,ite_eq_left hx]
  have h := f.bound hx
  exact ⟨inv_pos.mpr (zero_lt_one.trans_le h),inv_le_one_of_one_le₀ h⟩

private theorem horiz_rev (f : Shift) (x : ℝ) : f.rev.horiz (f.horiz x) = x := by
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · rw [horiz,ite_eq_left (f.horiz_mem hx),horiz,ite_eq_left hx,inv_inv,phase_rev,inv_inv]
  simp only [horiz,hx,↓reduceIte]

private theorem horiz_mono (f : Shift) : StrictMono f.horiz := by
  intro x y hxy
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · rw [horiz,horiz,ite_eq_left hx,ite_eq_left hy]
      exact inv_strictAnti₀ (zero_lt_one.trans_le (f.bound hy))
        (f.phase_mono (inv_strictAnti₀ hx.1 hxy))
    exact (f.horiz_mem hx).2.trans_lt (by
      rw [horiz,ite_eq_right hy]
      exact lt_of_not_ge fun h ↦ hy ⟨hx.1.trans hxy,h⟩)
  · rw [horiz,ite_eq_right hx]
    by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · exact (le_of_not_gt fun h ↦ hx ⟨h,hxy.le.trans hy.2⟩).trans_lt (f.horiz_mem hy).1
    rwa [horiz,ite_eq_right hy]

private def horizontal (f : Shift) : ℝ ≃ₜ ℝ :=
  (show ℝ ≃o ℝ from ⟨⟨f.horiz,f.rev.horiz,f.horiz_rev,f.rev.horiz_rev⟩,
    f.horiz_mono.le_iff_le⟩).toHomeomorph

private theorem hzero (f : Shift) : f.horizontal 0 = 0 := by
  change f.horiz 0 = 0
  simp [horiz]

private theorem hone (f : Shift) : f.horizontal 1 = 1 := by
  change f.horiz 1 = 1
  simp [horiz,f.fixed f.stop]

private def plane (f : Shift) := f.horizontal.prodCongr f.e

private theorem graph_maps (f : Shift) : MapsTo f.plane graph graph := by
  rintro _ ⟨x,hx,rfl⟩
  refine ⟨f.horiz x,f.horiz_mem hx,Prod.ext rfl ?_⟩
  change sin (f.horiz x)⁻¹ = f.e (sin x⁻¹)
  rw [horiz,ite_eq_left hx,inv_inv,(f.trig _).1]


private theorem seg (f : Shift) {a b y : ℝ} (ha : f.e a = a) (hb : f.e b = b)
    (hy : y ∈ Icc a b) : f.e y ∈ Icc a b :=
  ⟨ha.symm.le.trans (f.increasing.monotone hy.1),
    (f.increasing.monotone hy.2).trans hb.le⟩

private theorem closed_maps (f : Shift) : MapsTo f.plane closedSineCurve closedSineCurve := by
  rintro p (hp|⟨hx,hy⟩)
  · exact Or.inl (f.graph_maps hp)
  · exact Or.inr ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.lo f.hi hy⟩

private theorem warsaw_maps (f : Shift) : MapsTo f.plane warsawCircle warsawCircle := by
  rintro p (hp|((⟨hx,hy⟩|⟨hx,hy⟩)|⟨hx,hy⟩))
  · exact Or.inl (f.closed_maps hp)
  · exact Or.inr (Or.inl (Or.inl ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.floor f.hi hy⟩))
  · exact Or.inr (Or.inl (Or.inr ⟨⟨f.hzero.symm.le.trans (f.horiz_mono.monotone hx.1),
      (f.horiz_mono.monotone hx.2).trans f.hone.le⟩,
      (congrArg f.e (show p.2 = -2 from hy)).trans f.floor⟩))
  · exact Or.inr (Or.inr ⟨(congrArg f.horizontal (show p.1 = 1 from hx)).trans f.hone,
      f.seg f.floor f.stop hy⟩)

end Shift

private abbrev Pt := ℝ × ℝ

private def Covers (S A : Set Pt) :=
  (Quotient.mk (homeoOrbitSetoid S) '' (Subtype.val ⁻¹' A : Set S)).Finite

variable {S A B : Set (ℝ × ℝ)}

private theorem Covers.mono (h : Covers S A) (hb : B ⊆ A) : Covers S B :=
  Set.Finite.subset h (image_mono (preimage_mono hb))

private theorem Covers.union (h : Covers S A) (k : Covers S B) : Covers S (A ∪ B) := by
  unfold Covers
  rw [preimage_union,image_union]
  exact Set.Finite.union h k

private theorem Covers.finish (h : Covers S A) (ha : S ⊆ A) : FinitelyManyOrbitsSpace S := by
  have ht : (univ : Set (Quotient (homeoOrbitSetoid S))).Finite := by
    refine Set.Finite.subset h ?_
    intro z _
    exact ⟨z.out,ha z.out.property,z.out_eq⟩
  exact ⟨finite_univ_iff.mp ht⟩

private theorem one_orbit (h : ∀ x y : S, x.val ∈ A → y.val ∈ A → ∃ e : S ≃ₜ S, e x = y) :
    Covers S A := by
  apply Set.Subsingleton.finite
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
  exact Quotient.sound (h x y hx hy)

private theorem point (S : Set Pt) (a : Pt) : Covers S {a} :=
  one_orbit fun x y hx hy ↦ ⟨Homeomorph.refl _,Subtype.ext
    ((show x.val = a from hx).trans (show y.val = a from hy).symm)⟩

private theorem vertical_open (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) {a b : ℝ}
    (hlo : (-1 : ℝ) ∉ Ioo a b) (hhi : (1 : ℝ) ∉ Ioo a b)
    (hstop : sin 1 ∉ Ioo a b) (hfloor : (-2 : ℝ) ∉ Ioo a b) :
    Covers S ({k} ×ˢ Ioo a b) := by
  refine one_orbit fun x y hx hy ↦ ?_
  obtain ⟨e,he,he'⟩ := move_in_interval hx.2 hy.2
  let f : Shift := ⟨e,he' _ hlo,he' _ hhi,he' _ hstop,he' _ hfloor⟩
  have hf (z : Pt) : z ∈ S ↔ f.plane z ∈ S := by
    refine ⟨fun hz ↦ hs f hz, fun hz ↦ ?_⟩
    have hm : f.plane.symm (f.plane z) ∈ S := hs f.rev hz
    rwa [f.plane.symm_apply_apply] at hm
  refine ⟨f.plane.subtype hf,Subtype.ext (Prod.ext ?_ he)⟩
  change f.horizontal x.val.1 = y.val.1
  rw [show x.val.1 = k from hx.1,show y.val.1 = k from hy.1]
  exact hk.elim (fun h ↦ h.symm ▸ f.hzero) (fun h ↦ h.symm ▸ f.hone)

private theorem vertical (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) : Covers S ({k} ×ˢ Icc (-2) 1) := by
  have h1 := neg_one_le_sin 1
  have h2 := sin_le_one 1
  have ha : Covers S ({k} ×ˢ Ioo (-2) (-1)) := vertical_open hs hk
    (by simp) (by simp) (by simp [not_lt.mpr h1]) (by simp)
  have hb : Covers S ({k} ×ˢ Ioo (-1) (sin 1)) := vertical_open hs hk
    (by simp) (by simp [not_lt.mpr h2]) (by simp) (by norm_num)
  have hc : Covers S ({k} ×ˢ Ioo (sin 1) 1) := vertical_open hs hk
    (by simp [not_lt.mpr h1]) (by simp) (by simp) (by intro h; linarith [h.1])
  refine ((((((ha.union hb).union hc).union (point S (k,-2))).union (point S (k,-1))).union
    (point S (k,sin 1))).union (point S (k,1))).mono ?_
  rintro ⟨x,y⟩ ⟨rfl,hy⟩
  simp only [mem_union,mem_prod,mem_singleton_iff,mem_Ioo,Prod.mk.injEq]
  grind


open RelativeOpenEmbedding

private theorem arc {γ : ℝ → ℝ × ℝ} (hc : ContinuousOn γ (Ioo 0 1))
    (hk : ∀ t ∈ Ioo 0 1, (γ t).1 = t) (hS : MapsTo γ (Ioo 0 1) S)
    (ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S)) : Covers S (γ '' Ioo 0 1) := by
  let U : Set S := Subtype.val ⁻¹' (γ '' Ioo 0 1)
  have hγ (z : U) : z.val.val.1 ∈ Ioo (0 : ℝ) 1 ∧ γ z.val.val.1 = z.val.val := by
    obtain ⟨t,ht,he⟩ := (show z.val.val ∈ γ '' Ioo 0 1 from z.property)
    rw [← he,hk t ht]
    exact ⟨ht,rfl⟩
  let e : U ≃ₜ Ioo (0 : ℝ) 1 := {
    toFun := fun z ↦ ⟨_,(hγ z).1⟩
    invFun := fun z ↦ ⟨⟨γ z.val,hS z.property⟩,⟨z.val,z.property,rfl⟩⟩
    left_inv := fun z ↦ Subtype.ext (Subtype.ext (hγ z).2)
    right_inv := fun z ↦ Subtype.ext (hk _ z.property)
    continuous_toFun := by fun_prop
    continuous_invFun := (hc.domRestrict.subtype_mk _).subtype_mk _ }
  refine one_orbit fun x y hx hy ↦ ?_
  let u := e ⟨x,hx⟩
  let v := e ⟨y,hy⟩
  obtain ⟨a,ha,ha'⟩ := exists_between (lt_min u.property.1 v.property.1)
  obtain ⟨b,hb,hb'⟩ := exists_between (max_lt u.property.2 v.property.2)
  obtain ⟨f,hf,hfix⟩ := move_in_interval
    (show u.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_left ..), (le_max_left ..).trans_lt hb⟩)
    (show v.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_right ..), (le_max_right ..).trans_lt hb⟩)
  have hsub : Icc a b ⊆ Ioo 0 1 := fun _ hz ↦ ⟨ha.trans_le hz.1,hz.2.trans_lt hb'⟩
  have hfsub (t : ℝ) : t ∈ Ioo 0 1 ↔ f t ∈ Ioo 0 1 := by
    by_cases ht : t ∈ Ioo a b
    · have hft : f t ∈ Ioo a b := by
        by_contra hn
        exact hn ((f.injective (hfix _ hn)).symm ▸ ht)
      exact iff_of_true (hsub (Ioo_subset_Icc_self ht)) (hsub (Ioo_subset_Icc_self hft))
    rw [hfix _ ht]
  let g := (e.trans (f.subtype hfsub)).trans e.symm
  have hfixU : BoundaryIdentity g := by
    let K := (Subtype.val : U → S) '' (e ⁻¹' ((Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Icc a b))
    have hK : IsCompact K := by
      apply IsCompact.image _ continuous_subtypeVal
      rw [e.isEmbedding.isCompact_iff,e.surjective.image_preimage,
        IsInducing.subtypeVal.isCompact_iff,image_preimage_eq_of_subset (by
          rw [Subtype.range_coe]; exact hsub)]
      exact isCompact_Icc
    intro z hz
    refine ⟨Kᶜ,hK.isClosed.isOpen_compl.mem_nhds (by rintro ⟨w,_,rfl⟩; exact hz w.property),
      fun p hp ↦ ?_⟩
    have hn : (e p).val ∉ Ioo a b := fun h ↦ hp ⟨p,Ioo_subset_Icc_self h,rfl⟩
    exact congrArg Subtype.val (show g p = p from e.symm_apply_eq.mpr (Subtype.ext (hfix _ hn)))
  have he := isOpenEmbedding_extend ho g.isOpenEmbedding hfixU
  have hsur : Surjective (RelativeOpenEmbedding.extend g) := by
    intro z
    by_cases hz : z ∈ U
    · obtain ⟨w,hw⟩ := g.surjective ⟨z,hz⟩
      exact ⟨w.val,(extend_apply_mem g w).trans (congrArg Subtype.val hw)⟩
    exact ⟨z,extend_apply_notMem g hz⟩
  refine ⟨he.toHomeomorphOfSurjective hsur, (extend_apply_mem g ⟨x,hx⟩).trans ?_⟩
  exact congrArg Subtype.val (show g ⟨x,hx⟩ = ⟨y,hy⟩ from e.symm_apply_eq.mpr (Subtype.ext hf))


private theorem horizontal_cases {p : Pt} (hp : p ∈ warsawCircle) (hx : p.1 ∈ Ioo 0 1) :
    p.2 = sin p.1⁻¹ ∨ p.2 = -2 := by
  rw [WarsawCircle.warsawCircle_eq] at hp
  rcases hp with h|((h|h)|h)
  · exact Or.inl (of_mem_graph h).2
  · exact (hx.1.ne' h.1).elim
  · exact Or.inr h.2
  · exact (hx.2.ne h.1).elim

private theorem graph_piece (hsub : SineCurves.graph ⊆ S) (hs : S ⊆ warsawCircle) :
    Covers S SineCurves.graph := by
  let γ := fun x : ℝ ↦ (x,sin x⁻¹)
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) =
        {p : S | p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2
        rw [← h]
        exact ⟨hx,lt_of_lt_of_le (by norm_num) (neg_one_le_sin _)⟩
      rintro ⟨hx,hy⟩
      exact ⟨_,hx,Prod.ext rfl ((horizontal_cases (hs p.property) hx).resolve_right hy.ne').symm⟩
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_const continuous_subtypeVal.snd)
  have h := arc (γ := γ) (continuousOn_graphMap.mono fun _ h ↦ h.1)
    (fun _ _ ↦ rfl) (fun _ h ↦ hsub (mk_mem_graph ⟨h.1,h.2.le⟩)) ho
  refine (h.union (point S (γ 1))).mono ?_
  rintro _ ⟨x,hx,rfl⟩
  rcases hx.2.eq_or_lt with rfl|hl
  · exact Or.inr rfl
  exact Or.inl ⟨x,⟨hx.1,hl⟩,rfl⟩

private theorem bottom_piece : Covers warsawCircle (Icc 0 1 ×ˢ {-2}) := by
  let γ := fun x : ℝ ↦ (x,(-2 : ℝ))
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) =
        {p : WarsawCircle | p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1
        rw [← h]
        exact ⟨hx,by norm_num [γ]⟩
      rintro ⟨hx,hy⟩
      refine ⟨_,hx,Prod.ext rfl ((horizontal_cases p.property hx).resolve_left ?_).symm⟩
      exact fun he' ↦ (neg_one_le_sin _).not_gt (he' ▸ hy)
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_subtypeVal.snd continuous_const)
  have h := arc (γ := γ) (by unfold γ; fun_prop) (fun _ _ ↦ rfl)
    (fun _ h ↦ Or.inr (Or.inl (Or.inr ⟨Ioo_subset_Icc_self h,rfl⟩))) ho
  refine ((h.union (point _ (γ 0))).union (point _ (γ 1))).mono ?_
  rintro ⟨x,y⟩ ⟨hx,rfl⟩
  rcases hx.1.eq_or_lt with rfl|hl
  · exact Or.inl (Or.inr rfl)
  rcases hx.2.eq_or_lt with rfl|hr
  · exact Or.inr rfl
  exact Or.inl (Or.inl ⟨x,⟨hl,hr⟩,rfl⟩)


/-- The open graph, its right endpoint and the origin suffice. -/
theorem sine_finitelyManyOrbits : FinitelyManyOrbitsSpace TopologistsSineCurve := by
  have hs : sineCurve ⊆ warsawCircle := by
    rintro _ (rfl|h)
    · exact Or.inl (Or.inr zero_mem_limitSegment)
    exact Or.inl (Or.inl h)
  have hg := graph_piece (subset_insert _ _) hs
  exact ((point _ (0,0)).union hg).finish (fun _ h ↦ h)

/-- Adding the full limit segment still leaves only finitely many orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedTopologistsSineCurve := by
  have hg := graph_piece (S := closedSineCurve) subset_union_left subset_union_left
  refine (hg.union (vertical Shift.closed_maps (Or.inl rfl))).finish ?_
  rintro p (h|h)
  · exact Or.inl h
  exact Or.inr ⟨h.1,(show (-2 : ℝ) ≤ -1 by norm_num).trans h.2.1,h.2.2⟩

/-- The Warsaw circle has finitely many homeomorphism orbits. -/
theorem warsaw_finitelyManyOrbits : FinitelyManyOrbitsSpace WarsawCircle := by
  have hg := graph_piece (S := warsawCircle) (fun _ h ↦ Or.inl (Or.inl h)) le_rfl
  have hl := vertical Shift.warsaw_maps (Or.inl rfl)
  have hr := vertical Shift.warsaw_maps (Or.inr rfl)
  refine (hg.union ((hl.union bottom_piece).union hr)).finish ?_
  rw [WarsawCircle.warsawCircle_eq]
  rintro p (h|((h|h)|h))
  · exact Or.inl h
  · exact Or.inr (Or.inl (Or.inl h))
  · exact Or.inr (Or.inl (Or.inr h))
  exact Or.inr (Or.inr ⟨h.1,h.2.1,h.2.2.trans (sin_le_one _)⟩)

end TopologyByExample.HomeoGroups.SineOrbits

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.TailActions
section _Consolidated_009

/-!
# Spaces with an ordered tail

The base and the added chain meet at a point comparable in the specialization
preorder to every point of the space. This suffices for contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open scoped unitInterval

private noncomputable def relativeStep (p : X) {f g : C(X, X)} (he : f p = g p)
    (h : ∀ x, f x ⤳ g x) : f.HomotopyRel g {p} := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact {
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun q ↦ h q.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise, he] }

/-- A point comparable with every other point gives a contraction in two stages. -/
noncomputable def pointedContractionOfComparable (p : X) (h : ∀ x, x ⤳ p ∨ p ⤳ x) :
    (ContinuousMap.const X p).HomotopyRel (ContinuousMap.id X) {p} := by
  classical
  let f : X → X := fun x ↦ if x ⤳ p then x else p
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    by_cases hp : p ∈ U
    · have e : f ⁻¹' U = univ := by
        apply eq_univ_of_forall
        intro x
        change (if x ⤳ p then x else p) ∈ U
        split
        · exact specializes_iff_forall_open.mp ‹x ⤳ p› U hu hp
        exact hp
      exact e.symm ▸ isOpen_univ
    have e : f ⁻¹' U = U := by
      ext x
      change (if x ⤳ p then x else p) ∈ U ↔ x ∈ U
      split
      · rfl
      exact iff_of_false hp fun hx ↦ hp (specializes_iff_forall_open.mp
        ((h x).resolve_left ‹¬ x ⤳ p›) U hu hx)
    exact e.symm ▸ hu
  let g : C(X, X) := ⟨f, hf⟩
  have he : g p = p := by simp [g, f]
  have hi : g.HomotopyRel (ContinuousMap.id X) {p} := by
    apply relativeStep p he
    intro x
    change (if x ⤳ p then x else p) ⤳ x
    split
    · exact specializes_rfl
    exact (h x).resolve_left ‹¬ x ⤳ p›
  refine (relativeStep p (f := g) (g := ContinuousMap.const X p) he ?_).symm.trans hi
  intro x
  change (if x ⤳ p then x else p) ⤳ p
  split
  · assumption
  exact specializes_rfl

namespace OpenNatExtension

/-- A natural-number tail gives a contractible extension. -/
private theorem comparable (x : OpenNatExtension X) : x ⤳ inr 0 ∨ inr 0 ⤳ x := by
  rcases x with x | n
  · exact Or.inl (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.2 ⟨0, hx⟩ x)
  exact Or.inr (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.1 n 0 (Nat.zero_le n) hx)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (OpenNatExtension X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (OpenNatExtension X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

/-- Every point lies inside a compact open initial segment. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (OpenNatExtension X) := by
  have hc (n : ℕ) : IsCompact (upTo (B := X) n) := by
    refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show inr n ∈ upTo n from (le_rfl : n ≤ n)))
    refine ⟨{i}, fun x hx ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
    rcases x with x | m
    · exact (hu i).2.2 ⟨n, hi⟩ x
    exact (hu i).2.1 n m hx hi
  constructor
  rintro (x | n)
  · exact ⟨_, hc 0, (isOpen_upTo 0).mem_nhds trivial⟩
  exact ⟨_, hc n, (isOpen_upTo n).mem_nhds (le_rfl : n ≤ n)⟩

end OpenNatExtension

namespace RightOrderOmegaOneTail

/-- The first added ordinal is comparable with every point. -/
private theorem comparable (x : RightOrderOmegaOneTail X) : x ⤳ inr ⊥ ∨ inr ⊥ ⤳ x := by
  rcases x with x | α
  · exact Or.inl (specializes_inl_inr x ⊥)
  exact Or.inr (specializes_inr_inr bot_le)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (RightOrderOmegaOneTail X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (RightOrderOmegaOneTail X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

open Order

private def Previous (x y : RightOrderOmegaOneTail X) : Prop :=
  x ⤳ y ∧ x ≠ y ∧ ∀ z, z ⤳ y → z ≠ y → z ⤳ x

private theorem Previous.map {x y : RightOrderOmegaOneTail X} (h : Previous x y)
    (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X) : Previous (e x) (e y) := by
  refine ⟨h.1.map e.continuous, e.injective.ne h.2.1, fun z hz hn ↦ ?_⟩
  have hs := hz.map e.symm.continuous
  rw [e.symm_apply_apply] at hs
  simpa using (h.2.2 _ hs (fun he ↦ hn (e.symm_apply_eq.mp he))).map e.continuous

private theorem tail_le {α β : OmegaOne} (h : (inr α : RightOrderOmegaOneTail X) ⤳ inr β) :
    α ≤ β :=
  specializes_iff_forall_open.mp h _ (isOpen_upTo β) (le_rfl : β ≤ β)

private theorem tail_of_above {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : inr α ⤳ x) : ∃ β, x = inr β := by
  rcases x with x | β
  · obtain ⟨y, hy⟩ := specializes_iff_forall_open.mp h _
      isOpenEmbedding_inl.isOpen_range ⟨x, rfl⟩
    exact (inl_ne_inr y α hy).elim
  exact ⟨β, rfl⟩

private theorem previous_succ (α : OmegaOne) :
    Previous (inr α : RightOrderOmegaOneTail X) (inr (succ α)) := by
  refine ⟨specializes_inr_inr (le_succ α), fun h ↦ (lt_succ α).ne (inr_injective h), ?_⟩
  rintro (x | β) h hn
  · exact specializes_inl_inr x α
  exact specializes_inr_inr (lt_succ_iff.mp ((tail_le h).lt_of_ne
    (fun he ↦ hn (congrArg inr he))))

private theorem previous_eq {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : Previous x (inr (succ α))) : x = inr α := by
  have hp := previous_succ (X := X) α
  have hs := h.2.2 _ hp.1 hp.2.1
  obtain ⟨β, rfl⟩ := tail_of_above hs
  exact congrArg inr ((tail_le (hp.2.2 _ h.1 h.2.1)).antisymm (tail_le hs))

private theorem no_previous {μ : OmegaOne} (hm : IsSuccLimit μ)
    {x : RightOrderOmegaOneTail X} (h : Previous x (inr μ)) : False := by
  have hs (β : OmegaOne) (hb : β < μ) : inr β ⤳ x :=
    h.2.2 _ (specializes_inr_inr hb.le) (fun he ↦ hb.ne (inr_injective he))
  obtain ⟨β, rfl⟩ := tail_of_above (hs ⊥ hm.bot_lt)
  have hb := (tail_le h.1).lt_of_ne (fun he ↦ h.2.1 (congrArg inr he))
  exact (lt_succ β).not_ge (tail_le (hs _ (hm.succ_lt hb)))

/-- Distinct finite distances above a limit ordinal distinguish infinitely many orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace (RightOrderOmegaOneTail X) := by
  intro h
  obtain ⟨μ, hm, _⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove
    not_bddAbove_univ not_bddAbove_univ
  let a : ℕ → OmegaOne := Nat.rec μ fun _ β ↦ succ β
  have := h.out
  refine @_root_.not_finite ℕ inferInstance ?_
  apply Finite.of_injective (fun n : ℕ ↦
    Quotient.mk (homeoOrbitSetoid (RightOrderOmegaOneTail X)) (inr (a n)))
  intro n m hq
  obtain ⟨e, he⟩ := Quotient.exact hq
  clear hq
  change e (inr (a n)) = inr (a m) at he
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => rfl
    | succ m =>
      have hp := (previous_succ (a m)).map e.symm
      rw [show succ (a m) = a (m + 1) from rfl, ← he, e.symm_apply_apply] at hp
      exact (no_previous hm hp).elim
  | succ n ih =>
    have hp := (previous_succ (a n)).map e
    rw [show succ (a n) = a (n + 1) from rfl, he] at hp
    cases m with
    | zero => exact (no_previous hm hp).elim
    | succ m => exact congrArg Nat.succ (ih (m := m) (previous_eq (α := a m) hp))

end RightOrderOmegaOneTail

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.TailHomeoFixed
section _Consolidated_010

/-!
# Fixed points on a right-order ω₁ tail

Starting at any tail point, choose successive tail points above both the image and the inverse
image in the specialization order. The supremum of this countable set is a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

private noncomputable def height (z : RightOrderOmegaOneTail X) : OmegaOne :=
  match z with
  | Sum.inl _ => ⊥
  | Sum.inr α => α

private lemma specializes_of_height_le {z : RightOrderOmegaOneTail X} {a : OmegaOne}
    (h : height z ≤ a) : z ⤳ inr a := by
  rcases z with x | b
  · exact specializes_inl_inr x a
  · exact specializes_inr_inr h

private lemma tail_of_specializes {a : OmegaOne} {z : RightOrderOmegaOneTail X}
    (h : inr a ⤳ z) : ∃ b : OmegaOne, z = inr b := by
  rcases z with x | b
  · obtain ⟨y, hy⟩ := h.mem_open isOpenEmbedding_inl.isOpen_range (mem_range_self x)
    exact (inl_ne_inr y a hy).elim
  · exact ⟨b, rfl⟩

private lemma le_of_specializes {a b : OmegaOne}
    (h : (inr a : RightOrderOmegaOneTail X) ⤳ inr b) : a ≤ b :=
  h.mem_open (isOpen_upTo b) (le_refl b)

/-- Every self-homeomorphism has fixed points arbitrarily far up the tail. -/
theorem exists_fixed_ge (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X)
    (a : OmegaOne) : ∃ b ≥ a, e (inr b) = inr b := by
  let step : OmegaOne → OmegaOne := fun t ↦ max (height (e (inr t))) (height (e.symm (inr t)))
  let s : ℕ → OmegaOne := fun n ↦ step^[n] a
  let b := sSup (range s)
  have lub : IsLUB (range s) b :=
    isLUB_csSup (range_nonempty s) (OmegaOne.bddAbove_of_countable (countable_range s))
  refine ⟨b, lub.1 (mem_range_self 0), ?_⟩
  have bounds (n : ℕ) : e (inr (s n)) ⤳ inr b ∧ e.symm (inr (s n)) ⤳ inr b := by
    have h : s (n + 1) ≤ b := lub.1 (mem_range_self _)
    have hs : s (n + 1) = step (s n) := Function.iterate_succ_apply' _ _ _
    rw [hs] at h
    exact ⟨specializes_of_height_le (max_le_iff.mp h).1,
      specializes_of_height_le (max_le_iff.mp h).2⟩
  have least (z : RightOrderOmegaOneTail X) (hz : ∀ n, inr (s n) ⤳ z) : inr b ⤳ z := by
    obtain ⟨t, rfl⟩ := tail_of_specializes (hz 0)
    apply specializes_inr_inr
    apply lub.2
    rintro _ ⟨n, rfl⟩
    exact le_of_specializes (hz n)
  have fwd : inr b ⤳ e (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).2.map e.continuous
  have inv : inr b ⤳ e.symm (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).1.map e.symm.continuous
  have rev : e (inr b) ⤳ inr b := by simpa using inv.map e.continuous
  obtain ⟨t, ht⟩ := tail_of_specializes fwd
  rw [ht] at fwd rev ⊢
  exact congrArg inr (le_antisymm (le_of_specializes rev) (le_of_specializes fwd))

/-- Every right-order ω₁ tail extension has the homeomorphism fixed point property. -/
theorem homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (RightOrderOmegaOneTail X) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨b, _, hb⟩ := exists_fixed_ge e ⊥
  exact ⟨inr b, hb⟩

end TopologyByExample.RightOrderOmegaOneTail

end
end _Consolidated_010
