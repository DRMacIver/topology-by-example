/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle03
import all TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle11
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle03
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle04`

Consolidated from 31 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ArcExampleCoverage
section _Consolidated_001

/-!
# Further examples of injective paths

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open Cardinal hiding univ
namespace TopologyByExample
namespace ArcExampleCoverage

/-- Every cofinite subset of a cofinite space of at least continuum size is arc connected. -/
theorem cofinite_subspace {X : Type*} (hX : 𝔠 ≤ #X)
    {U : Set (_root_.CofiniteTopology X)} (hU : Uᶜ.Finite) : InjectivelyPathConnectedSpace U := by
  classical
  refine ⟨fun x y hxy => ?_⟩
  have hxy' : (x : _root_.CofiniteTopology X) ≠ y := fun h => hxy (Subtype.ext h)
  have hc : 𝔠 ≤ #(_root_.CofiniteTopology X) :=
    hX.trans (mk_congr (_root_.CofiniteTopology.of (X := X))).le
  let : Infinite (_root_.CofiniteTopology X) := infinite_iff.mpr (aleph0_le_continuum.trans hc)
  let G : Set (_root_.CofiniteTopology X) :=
    Uᶜ ∪ {(x : _root_.CofiniteTopology X), (y : _root_.CofiniteTopology X)}
  have hG : G.Finite := hU.union (toFinite _)
  have hcard : #(Gᶜ : Set (_root_.CofiniteTopology X)) = #(_root_.CofiniteTopology X) :=
    mk_compl_of_infinite G (hG.lt_aleph0.trans_le (aleph0_le_continuum.trans hc))
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ (Gᶜ : Set (_root_.CofiniteTopology X))) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum, hcard, lift_uzero]
    exact hc
  have he (t : unitInterval) : (e t : _root_.CofiniteTopology X) ∈ U ∧
      (e t : _root_.CofiniteTopology X) ≠ x ∧ (e t : _root_.CofiniteTopology X) ≠ y := by
    have ht := (e t).property
    simpa only [G, mem_compl_iff, mem_union, mem_insert_iff, mem_singleton_iff,
      not_or, not_not] using ht
  let g : unitInterval → _root_.CofiniteTopology X :=
    fun t => if t = 0 then x else if t = 1 then y else e t
  have hg : Function.Injective g := by
    intro a b hab
    simp only [g] at hab
    split_ifs at hab <;> grind [e.injective, Subtype.val_injective]
  have hgu (t : unitInterval) : g t ∈ U := by
    simp only [g]
    split_ifs
    exacts [x.property, y.property, (he t).1]
  let p : Path x y :=
    { toFun := fun t => ⟨g t, hgu t⟩
      continuous_toFun := (CofiniteTopology.continuous_of_injective hg).subtype_mk hgu
      source' := Subtype.ext (by simp [g])
      target' := Subtype.ext (by simp [g]) }
  exact ⟨p, fun a b hab => hg (congrArg Subtype.val hab)⟩

/-- Cofinite spaces of at least continuum size are arc connected. -/
theorem cofinite_arc {X : Type*} (hX : 𝔠 ≤ #X) : InjectivelyPathConnectedSpace
    (_root_.CofiniteTopology X) := by
  have : InjectivelyPathConnectedSpace (univ : Set (_root_.CofiniteTopology X)) :=
    cofinite_subspace hX (by simp)
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp this

/-- Cofinite spaces of at least continuum size are locally arc connected. -/
theorem cofinite_local {X : Type*} (hX : 𝔠 ≤ #X) :
    LocallyInjectivelyPathConnectedSpace (_root_.CofiniteTopology X) := by
  refine ⟨fun x U hU hx => ⟨U, hU, hx, Subset.rfl, ?_⟩⟩
  exact cofinite_subspace hX (_root_.CofiniteTopology.isOpen_iff.mp hU ⟨x, hx⟩)

/-- The compact-complement real line is arc connected. -/
theorem compactComplement_arc : InjectivelyPathConnectedSpace CompactComplement := by
  let : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_of_continuous_bijective CompactComplement.continuous_ofReal
    CompactComplement.toReal.symm.injective CompactComplement.ofReal_surjective

/-- The indiscrete real line is arc connected. -/
theorem indiscrete_arc : InjectivelyPathConnectedSpace (WithTopology ℝ ⊤) := by
  let : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_of_continuous_bijective
    (f := (WithTopology.equiv ℝ ⊤).symm) continuous_of_indiscreteTopology
    (WithTopology.equiv ℝ ⊤).symm.injective (WithTopology.equiv ℝ ⊤).symm.surjective

/-- An indiscrete arc-connected space is locally arc connected. -/
theorem indiscrete_local_general {X : Type*} [TopologicalSpace X] [IndiscreteTopology X]
    [InjectivelyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx => ?_⟩
  have he : U = univ := ((IndiscreteTopology.isOpen_iff U).mp hU).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
  refine ⟨univ, isOpen_univ, mem_univ _, by rw [he], ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ X)).mpr inferInstance

/-- The indiscrete real line is locally arc connected. -/
theorem indiscrete_local : LocallyInjectivelyPathConnectedSpace (WithTopology ℝ ⊤) := by
  let := indiscrete_arc
  exact indiscrete_local_general

/-- Straight segments are injective paths in the radial plane. -/
theorem radialPlane_arc : InjectivelyPathConnectedSpace RadialPlane := by
  refine ⟨fun x y hxy => ?_⟩
  let p : Path x y :=
    { toFun := fun t => RadialPlane.line (RadialPlane.toPlane x)
        (RadialPlane.toPlane y - RadialPlane.toPlane x) t
      continuous_toFun := (RadialPlane.continuous_line _ _).comp continuous_subtypeVal
      source' := by simp [RadialPlane.line]
      target' := by simp [RadialPlane.line] }
  have hne : RadialPlane.toPlane x ≠ RadialPlane.toPlane y := hxy
  refine ⟨p, ?_⟩
  have hp := Path.segment_injective_of_ne hne
  intro a b hab
  apply hp
  have he := congrArg RadialPlane.toPlane hab
  simpa only [p, Path.coe_mk_mk, RadialPlane.line, RadialPlane.toPlane_ofPlane,
    Path.segment_apply, AffineMap.lineMap_apply_module', add_comm] using he

end ArcExampleCoverage
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcLikeStages
section _Consolidated_002

/-!
# Constructing the finite stages of an arc-like inverse sequence

At each stage, a sufficiently fine interval map approximates the previous
one after a newly constructed bonding map. Uniform continuity controls all
finitely many earlier coordinate compositions. New separation radii are
chosen using compactness and the shrinking fibers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation

namespace TopologyByExample.ArcLike

/-- Onto interval maps exist with arbitrarily small fibers. -/
def HasIntervalMaps (X : Type*) [PseudoMetricSpace X] : Prop :=
  ∀ ε > 0, ∃ g : C(X, I), Function.Surjective g ∧ HasSmallFibers g ε

/-- Compact small fibers give a strict positive separation radius for far apart points. -/
theorem HasSmallFibers.exists_separation_radius {X Y : Type*} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] {g : C(X, Y)} {ε : ℝ} (hsmall : HasSmallFibers g ε) :
    ∃ r > 0, r ≤ 1 / 8 ∧ ∀ x y, ε ≤ dist x y → 2 * r < dist (g x) (g y) := by
  obtain ⟨δ, hδ, hcontrol⟩ := hsmall.exists_uniform_control g.continuous
  refine ⟨min (δ / 4) (1 / 8), by positivity, min_le_right _ _, fun x y hxy ↦ ?_⟩
  have hbound : δ ≤ dist (g x) (g y) := by
    by_contra h
    exact not_lt_of_ge hxy (hcontrol x y (lt_of_not_ge h))
  linarith [min_le_left (δ / 4) ((1 : ℝ) / 8)]

/-- A finite stage stores its current interval map and all earlier coordinate compositions. -/
structure Stage (X : Type*) [MetricSpace X] (n : ℕ) where
  /-- The current onto interval map. -/
  map : C(X, I)
  /-- The current map is onto. -/
  onto : Function.Surjective map
  /-- The fibers shrink with the stage index. -/
  small : HasSmallFibers map (1 / ((n : ℝ) + 1))
  /-- Earlier coordinate compositions, with irrelevant entries after n. -/
  earlier : ℕ → C(I, I)
  /-- The current coordinate composition is the identity. -/
  earlier_self : earlier n = ContinuousMap.id I
  /-- Stored separation radii, with irrelevant entries after n. -/
  radius : ℕ → ℝ
  /-- All stored radii are positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Uniformly small errors keep every eventual coordinate image nondegenerate. -/
  radius_small : ∀ i, radius i ≤ 1 / 8
  /-- The current radius separates points at the current fiber scale. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (map x) (map y)

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arc-like interval maps supply an initial finite stage. -/
theorem exists_initial_stage (hX : HasIntervalMaps X) : Nonempty (Stage X 0) := by
  obtain ⟨g, hg, hsmall⟩ := hX 1 zero_lt_one
  obtain ⟨r, hr, hrsmall, hsep⟩ := hsmall.exists_separation_radius
  exact ⟨{ map := g
           onto := hg
           small := by simpa using hsmall
           earlier := fun _ ↦ ContinuousMap.id I
           earlier_self := rfl
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           radius_small := fun _ ↦ hrsmall
           separates := by simpa using hsep }⟩

/-- One sufficiently fine interval map simultaneously approximates finitely many compositions. -/
theorem exists_controlled_step (hX : HasIntervalMaps X) (n : ℕ) (P : Stage X n) :
    ∃ (g : C(X, I)) (b : C(I, I)), Function.Surjective g ∧
      HasSmallFibers g (1 / (((n + 1 : ℕ) : ℝ) + 1)) ∧
      ∀ i, i ≤ n → ∀ x, dist (P.earlier i (P.map x)) (P.earlier i (b (g x))) ≤
        P.radius i / 2 / 2 ^ n := by
  classical
  have hpos (i : Fin (n + 1)) : 0 < P.radius i / 2 / 2 ^ n := by
    have := P.radius_pos i
    positivity
  have huc (i : Fin (n + 1)) := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (P.earlier i).continuous)
      (P.radius i / 2 / 2 ^ n) (hpos i)
  choose δ hδ hδcontrol using huc
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  have hηδ (i : Fin (n + 1)) : η ≤ δ i := Finset.inf'_le δ (Finset.mem_univ i)
  obtain ⟨ε, hε, hfactor⟩ := exists_approximate_interval_factor P.map hη
  let scale : ℝ := 1 / (((n + 1 : ℕ) : ℝ) + 1)
  have hscale : 0 < scale := by dsimp [scale]; positivity
  obtain ⟨g, hg, hsmall⟩ := hX (min ε scale) (lt_min hε hscale)
  obtain ⟨b, hb⟩ := hfactor g hg (fun x y he ↦ (hsmall x y he).trans_le (min_le_left _ _))
  refine ⟨g, b, hg, (fun x y he ↦ (hsmall x y he).trans_le (min_le_right _ _)), ?_⟩
  intro i hi x
  exact (hδcontrol ⟨i, by omega⟩ ((hb x).trans_le (hηδ ⟨i, by omega⟩))).le

/-- Every finite stage extends by an actual bonding map while retaining all earlier coordinates. -/
theorem exists_next_stage (hX : HasIntervalMaps X) (n : ℕ) (P : Stage X n) :
    ∃ (Q : Stage X (n + 1)) (b : C(I, I)),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      (∀ i, i ≤ n → Q.earlier i = (P.earlier i).comp b) ∧
      (∀ i, i ≤ n → ∀ x, dist (P.earlier i (P.map x)) (Q.earlier i (Q.map x)) ≤
        P.radius i / 2 / 2 ^ n) := by
  classical
  obtain ⟨g, b, hg, hsmall, hstep⟩ := exists_controlled_step hX n P
  obtain ⟨r, hr, hrsmall, hsep⟩ := hsmall.exists_separation_radius
  let Q : Stage X (n + 1) :=
    { map := g, onto := hg, small := hsmall
      earlier := fun i ↦ if i ≤ n then (P.earlier i).comp b else ContinuousMap.id I
      earlier_self := by simp
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      radius_small := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hrsmall
        · simpa only [Function.update_of_ne hi] using P.radius_small i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, b, ?_, ?_, ?_⟩
  · intro i hi
    exact Function.update_of_ne (by omega) _ _
  · intro i hi
    exact ite_eq_left hi
  · intro i hi x
    simpa only [Q, ite_eq_left hi, ContinuousMap.comp_apply] using hstep i hi x

end TopologyByExample.ArcLike

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ArcLikeRepresentation
section _Consolidated_003

/-!
# An actual inverse-sequence representation of arc-like compact metric spaces

The recursively extended finite stages determine actual bonding maps and
surjective coordinate approximations. Their quantitative bounds give a
homeomorphism to the interval inverse limit. The initial bonding maps are
not required to be onto; that normalization is a separate step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Arbitrarily small-fiber interval maps construct a quantitatively controlled inverse system. -/
theorem HasIntervalMaps.exists_smallRadiusSystem (hX : HasIntervalMaps X) :
    ∃ D : ApproximateSystem X, (∀ i, D.radius i ≤ 1 / 8) ∧
      ∀ (i : ℕ) x y, 1 / ((i : ℝ) + 1) ≤ dist x y →
        2 * D.radius i < dist (D.coordinate i x) (D.coordinate i y) := by
  classical
  choose next bond hradius hearlier hstep using exists_next_stage hX
  let P : (n : ℕ) → Stage X n := Nat.rec (exists_initial_stage hX).some next
  let f : ℕ → C(I, I) := fun n ↦ bond n (P n)
  let g : ℕ → C(X, I) := fun n ↦ (P n).map
  let r : ℕ → ℝ := fun n ↦ (P n).radius n
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have earlier_eq (i n : ℕ) (hin : i ≤ n) : (P n).earlier i = transition f i n := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      exact (P 0).earlier_self
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rw [transition_eq_id f (n + 1) (n + 1) le_rfl]
        exact (P (n + 1)).earlier_self
      · have hn : i ≤ n := by omega
        rw [transition_succ f i n hn]
        exact (hearlier n (P n) i hn).trans (congrArg (fun k : C(I, I) ↦ k.comp (f n)) (ih hn))
  refine ⟨{ bonding := f
            coordinate := g
            radius := r
            radius_pos := fun i ↦ (P i).radius_pos i
            onto := fun i ↦ (P i).onto
            step_bound := ?_
            separates := ?_ }, (fun i ↦ (P i).radius_small i),
      fun i x y hxy ↦ (P i).separates x y hxy⟩
  · intro i n hin x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin, earlier_eq i n hin,
      show (next n (P n)).earlier i = (P (n + 1)).earlier i from rfl,
      earlier_eq i (n + 1) (by omega)] at h
    simpa only [coordinateApproximation_eq_transition f g i n hin,
      coordinateApproximation_eq_transition f g i (n + 1) (by omega),
      ContinuousMap.comp_apply, g] using h
  · intro x y hxy
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨i, (P i).separates x y hi.le⟩

/-- Arc-like compact metric spaces admit an actual interval inverse-limit homeomorphism. -/
theorem HasIntervalMaps.exists_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun _ ↦ I) f) := by
  obtain ⟨D, _, _⟩ := hX.exists_smallRadiusSystem
  exact ⟨D.bonding, ⟨D.homeomorph⟩⟩

/-- Arc-like maps construct exact compatible interval coordinates
with a prescribed shrinking scale. -/
theorem HasIntervalMaps.exists_exact_coordinates (hX : HasIntervalMaps X) :
    ∃ (f : ℕ → C(I, I)) (g : ℕ → C(X, I)),
      (∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1))) ∧
      ∀ n x, f n (g (n + 1) x) = g n x := by
  obtain ⟨D, _, hsep⟩ := hX.exists_smallRadiusSystem
  refine ⟨D.bonding, D.limitCoordinate, ?_, D.bonding_limitCoordinate⟩
  intro n x y he
  by_contra hd
  have hs := hsep n x y (not_lt.mp hd)
  have htri := dist_triangle (D.coordinate n x) (D.limitCoordinate n x) (D.coordinate n y)
  have hx := D.dist_coordinate_limit_le n x
  have hy := D.dist_coordinate_limit_le n y
  rw [he] at htri hx
  rw [dist_comm (D.limitCoordinate n y)] at htri
  linarith

end TopologyByExample.ArcLike

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ArcLikeOntoRepresentation
section _Consolidated_004

/-!
# Arc-like continua as inverse limits of arcs with onto bonds

Uniformly small construction errors keep every actual coordinate image
nondegenerate. Restricting the system to those images makes the bonding maps
onto. Each image is a compact connected subset of the real interval and hence
an arc; coordinate conjugacies give an inverse sequence of unit intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Small uniform construction errors force every actual coordinate image to be nondegenerate. -/
theorem nontrivial_projection_range (D : ApproximateSystem X)
    (hsmall : ∀ i, D.radius i ≤ 1 / 8) (i : ℕ) :
    Nontrivial (range (projection (X := fun _ ↦ I) D.bonding i)) := by
  obtain ⟨x, hx⟩ := D.onto i 0
  obtain ⟨y, hy⟩ := D.onto i 1
  let a : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i x, ⟨D.limitMap x, rfl⟩⟩
  let b : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i y, ⟨D.limitMap y, rfl⟩⟩
  refine ⟨⟨a, b, ?_⟩⟩
  intro he
  have he' : D.limitCoordinate i x = D.limitCoordinate i y := congrArg Subtype.val he
  have htri := dist_triangle (D.coordinate i x) (D.limitCoordinate i x) (D.coordinate i y)
  have herrx := D.dist_coordinate_limit_le i x
  have herry := D.dist_coordinate_limit_le i y
  rw [he'] at htri herrx
  rw [dist_comm (D.limitCoordinate i y)] at htri
  have hdist : dist (D.coordinate i x) (D.coordinate i y) = 1 := by
    rw [hx, hy]
    norm_num [Subtype.dist_eq, Real.dist_eq]
  rw [hdist] at htri
  linarith [hsmall i]

/-- An arc-like compact metric space is homeomorphic to an inverse limit of unit intervals
with surjective bonding maps. -/
theorem HasIntervalMaps.exists_onto_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  classical
  obtain ⟨D, hsmall, _⟩ := hX.exists_smallRadiusSystem
  let S : ℕ → Set I := fun n ↦ range (projection (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp
    (isCompact_range (projection (X := fun _ ↦ I) D.bonding n).continuous)
  let : ∀ n, ConnectedSpace (S n) := fun n ↦ isConnected_iff_connectedSpace.mp
    (isConnected_projection_range (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, Nontrivial (S n) := nontrivial_projection_range D hsmall
  have he (n : ℕ) : Nonempty (S n ≃ₜ I) :=
    exists_homeomorph_unitInterval_of_injective_real
      (continuous_subtypeVal.comp continuous_subtypeVal)
      (Subtype.val_injective.comp Subtype.val_injective)
  let e : ∀ n, S n ≃ₜ I := fun n ↦ (he n).some
  let g := restrictBonding (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hg : ∀ n, Function.Surjective (g n) :=
    surjective_restrict_projection_ranges (X := fun _ ↦ I) D.bonding
  let j := restrictInclusion (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hj : Function.Bijective j :=
    ⟨injective_restrictInclusion (X := fun _ ↦ I) D.bonding S
      (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding),
      surjective_restrictInclusion_projection_ranges (X := fun _ ↦ I) D.bonding⟩
  let J : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) D.bonding :=
    j.continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective j hj)
  let f := conjugateBonding (X := fun n ↦ S n) (Y := fun _ ↦ I) g e
  let E : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) f :=
    homeomorphOfConjugacy g f e (conjugateBonding_apply g e)
  exact ⟨f, surjective_conjugateBonding g e hg, ⟨D.homeomorph.trans (J.symm.trans E)⟩⟩

end TopologyByExample.ArcLike

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ArcLikeCharacterization
section _Consolidated_005

/-!
# Arc-likeness and onto interval inverse limits

In a compact metric model of an interval inverse limit, projection fibers
become uniformly small. Otherwise compactness gives distinct points agreeing
in every coordinate. This supplies the converse to the constructed inverse
sequence representation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Projection fibers shrink in every compact metric model of an interval inverse limit. -/
theorem exists_smallFibers_projection (f : ℕ → C(I, I))
    (e : X ≃ₜ Limit (X := fun _ ↦ I) f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, HasSmallFibers (fun x ↦ projection (X := fun _ ↦ I) f n (e x)) ε := by
  classical
  by_contra h
  have hfail : ∀ n, ∃ x y, projection (X := fun _ ↦ I) f n (e x) =
      projection (X := fun _ ↦ I) f n (e y) ∧ ε ≤ dist x y := by
    simpa only [HasSmallFibers, not_exists, not_forall, not_lt, exists_prop] using h
  let F : ℕ → Set (X × X) := fun n ↦ {p | ε ≤ dist p.1 p.2 ∧
    projection (X := fun _ ↦ I) f n (e p.1) = projection (X := fun _ ↦ I) f n (e p.2)}
  have hclosed (n : ℕ) : IsClosed (F n) :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).inter
      (isClosed_eq ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_fst)) ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_snd)))
  have hne (n : ℕ) : (F n).Nonempty := by
    obtain ⟨x, y, he, hd⟩ := hfail n
    exact ⟨(x, y), hd, he⟩
  have hmono : Antitone F := by
    intro n m hnm p hp
    exact ⟨hp.1, projection_eq_of_le (X := fun _ ↦ I) f hnm hp.2⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hmono.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  have he : e p.1 = e p.2 := by
    apply Subtype.ext
    funext n
    exact (mem_iInter.mp hp n).2
  have hd := (mem_iInter.mp hp 0).1
  rw [e.injective he, dist_self] at hd
  exact not_le_of_gt hε hd

/-- An onto interval inverse-limit representation gives arbitrarily small-fiber interval maps. -/
theorem hasIntervalMaps_of_inverse_limit_homeomorph (f : ℕ → C(I, I))
    (hf : ∀ n, Function.Surjective (f n)) (e : X ≃ₜ Limit (X := fun _ ↦ I) f) :
    HasIntervalMaps X := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_smallFibers_projection f e hε
  exact ⟨(projection (X := fun _ ↦ I) f n).comp e.toContinuousMap,
    (surjective_projection (X := fun _ ↦ I) f hf n).comp e.surjective, hn⟩

/-- Arc-likeness is equivalent to an actual interval inverse-limit representation
with onto bonds. -/
theorem hasIntervalMaps_iff_onto_inverse_limit : HasIntervalMaps X ↔
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  refine ⟨HasIntervalMaps.exists_onto_inverse_limit_homeomorph, ?_⟩
  rintro ⟨f, hf, ⟨e⟩⟩
  exact hasIntervalMaps_of_inverse_limit_homeomorph f hf e

/-- Pairwise small fibers and strict fiber-diameter bounds give the same arc-like condition. -/
theorem hasIntervalMaps_iff_fiber_diameter : HasIntervalMaps X ↔
    ∀ ε > 0, ∃ g : C(X, I), Function.Surjective g ∧
      ∀ t, Metric.diam (g ⁻¹' {t}) < ε := by
  constructor
  · intro hX ε hε
    obtain ⟨g, hg, hsmall⟩ := hX (ε / 2) (half_pos hε)
    refine ⟨g, hg, fun t ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
    apply Metric.diam_le_of_forall_dist_le (half_pos hε).le
    intro x hx y hy
    exact (hsmall x y ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)).le
  · intro h ε hε
    obtain ⟨g, hg, hdiam⟩ := h ε hε
    refine ⟨g, hg, fun x y he ↦ ?_⟩
    have hb : Bornology.IsBounded (g ⁻¹' {g x}) :=
      isCompact_univ.isBounded.subset (subset_univ _)
    exact (Metric.dist_le_diam_of_mem hb (by simp) (by simp [he])).trans_lt (hdiam (g x))

/-- Arbitrarily fine onto interval maps on a compact metric space force connectedness. -/
theorem HasIntervalMaps.connectedSpace (hX : HasIntervalMaps X) : ConnectedSpace X := by
  obtain ⟨f, ⟨e⟩⟩ := hX.exists_inverse_limit_homeomorph
  exact e.symm.surjective.connectedSpace e.symm.continuous

omit [CompactSpace X] in
/-- An onto interval map prevents degeneration to an empty space or a singleton. -/
theorem HasIntervalMaps.nontrivial (hX : HasIntervalMaps X) : Nontrivial X := by
  obtain ⟨g, hg, _⟩ := hX 1 zero_lt_one
  obtain ⟨x, hx⟩ := hg 0
  obtain ⟨y, hy⟩ := hg 1
  refine ⟨⟨x, y, fun he ↦ ?_⟩⟩
  exact zero_ne_one (hx.symm.trans ((congrArg g he).trans hy))

/-- The arc-like interval-map condition on a compact metric space produces
a nondegenerate continuum. -/
theorem HasIntervalMaps.continuum (hX : HasIntervalMaps X) : ConnectedSpace X ∧ Nontrivial X :=
  ⟨hX.connectedSpace, hX.nontrivial⟩

end TopologyByExample.ArcLike

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ArcLikePlaneStages
section _Consolidated_006

/-!
# Recursive plane-arc approximations preserving separation

Exact compatible interval coordinates with shrinking fibers determine plane
maps through ambient charts. Each successive chart is chosen close enough to
preserve every earlier separation bound after taking the uniform limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.ArcLike

/-- Compose an interval coordinate with the central arc of an ambient chart. -/
def planeMap {X : Type*} [TopologicalSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) : C(X, ℝ × ℝ) where
  toFun x := H ((g x : ℝ), 0)
  continuous_toFun := H.continuous.comp
    ((continuous_subtypeVal.comp g.continuous).prodMk continuous_const)

/-- An ambient chart does not enlarge the fibers of an interval coordinate. -/
theorem hasSmallFibers_planeMap {X : Type*} [MetricSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) {ε : ℝ} (hg : HasSmallFibers g ε) : HasSmallFibers (planeMap H g) ε := by
  intro x y he
  exact hg x y (Subtype.ext (congrArg Prod.fst (H.injective he)))

/-- A plane stage stores an actual ambient chart and the earlier separation radii. -/
structure PlaneStage {X : Type*} [MetricSpace X] (g : ℕ → C(X, I)) (n : ℕ) where
  /-- The ambient homeomorphism defining the current arc. -/
  chart : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)
  /-- Stored separation radii. -/
  radius : ℕ → ℝ
  /-- Every stored radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Points far apart in X remain quantitatively separated in the current plane map. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (planeMap chart (g n) x) (planeMap chart (g n) y)

variable {X : Type*} [MetricSpace X] [CompactSpace X]
variable (g : ℕ → C(X, I)) (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))

include hg in
/-- The identity chart supplies the initial separating plane stage. -/
theorem exists_initial_planeStage : Nonempty (PlaneStage g 0) := by
  let H := Homeomorph.refl (ℝ × ℝ)
  obtain ⟨r, hr, _, hsep⟩ := (hasSmallFibers_planeMap H (g 0) (hg 0)).exists_separation_radius
  exact ⟨{ chart := H
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           separates := hsep }⟩

include hg in
/-- Extend a plane stage by an actual nearby ambient chart with all earlier tail bounds. -/
theorem exists_next_planeStage (f : ℕ → C(I, I))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) (n : ℕ) (P : PlaneStage g n) :
    ∃ Q : PlaneStage g (n + 1), (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      ∀ i, i ≤ n → ∀ x, dist (planeMap P.chart (g n) x)
        (planeMap Q.chart (g (n + 1)) x) ≤ P.radius i / 2 / 2 ^ n := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨G, hG⟩ := exists_approximating_plane_chart P.chart (f n) hη
  obtain ⟨r, hr, _, hsep⟩ :=
    (hasSmallFibers_planeMap G (g (n + 1)) (hg (n + 1))).exists_separation_radius
  let Q : PlaneStage g (n + 1) :=
    { chart := G
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_⟩
  intro i hi x
  have hnear := hG (g (n + 1) x)
  rw [hbond n x, dist_comm] at hnear
  exact hnear.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))

end TopologyByExample.ArcLike

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ArcLikePlanarity
section _Consolidated_007

/-!
# Planar embeddings of arc-like compact metric spaces

The recursively chosen plane arcs converge uniformly. All earlier separation
radii were retained when choosing later perturbations, so the limiting map
is injective. Compactness makes it a closed topological embedding into the
plane. This constructs the embedding itself, rather than assuming planarity
of a supplied inverse-sequence model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Exact interval coordinates with shrinking fibers construct a closed embedding into the plane. -/
theorem exists_plane_embedding_of_exact_coordinates (f : ℕ → C(I, I)) (g : ℕ → C(X, I))
    (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  classical
  choose next hradius hstep using exists_next_planeStage g hg f hbond
  let P : (n : ℕ) → PlaneStage g n := Nat.rec (exists_initial_planeStage g hg).some next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ × ℝ) := fun n ↦ planeMap (P n).chart (g n)
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have hr := rpos i
    apply (ContinuousMap.dist_le (by positivity)).mpr
    intro x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u :=
    cauchySeq_of_le_geometric_two (C := r 0) (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) e ≤ r i := by
    let v : ℕ → C(X, ℝ × ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 e) := he.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    have hsep := (P i).separates x y hi.le
    have hx := (ContinuousMap.dist_apply_le_dist x).trans (herror i)
    have hy := (ContinuousMap.dist_apply_le_dist y).trans (herror i)
    have htri := dist_triangle (u i x) (e x) (u i y)
    rw [hxy] at htri hx
    rw [dist_comm (e y)] at htri
    change 2 * r i < dist (u i x) (u i y) at hsep
    linarith
  exact ⟨e, e.continuous.isClosedEmbedding hinj⟩

/-- Every arc-like compact metric space has an actual closed topological embedding in the plane. -/
theorem HasIntervalMaps.exists_plane_embedding (hX : HasIntervalMaps X) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  obtain ⟨f, g, hg, hbond⟩ := hX.exists_exact_coordinates
  exact exists_plane_embedding_of_exact_coordinates f g hg hbond

end TopologyByExample.ArcLike

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ArcScattered
section _Consolidated_008

/-!
# Scatteredness obstructs arcs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An arc-connected scattered space has at most one point. -/
theorem subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace
    {X : Type*} [TopologicalSpace X] [InjectivelyPathConnectedSpace X] [ScatteredSpace X] :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  let : ScatteredSpace unitInterval := ScatteredSpace.of_injective hp p.continuous
  have : Subsingleton unitInterval := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (Subsingleton.elim (0 : unitInterval) 1)

/-- A locally arc-connected scattered space is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace
    {X : Type*} [TopologicalSpace X] [LocallyInjectivelyPathConnectedSpace X] [ScatteredSpace X] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  let := hV
  let : ScatteredSpace V :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  let := subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace (X := V)
  have he : V = {x} := by
    ext y
    constructor
    · intro hy
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)
    · rintro rfl
      exact hxV
  rwa [he] at hVo

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.ButterflyNotSigmaLocallyFiniteKNetwork
section _Consolidated_009

/-!
# The butterfly space has no `σ`-locally finite `k`-network

In a first countable space with a `k`-network whose members are closed and which is the union of an
increasing sequence of families, every neighbourhood of a point contains one of the form
`⋃ {N | x ∈ N ⊆ U}` over a single level.  In the butterfly space, applied to the bow-ties, this
level is the same for uncountably many axis points; local finiteness at a condensation point and a
right limit point then gives a contradiction.

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatW1

section General

variable {X : Type*} [TopologicalSpace X]

/-- Each point has a neighbourhood meeting only finitely many members of the family. -/
def LFam (𝒞 : Set (Set X)) : Prop :=
  ∀ x, ∃ O ∈ 𝓝 x, {N | N ∈ 𝒞 ∧ (N ∩ O).Nonempty}.Finite

theorem lFam_of_locallyFinite {B : Set (Set X)} (h : LocallyFinite (fun b : B ↦ (b : Set X))) :
    LFam B := fun x ↦ by
  obtain ⟨O, hO, hfin⟩ := h x
  refine ⟨O, hO, (hfin.image Subtype.val).subset ?_⟩
  rintro N ⟨hN, hne⟩
  exact ⟨⟨N, hN⟩, hne, rfl⟩

theorem lFam_closure {B : Set (Set X)} (h : LFam B) : LFam (closure '' B) := fun x ↦ by
  obtain ⟨O, hO, hfin⟩ := h x
  refine ⟨interior O, interior_mem_nhds.mpr hO, (hfin.image closure).subset ?_⟩
  rintro M ⟨⟨N, hN, rfl⟩, hne⟩
  refine ⟨N, ⟨hN, ?_⟩, rfl⟩
  have := (closure_inter_open_nonempty_iff isOpen_interior).mp hne
  exact this.mono (inter_subset_inter_right _ interior_subset)

theorem lFam_biUnion {𝒞 : ℕ → Set (Set X)} (h : ∀ k, LFam (𝒞 k)) (n : ℕ) :
    LFam (⋃ k ∈ Iic n, 𝒞 k) := fun x ↦ by
  choose O hO hfin using fun k ↦ h k x
  refine ⟨⋂ k ∈ Iic n, O k, (Filter.biInter_mem (finite_Iic n)).mpr fun k _ ↦ hO k, ?_⟩
  refine ((finite_Iic n).biUnion fun k _ ↦ hfin k).subset ?_
  rintro N ⟨hN, y, hyN, hyO⟩
  obtain ⟨k, hk, hNk⟩ := mem_iUnion₂.mp hN
  refine mem_iUnion₂.mpr ⟨k, hk, hNk, y, hyN, ?_⟩
  exact mem_iInter₂.mp hyO k hk

/-- Some level of a closed increasing `k`-network gives a neighbourhood of `x` inside `U`. -/
theorem exists_level_mem_nhds [FirstCountableTopology X] (C : ℕ → Set (Set X))
    (hmono : Monotone C) (hcl : ∀ n, ∀ N ∈ C n, IsClosed N)
    (hk : IsKNetwork (⋃ n, C n)) {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ m, ⋃₀ {N | N ∈ C m ∧ x ∈ N ∧ N ⊆ U} ∈ 𝓝 x := by
  by_contra hcon
  push Not at hcon
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hex : ∀ k, ∃ y, y ∈ V k ∩ U ∧ y ∉ ⋃₀ {N | N ∈ C k ∧ x ∈ N ∧ N ⊆ U} := fun k ↦ by
    by_contra h
    push Not at h
    exact hcon k (mem_of_superset (inter_mem (hV.mem_of_mem trivial) (hU.mem_nhds hx)) fun y hy ↦
      h y hy)
  choose y hyV hyF using hex
  have hlim : Tendsto y atTop (𝓝 x) := hV.tendsto fun k ↦ (hyV k).1
  have hK : IsCompact (insert x (range y)) := hlim.isCompact_insert_range
  obtain ⟨F, hFk, hFfin, hKF, hFU⟩ := hk _ hK U hU
    (insert_subset hx (range_subset_iff.mpr fun k ↦ (hyV k).2))
  obtain ⟨N, hNF, hNinf⟩ : ∃ N ∈ F, {k | y k ∈ N}.Infinite := by
    by_contra h
    push Not at h
    have hfin : (⋃ N ∈ F, {k | y k ∈ N}).Finite :=
      hFfin.biUnion fun N hN ↦ h N hN
    refine infinite_univ (hfin.subset fun k _ ↦ ?_)
    obtain ⟨N, hN, hyN⟩ := mem_sUnion.mp (hKF (mem_insert_of_mem _ (mem_range_self k)))
    exact mem_iUnion₂.mpr ⟨N, hN, hyN⟩
  have hfreq : ∃ᶠ k in atTop, y k ∈ N := Nat.frequently_atTop_iff_infinite.mpr hNinf
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hFk hNF)
  have hxN : x ∈ N := (hcl j N hj).mem_of_frequently_of_tendsto hfreq hlim
  obtain ⟨k, hkN, hjk⟩ := (hfreq.and_eventually (eventually_ge_atTop j)).exists
  have hNU : N ⊆ U := (subset_sUnion_of_mem hNF).trans hFU
  exact hyF k (mem_sUnion.mpr ⟨N, ⟨hmono hjk hj, hxN, hNU⟩, hkN⟩)

end General

open Butterfly in
/-- **The butterfly space has no `σ`-locally finite `k`-network.** -/
theorem not_sigmaLocallyFiniteKNetwork_butterfly : ¬ SigmaLocallyFiniteKNetwork Butterfly := by
  intro h
  obtain ⟨B, hk, hlf⟩ := h.out
  -- closed, increasing levels
  let C : ℕ → Set (Set Butterfly) := fun n ↦ ⋃ k ∈ Iic n, closure '' B k
  have hmono : Monotone C := fun m n hmn ↦
    iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hmn, subset_rfl⟩
  have hcl : ∀ n, ∀ N ∈ C n, IsClosed N := fun n N hN ↦ by
    obtain ⟨k, -, M, -, rfl⟩ := by simpa only [C, mem_iUnion₂] using hN
    exact isClosed_closure
  have hCk : IsKNetwork (⋃ n, C n) := by
    intro K hK U hU hKU
    obtain ⟨V, hVo, hKV, hVU⟩ := hK.exists_isOpen_closure_subset (hU.mem_nhdsSet.2 hKU)
    obtain ⟨F, hFB, hFfin, hKF, hFV⟩ := hk K hK V hVo hKV
    refine ⟨closure '' F, ?_, hFfin.image _, ?_, ?_⟩
    · rintro _ ⟨N, hN, rfl⟩
      obtain ⟨k, hk'⟩ := mem_iUnion.mp (hFB hN)
      exact mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨k, mem_Iic.mpr le_rfl, N, hk', rfl⟩⟩
    · refine hKF.trans ?_
      rintro y hy
      obtain ⟨N, hN, hyN⟩ := mem_sUnion.mp hy
      exact mem_sUnion.mpr ⟨closure N, ⟨N, hN, rfl⟩, subset_closure hyN⟩
    · refine sUnion_subset ?_
      rintro _ ⟨N, hN, rfl⟩
      exact (closure_mono ((subset_sUnion_of_mem hN).trans hFV)).trans hVU
  have hLF : ∀ n, LFam (C n) := fun n ↦
    lFam_biUnion (fun k ↦ lFam_closure (lFam_of_locallyFinite (hlf k))) n
  -- the level for each axis point
  let U : ℝ → Set Butterfly := fun x ↦ insert (axisPt x) (wings x 1)
  have hUo : ∀ x, IsOpen (U x) := fun x ↦ isOpen_insert_wings x one_pos
  have hex : ∀ x : ℝ, ∃ m, ⋃₀ {N | N ∈ C m ∧ axisPt x ∈ N ∧ N ⊆ U x} ∈ 𝓝 (axisPt x) := fun x ↦
    exists_level_mem_nhds C hmono hcl hCk (hUo x) (mem_insert _ _)
  choose m hm using hex
  obtain ⟨m₀, hm₀⟩ : ∃ m₀, ¬ (m ⁻¹' {m₀}).Countable := by
    by_contra! hc
    have : (univ : Set ℝ) ⊆ ⋃ n : ℕ, m ⁻¹' {n} := fun x _ ↦ mem_iUnion.mpr ⟨m x, rfl⟩
    exact not_countable_univ ((countable_iUnion hc).mono this)
  set S : Set ℝ := m ⁻¹' {m₀} with hS
  let Fam : ℝ → Set (Set Butterfly) := fun x ↦ {N | N ∈ C m₀ ∧ axisPt x ∈ N ∧ N ⊆ U x}
  have hFam : ∀ x ∈ S, ⋃₀ Fam x ∈ 𝓝 (axisPt x) := fun x hx ↦ by
    have hx' : m x = m₀ := hx
    simpa only [Fam, ← hx'] using hm x
  -- a condensation point
  obtain ⟨x₀, hx₀S, hx₀⟩ : ∃ x₀ ∈ S, ∀ O ∈ 𝓝 x₀, ¬ (S ∩ O).Countable := by
    by_contra! hcon
    choose! O hO hOc using hcon
    obtain ⟨t, hts, htc, hSt⟩ := TopologicalSpace.countable_cover_nhdsWithin (s := S) (f := O)
      fun x hx ↦ mem_nhdsWithin_of_mem_nhds (hO x hx)
    have hcount : (⋃ x ∈ t, S ∩ O x).Countable :=
      htc.biUnion fun x hx ↦ hOc x (hts hx)
    refine hm₀ (hcount.mono fun y hy ↦ ?_)
    obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (hSt hy)
    exact mem_iUnion₂.mpr ⟨x, hxt, hy, hyx⟩
  -- local finiteness at the condensation point
  obtain ⟨O, hO, hfin⟩ := hLF m₀ (axisPt x₀)
  obtain ⟨ε, hε, hεO⟩ := (hasBasis_nhds_axisPt x₀).mem_iff.mp hO
  let R : Set ℝ := {x | x ∈ S ∧ axisPt x ∈ O}
  have hRsub : S ∩ Ioo (x₀ - ε) (x₀ + ε) ⊆ R := by
    rintro x ⟨hxS, hx1, hx2⟩
    refine ⟨hxS, hεO ?_⟩
    by_cases hxx : x = x₀
    · exact Or.inl (by rw [hxx])
    · refine Or.inr ?_
      have hpos : 0 < |x - x₀| := abs_pos.mpr (sub_ne_zero.mpr hxx)
      simp only [wings, mem_ofPred_eq, toPlane_axisPt]
      refine ⟨abs_lt.mpr ⟨by linarith, by linarith⟩, ?_⟩
      positivity
  have hRunc : ¬ R.Countable := fun hc ↦
    hx₀ _ (Ioo_mem_nhds (by linarith) (by linarith)) (hc.mono hRsub)
  have hFamA : ∀ x ∈ R, Fam x ∈ 𝒫 {N | N ∈ C m₀ ∧ (N ∩ O).Nonempty} := fun x hx N hN ↦
    ⟨hN.1, axisPt x, ⟨hN.2.1, hx.2⟩⟩
  obtain ⟨𝒢, -, h𝒢⟩ : ∃ 𝒢 ∈ 𝒫 {N | N ∈ C m₀ ∧ (N ∩ O).Nonempty},
      ¬ {x | x ∈ R ∧ Fam x = 𝒢}.Countable := by
    by_contra! hc
    refine hRunc ((hfin.powerset.countable.biUnion hc).mono fun x hx ↦ ?_)
    exact mem_iUnion₂.mpr ⟨Fam x, hFamA x hx, hx, rfl⟩
  set S' : Set ℝ := {x | x ∈ R ∧ Fam x = 𝒢} with hS'
  -- a right limit point
  obtain ⟨x, hxS', hx⟩ : ∃ x ∈ S', 𝓝[S' ∩ Ioi x] x ≠ ⊥ := by
    by_contra! hc
    have hcount : {x ∈ S' | 𝓝[S' ∩ Ioi x] x = ⊥}.Countable :=
      countable_setOfPred_isolated_right_within
    exact h𝒢 (hcount.mono fun y (hy : y ∈ S') ↦
      show y ∈ S' ∧ 𝓝[S' ∩ Ioi y] y = ⊥ from ⟨hy, hc y hy⟩)
  have hxS : x ∈ S := hxS'.1.1
  have hnhds : ⋃₀ 𝒢 ∈ 𝓝 (axisPt x) := hxS'.2 ▸ hFam x hxS
  obtain ⟨δ, hδ, hδb⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp hnhds
  have : (𝓝[S' ∩ Ioi x] x).NeBot := ⟨hx⟩
  obtain ⟨y, hy⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin (S' ∩ Ioi x)
    (Iio_mem_nhds (show x < x + δ by linarith)))
  have hyS' : y ∈ S' := hy.1.1
  have hxy : x < y := hy.1.2
  replace hy : y < x + δ := hy.2
  have hxy' : 0 < y - x := sub_pos.2 hxy
  have hprod : 0 < δ * (y - x) := mul_pos hδ hxy'
  set t := δ * (y - x) / 2 with ht_def
  have ht : 0 < t := by positivity
  have htlt : t < δ * (y - x) := by linarith
  have h0 : (0 : ℝ) ≤ (y, t).2 := ht.le
  have hmem : ofPlane (y, t) ∈ ⋃₀ 𝒢 := by
    refine hδb (Or.inr ?_)
    simp only [wings, mem_ofPred_eq, toPlane_ofPlane h0, abs_of_pos hxy']
    exact ⟨by linarith, htlt⟩
  have hsub : ⋃₀ 𝒢 ⊆ U y := by
    rw [← hyS'.2]
    exact sUnion_subset fun N hN ↦ hN.2.2
  rcases hsub hmem with h | ⟨-, h⟩
  · have := congrArg (fun p : Butterfly ↦ p.toPlane.2) h
    simp only [toPlane_ofPlane h0, toPlane_axisPt] at this
    linarith
  · simp only [toPlane_ofPlane h0, sub_self, abs_zero, mul_zero] at h
    linarith

end TopologyByExample.SatW1

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.ClopenBackAndForth
section _Consolidated_010

/-!
# Back-and-forth on countable clopen correspondences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable partial matching, retaining all finite Boolean pattern information. -/
structure State (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The matched clopen pairs. -/
  pairs : Set (Clopens X × Clopens Y)
  /-- Only countably many pairs have been used. -/
  countable : pairs.Countable
  /-- Every finite Boolean pattern is preserved. -/
  corresponds : Corresponds pairs

namespace State

variable [Nonempty X] [Nonempty Y]

/-- The initial empty partial correspondence. -/
def empty : State X Y := ⟨∅, countable_empty, corresponds_empty⟩

omit [Nonempty X] [Nonempty Y] in
/-- Two successive extension steps include one prescribed clopen on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (S : State X Y) (U : Clopens X) (V : Clopens Y) :
    ∃ T : State X Y, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV'⟩ := S.corresponds.extend_left hSY hGY S.countable U
  obtain ⟨U', hU'⟩ := hV'.extend_right hSX hGX (S.countable.insert _) V
  refine ⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end State

namespace BackAndForth

variable [Nonempty X] [Nonempty Y]

/-- A history is coherent when each later state contains the earlier states. -/
def Good {a : OmegaOne} (old : Iio a → State X Y) : Prop :=
  ∀ b c, b.val < c.val → (old b).pairs ⊆ (old c).pairs

/-- Include an empty state so that the family preceding stage zero is inhabited. -/
def pastSets {a : OmegaOne} (old : Iio a → State X Y) :
    Option (Iio a) → Set (Clopens X × Clopens Y) :=
  fun i ↦ i.elim ∅ (fun b ↦ (old b).pairs)

omit [Nonempty X] [Nonempty Y] in
/-- A coherent history gives a directed family of partial correspondences. -/
theorem directed_past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) :
    Directed (· ⊆ ·) (pastSets old) := by
  intro i j
  cases i with
  | none => exact ⟨j, empty_subset _, subset_rfl⟩
  | some b =>
    cases j with
    | none => exact ⟨some b, subset_rfl, empty_subset _⟩
    | some c =>
      rcases lt_trichotomy b.val c.val with hbc | hbc | hcb
      · exact ⟨some c, hg b c hbc, subset_rfl⟩
      · have he : b = c := Subtype.ext hbc
        subst c
        exact ⟨some b, subset_rfl, subset_rfl⟩
      · exact ⟨some b, subset_rfl, hg c b hcb⟩

/-- The union of a coherent countable history is again a countable state. -/
def past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) : State X Y := by
  let := (OmegaOne.countable_Iio a).to_subtype
  refine ⟨⋃ i, pastSets old i, countable_iUnion ?_, Corresponds.iUnion ?_ (directed_past old hg)⟩
  · intro i
    cases i with
    | none => exact countable_empty
    | some b => exact (old b).countable
  · intro i
    cases i with
    | none => exact corresponds_empty
    | some b => exact (old b).corresponds

/-- An extension contains the past and includes the scheduled clopen on each side. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y)
    (U : Clopens X) (V : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧
    (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs)

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]

/-- Every coherent history can be extended to satisfy both scheduled requirements. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (pastSets old) (some b)).trans hT

/-- Choose the next state for a coherent history, with an irrelevant fallback otherwise. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (V : Clopens Y) : State X Y := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY old hg U V).choose else State.empty

/-- The chosen extension has its full specification whenever the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY old hg U V).choose_spec

/-- The actual omega-one sequence of partial correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Transfinite induction verifies the entire construction; the fallback is never used. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY a _ hg (A a) (B a)

/-- The union of all stages preserves every finite pattern. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B a).1 ⟨b, hba⟩

end BackAndForth

/-- Two compact zero-dimensional spaces with the countable extension properties
and omega-one enumerations of their clopens are homeomorphic. -/
theorem nonempty_homeomorph_of_enumerations [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) : Nonempty (X ≃ₜ Y) := by
  let R := ⋃ a, (BackAndForth.stages hSX hGX hSY hGY A B a).pairs
  have hr : Corresponds R := BackAndForth.corresponds_union hSX hGX hSY hGY A B
  apply hr.samePatterns.nonempty_homeomorph
  · intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  · intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ClopenLocalHomogeneity
section _Consolidated_011

/-!
# Open orbits in zero-dimensional spaces

Two points of an orbit inside a clopen set can be interchanged by a homeomorphism
supported in that set. If no clopen set distinguishes the points, a transposition
preserves all open sets. Otherwise swap disjoint clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem swap_of_no_clopen [ZeroDimensionalSpace X] (a b : X)
    (h : ¬ ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ z, z ≠ a → z ≠ b → e z = z := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    apply continuous_def.mpr
    intro U hU
    have hab : a ∈ U ↔ b ∈ U := by
      constructor
      · intro ha
        obtain ⟨A, hA, haA, hsub⟩ := exists_isClopen_mem_of_isOpen hU ha
        exact hsub (by_contra fun hb ↦ h ⟨A, hA, haA, hb⟩)
      · intro hb
        obtain ⟨A, hA, hbA, hsub⟩ := exists_isClopen_mem_of_isOpen hU hb
        exact hsub (by_contra fun ha ↦ h ⟨Aᶜ, hA.compl, ha, fun hn ↦ hn hbA⟩)
    suffices Equiv.swap a b ⁻¹' U = U by rwa [this]
    ext z
    rw [mem_preimage]
    by_cases ha : z = a
    · rw [ha, Equiv.swap_apply_left, hab]
    by_cases hb : z = b
    · rw [hb, Equiv.swap_apply_right, hab]
    rw [Equiv.swap_apply_of_ne_of_ne ha hb]
  exact ⟨⟨Equiv.swap a b, hc, hc⟩, Equiv.swap_apply_left _ _,
    fun _ ↦ Equiv.swap_apply_of_ne_of_ne⟩

/-- In a zero-dimensional space, open orbits imply strong local homogeneity. -/
theorem openOrbits_zeroDimensional_slh [ZeroDimensionalSpace X] [OpenOrbitsSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  constructor
  intro x W hW hx
  obtain ⟨U, hU, hxU, sub⟩ := exists_isClopen_mem_of_isOpen
    (hW.inter (OpenOrbitsSpace.out x)) ⟨hx, Homeomorph.refl X, rfl⟩
  refine ⟨U, hU.isOpen, hxU, fun _ hz ↦ (sub hz).1, ?_⟩
  intro a ha b hb
  by_cases h : ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A
  · obtain ⟨A, hA, haA, hbA⟩ := h
    obtain ⟨f, hf⟩ := (sub ha).2
    obtain ⟨g, hg⟩ := (sub hb).2
    let e := f.symm.trans g
    have he : e a = b := by simp [e, ← hf, hg]
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have haB : a ∈ B := ⟨⟨ha, haA⟩, show e a ∈ U ∩ Aᶜ by rw [he]; exact ⟨hb, hbA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, (clopenSwap_apply_of_mem _ _ _ _ haB).trans he, ?_⟩
    intro z hz
    apply clopenSwap_apply_of_not_mem
    · exact fun h ↦ hz h.1.1
    · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
  · obtain ⟨e, he, fix⟩ := swap_of_no_clopen a b h
    exact ⟨e, he, fun z hz ↦ fix z (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))⟩

/-- A disconnected weakly locally compact strongly 2-homogeneous space is strongly
locally homogeneous. -/
theorem stronglyTwoHomogeneous_weaklyLocallyCompact_not_connected_slh
    [StronglyTwoHomogeneousSpace X] [WeaklyLocallyCompactSpace X]
    (hd : ¬PreconnectedSpace X) : StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  exact openOrbits_zeroDimensional_slh

/-- A totally separated strongly locally homogeneous space has a clopen basis. -/
theorem slh_totallySeparated_zeroDimensional [StronglyLocallyHomogeneousSpace X]
    [TotallySeparatedSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.2) ?_
  intro x W hx hW
  obtain ⟨U, hU, hxU, sub, move⟩ := StronglyLocallyHomogeneousSpace.out x W hW hx
  by_cases h : ∃ y ∈ U, x ≠ y
  · obtain ⟨y, hy, hxy⟩ := h
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hxy
    obtain ⟨e, he, fix⟩ := move x hxU y hy
    refine ⟨A ∩ e ⁻¹' Aᶜ, hA.inter (hA.compl.preimage e.continuous),
      ⟨hxA, show e x ∈ Aᶜ by rwa [he]⟩, fun z hz ↦ sub ?_⟩
    by_contra hn
    exact hz.2 (show e z ∈ A by rw [fix z hn]; exact hz.1)
  · have he : U = {x} := Set.ext fun y ↦
      ⟨fun hy ↦ (by_contra fun hne ↦ h ⟨y, hy, Ne.symm hne⟩ : y = x),
       fun hy ↦ (show y = x from hy).symm ▸ hxU⟩
    exact ⟨U, ⟨he.symm ▸ isClosed_singleton, hU⟩, hxU, sub⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.ClopenPiBaseObstruction
section _Consolidated_012

/-!
# Diagonal obstructions to countable clopen algebra pi-bases

A continuous height admitting nonempty clopen patches arbitrarily far up
inside every nonempty clopen defeats any countable proposed clopen pi-base.
Complete dyadic Erdős space already satisfies this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

/-- Arbitrarily high clopen patches defeat a countable clopen algebra pi-base. -/
theorem exists_clopen_avoiding_countable_refinement {X : Type*} [TopologicalSpace X]
    (h : X → ℝ) (hh : Continuous h) (a : X)
    (hpatch : ∀ U : Set X, IsClopen U → U.Nonempty → ∀ R : ℝ,
      ∃ W : Set X, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧ ∀ x ∈ W, R < h x)
    (H : ℕ → Set X) (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set X, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  choose W hW hWn hWH hWh using fun n ↦ hpatch (H n) (hH n) (hne n) (n + h a)
  have hloc : LocallyFinite W := by
    intro x
    obtain ⟨N, hN⟩ := exists_nat_gt (h x + 1 - h a)
    refine ⟨h ⁻¹' Iio (h x + 1),
      (isOpen_Iio.preimage hh).mem_nhds (by simp), ?_⟩
    apply (finite_lt_nat N).subset
    intro n hn
    obtain ⟨y, hyW, hyh⟩ := hn
    have hny := hWh n y hyW
    have hnN : (n : ℝ) < N := by
      change h y < h x + 1 at hyh
      linarith
    exact_mod_cast hnN
  let V := ⋃ n, W n
  have hV : IsClopen V :=
    ⟨hloc.isClosed_iUnion (fun n ↦ (hW n).isClosed), isOpen_iUnion fun n ↦ (hW n).isOpen⟩
  refine ⟨Vᶜ, hV.compl, ⟨a, ?_⟩, ?_⟩
  · intro ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    have hh := hWh n a hn
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith
  · intro n hsub
    obtain ⟨x, hx⟩ := hWn n
    exact hsub (hWH n hx) (mem_iUnion.mpr ⟨n, hx⟩)

namespace CompleteErdosSpace

/-- The finite rational coordinate vector, regarded as a Hilbert vector. -/
def finiteVector (s : Finset ℕ) (v : s → ℚ) : ℓ²(ℕ, ℝ) :=
  ∑ i : s, lp.single 2 i.val (v i : ℝ)

/-- The finite-vector map is continuous. -/
theorem continuous_finiteVector (s : Finset ℕ) : Continuous (finiteVector s) := by
  apply continuous_finsetSum
  intro i _
  exact (lp.isometry_single (p := 2) i.val).continuous.comp
    (Rat.continuous_coe_real.comp (continuous_apply i))

/-- The finite coordinate map into a finite product of rationals. -/
def finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) : s → ℚ :=
  fun i ↦ ErdosSpace.coordinate (inclusion x) i.val

/-- Finite rational coordinate maps are continuous. -/
theorem continuous_finiteCoordinates (s : Finset ℕ) : Continuous (finiteCoordinates s) := by
  apply continuous_pi
  intro i
  apply Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr
  simpa only [Function.comp_def, finiteCoordinates, ErdosSpace.coordinate_cast] using
    (ErdosSpace.continuous_coordinate i.val).comp isometry_inclusion.continuous

/-- Reassembling finite coordinates gives the corresponding finite Hilbert sum. -/
theorem finiteVector_finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) :
    finiteVector s (finiteCoordinates s x) = ∑ i ∈ s, lp.single 2 i (x.val i) := by
  simp only [finiteVector, finiteCoordinates, ErdosSpace.coordinate_cast]
  exact Finset.sum_coe_sort s (fun i ↦ lp.single 2 i (x.val i))

/-- A finite coordinate vector cannot have larger norm than the whole vector. -/
theorem norm_finiteVector_le (s : Finset ℕ) (x : CompleteErdosSpace) :
    ‖finiteVector s (finiteCoordinates s x)‖ ≤ ‖x.val‖ := by
  rw [finiteVector_finiteCoordinates]
  apply lp.norm_mono (by norm_num : (2 : ENNReal) ≠ 0)
  intro i
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  by_cases hi : i ∈ s <;> simp [hi]

/-- A large norm is witnessed by a clopen finite-coordinate condition. -/
theorem exists_clopen_norm_gt {x : CompleteErdosSpace} {R : ℝ} (hx : R < ‖x.val‖) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, R < ‖y.val‖ := by
  have hlim := (continuous_norm.tendsto x.val).comp
    (lp.hasSum_single (p := 2) (by norm_num) x.val)
  obtain ⟨s, hs⟩ := (hlim.eventually (Ioi_mem_nhds hx)).exists
  let V : Set (s → ℚ) := {v | R < ‖finiteVector s v‖}
  have hV : IsOpen V := isOpen_lt continuous_const (continuous_finiteVector s).norm
  have hxV : finiteCoordinates s x ∈ V := by
    change R < ‖finiteVector s (finiteCoordinates s x)‖
    rwa [finiteVector_finiteCoordinates]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hUV⟩ := exists_isClopen_mem_of_isOpen hV hxV
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy
  exact (hUV hy).trans_le (norm_finiteVector_le s y)

/-- Every nonempty clopen contains a nonempty clopen patch of arbitrarily large norm. -/
theorem exists_high_clopen_patch (U : Set CompleteErdosSpace) (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
      ∀ x ∈ W, R < ‖x.val‖ := by
  obtain ⟨x, hx, hnorm⟩ := exists_norm_gt_of_isClopen hU hne R
  obtain ⟨W, hW, hxW, hWh⟩ := exists_clopen_norm_gt hnorm
  exact ⟨U ∩ W, hU.inter hW, ⟨x, hx, hxW⟩, inter_subset_left, fun _ h ↦ hWh _ h.2⟩

/-- No sequence of nonempty clopen sets refines every nonempty clopen of complete Erdős space. -/
theorem no_countable_clopen_pi_base (H : ℕ → Set CompleteErdosSpace)
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set CompleteErdosSpace, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U :=
  exists_clopen_avoiding_countable_refinement (fun x ↦ ‖x.val‖)
    continuous_subtypeVal.norm 0 exists_high_clopen_patch H hH hne

end CompleteErdosSpace

namespace CompleteErdosInfinity

/-- The puncture of the dispersion extension is homeomorphic to complete Erdős space. -/
def punctureHomeomorph : CompleteErdosSpace ≃ₜ {z : CompleteErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv _ := ofErdos_injective (ofErdos_punctureRecover _)
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The puncture of the Polish dispersion extension has no countable clopen algebra pi-base. -/
theorem puncture_no_countable_clopen_pi_base
    (H : ℕ → Set {z : CompleteErdosInfinity // z ≠ point})
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set {z : CompleteErdosInfinity // z ≠ point},
      IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  let e := punctureHomeomorph
  obtain ⟨U, hU, hUn, hUH⟩ := CompleteErdosSpace.no_countable_clopen_pi_base
    (fun n ↦ e ⁻¹' H n) (fun n ↦ (hH n).preimage e.continuous)
    (fun n ↦ (hne n).preimage e.surjective)
  refine ⟨e.symm ⁻¹' U, hU.preimage e.symm.continuous, hUn.preimage e.symm.surjective, ?_⟩
  intro n hsub
  apply hUH n
  intro x hx
  have h := hsub hx
  simpa only [mem_preimage, e.symm_apply_apply] using h

end CompleteErdosInfinity

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ClosedClopenSeparation
section _Consolidated_013

/-!
# Closed subspaces and the clopen separation property

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

/-- A clopen set of a closed compact subspace extends to an ambient clopen set. -/
theorem exists_clopen_extension {K : Set X} (hK : IsClosed K) (C : Clopens K) :
    ∃ D : Clopens X, (Subtype.val : K → X) ⁻¹' (D : Set X) = (C : Set K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hC := C.isClosed.isCompact.image continuous_subtypeVal
  have hCc := C.isClopen.compl.isClosed.isCompact.image continuous_subtypeVal
  have hd : Subtype.val '' (C : Set K) ⊆ (Subtype.val '' (C : Set K)ᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hxy : y = x := Subtype.ext he
    exact hy (hxy.symm ▸ hx)
  obtain ⟨D, hCD, hDC⟩ := exists_clopen_between hC hCc.isClosed.isOpen_compl hd
  refine ⟨D, ?_⟩
  ext x
  constructor
  · intro hx
    by_contra hn
    exact hDC hx (mem_image_of_mem Subtype.val hn)
  · exact fun hx ↦ hCD (mem_image_of_mem Subtype.val hx)

/-- Countable clopen separation is inherited by closed subspaces of a compact
zero-dimensional Hausdorff space. -/
theorem CountableSeparation.closed {K : Set X} (h : CountableSeparation X)
    (hK : IsClosed K) : CountableSeparation K := by
  intro A B hd
  choose U hU using fun n ↦ exists_clopen_extension hK (A n)
  choose V hV using fun n ↦ exists_clopen_extension hK (B n)
  let L (n : ℕ) : Clopens X := ⟨(U n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (V i : Set X),
    (U n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (V i).isClopen)⟩
  let R (n : ℕ) : Clopens X := ⟨(V n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (U i : Set X),
    (V n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (U i).isClopen)⟩
  have hdis : Disjoint (⋃ n, (L n : Set X)) (⋃ n, (R n : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro n
    apply disjoint_iUnion_right.mpr
    intro m
    apply disjoint_left.mpr
    intro x hx hy
    rcases le_total n m with hnm | hmn
    · exact hy.2 (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hx.1⟩⟩)
    · exact hx.2 (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hy.1⟩⟩)
  have hAL (n : ℕ) : (A n : Set K) ⊆ Subtype.val ⁻¹' (L n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (U n : Set X) from (hU n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxB : x ∈ B i := by
        change x ∈ (B i : Set K)
        rw [← hV i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hx⟩) (mem_iUnion.mpr ⟨i, hxB⟩)
  have hBR (n : ℕ) : (B n : Set K) ⊆ Subtype.val ⁻¹' (R n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (V n : Set X) from (hV n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxA : x ∈ A i := by
        change x ∈ (A i : Set K)
        rw [← hU i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨i, hxA⟩) (mem_iUnion.mpr ⟨n, hx⟩)
  obtain ⟨C, hLC, hRC⟩ := h L R hdis
  refine ⟨⟨Subtype.val ⁻¹' (C : Set X), C.isClopen.preimage continuous_subtypeVal⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hLC (mem_iUnion.mpr ⟨n, hAL n hn⟩)
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hRC (mem_iUnion.mpr ⟨n, hBR n hn⟩)

end TopologyByExample.ClopenPatterns

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CoherentFirstLocal
section _Consolidated_014

/-!
# Local compactness from coherence and first countability

Given an ultrafilter missing its limit set, we use first countability to select a
sequence converging to two specified limits but with no term a cluster point.
Coherence then forces the limit set to be directed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]


namespace CoherentFirstLocal

private theorem avoid {V U : Set X} (h : WayBelowOpen V U) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ U, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C V := by
  let B := {W : Set X | IsOpen W ∧ Wᶜ ∈ f}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hn := hmiss x hx
    rw [clusterPt_iff_frequently] at hn
    push Not at hn
    obtain ⟨N, hN, hmiss⟩ := hn
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ x in (f : Filter X), ∀ W ∈ F, x ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  refine ⟨(⋃₀ F)ᶜ, ?_, (isOpen_sUnion fun W hw ↦ (hf hw).1).isClosed_compl,
    disjoint_left.mpr fun _ hx hy ↦ hx (hcov hy)⟩
  exact he.mono fun _ hx ⟨W, hw, hm⟩ ↦ hx W hw hm

private theorem avoid_compact {K : Set X} (h : IsCompact K) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C K := by
  refine avoid (V := K) ⟨subset_rfl, ?_⟩ f hmiss
  intro B ho hc
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hfin, hcov⟩ := h.elim_finite_subcover_image (c := id) ho hc
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hcov⟩

private theorem diagonal [FirstCountableTopology X] {f : Ultrafilter X} {K : Set X}
    (hk : K ∈ f) (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X))
    {x y : X} (hx : (f : Filter X) ≤ 𝓝 x) (hy : (f : Filter X) ≤ 𝓝 y) :
    ∃ s : ℕ → X, (∀ i, s i ∈ K) ∧ Tendsto s atTop (𝓝 x) ∧ Tendsto s atTop (𝓝 y) ∧
      ∀ i, ¬MapClusterPt (s i) atTop s := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
  let A := {S : Set X // S ∈ f}
  have choosePoint (i : ℕ) (S : A) : (S.val ∩ K ∩ (U i ∩ V i)).Nonempty := by
    have hm : S.val ∩ K ∩ (U i ∩ V i) ∈ (f : Filter X) :=
      inter_mem (inter_mem S.property hk) (inter_mem (hx (hu.mem i)) (hy (hv.mem i)))
    exact Filter.nonempty_of_mem hm
  choose p hp using choosePoint
  have avoidPoint (i : ℕ) (S : A) :
      ∃ C ∈ f, IsClosed C ∧ Disjoint C {p i S} := by
    refine avoid_compact isCompact_singleton f ?_
    rintro _ rfl
    exact hmiss _ (hp i S).1.2
  choose C hc hcl hd using avoidPoint
  let B : ℕ → A := Nat.rec ⟨univ, univ_mem⟩ fun i S ↦
    ⟨S.val ∩ C i S, inter_mem S.property (hc i S)⟩
  have hanti : Antitone (fun i ↦ (B i).val) :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  let s := fun i ↦ p i (B i)
  refine ⟨s, fun i ↦ (hp i _).1.2, hu.tendsto fun i ↦ (hp i _).2.1,
    hv.tendsto fun i ↦ (hp i _).2.2, fun i hi ↦ ?_⟩
  have hnh : (C i (B i))ᶜ ∈ 𝓝 (s i) := (hcl i _).isOpen_compl.mem_nhds fun h ↦
    disjoint_left.mp (hd i _) h (mem_singleton _)
  obtain ⟨j, hj, hji⟩ := ((mapClusterPt_iff_frequently.mp hi _ hnh).and_eventually
    (eventually_ge_atTop (i + 1))).exists
  exact hj ((show s j ∈ (B i).val ∩ C i (B i) from hanti hji (hp j (B j)).1.1).2)


/-- In a first-countable coherent space the limits of an ultrafilter are directed
whenever the limit set does not belong to the ultrafilter. -/
theorem directed_limits [FirstCountableTopology X] [CoherentSpace X] (f : Ultrafilter X)
    (hf : {p | ClusterPt p (f : Filter X)} ∉ f) :
    DirectedOn SpecLE {p | ClusterPt p (f : Filter X)} := by
  intro x hx y hy
  by_contra! hbad
  let K := saturation {x} ∩ saturation {y}
  have hk : IsCompact K := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
  obtain ⟨C, hc, hcl, hd⟩ := avoid_compact hk f (by
    intro z hz h
    obtain ⟨_, rfl, hxz⟩ := mem_saturation_iff.mp hz.1
    obtain ⟨_, rfl, hyz⟩ := mem_saturation_iff.mp hz.2
    exact hbad z h hxz hyz)
  obtain ⟨s, hs, htx, hty, hmiss⟩ := diagonal
    (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr hf) :
      C ∩ {p | ClusterPt p (f : Filter X)}ᶜ ∈ (f : Filter X))
    (fun _ h ↦ h.2) (Ultrafilter.clusterPt_iff.mp hx) (Ultrafilter.clusterPt_iff.mp hy)
  let A := fun p ↦ saturation (insert p (range s))
  have hcomp : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation htx.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hty.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcz⟩ := (hcomp.inter_right hcl).exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨⟨hall x i, hall y i⟩, (hs i).1⟩))
  have above (p : X) (hp : z ∈ A p) : z ∈ saturation {p} := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact mem_saturation_iff.mpr ⟨_, rfl, he⟩
    · exact (hmiss i (mapClusterPt_iff_frequently.mpr fun _ hu ↦
        mapClusterPt_iff_frequently.mp hcz _ ((specLE_iff_specializes.mp he) hu))).elim
  exact disjoint_left.mp hd hz.2 ⟨above x hz.1.1, above y hz.1.2⟩

/-- A first-countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [FirstCountableTopology X] [CoherentSpace X]
    [CoreCompactSpace X] [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    refine ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_iff_ultrafilter_le_nhds'.mpr ?_⟩
    intro f hf
    let D := {p | ClusterPt p (f : Filter X)}
    have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D := by
      by_contra! hmiss
      obtain ⟨C, hc, _, hd⟩ := avoid (way O h) f hmiss
      obtain ⟨z, hzc, hzk⟩ := Filter.nonempty_of_mem
        (inter_mem hc hf : C ∩ K ∈ (f : Filter X))
      exact disjoint_left.mp hd hzc hzk
    by_cases hd : D ∈ f
    · obtain ⟨z, hzk, hzd⟩ := Filter.nonempty_of_mem
        (inter_mem hf hd : K ∩ D ∈ (f : Filter X))
      exact ⟨z, hzk, Ultrafilter.clusterPt_iff.mp hzd⟩
    obtain ⟨p, _, hp⟩ := meet U ⟨ho, hw⟩
    obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩ (directed_limits f hd)
    have hc : IsClosed D := isClosed_setOfPred_clusterPt
    rw [hc.closure_eq] at hqc
    refine ⟨q, ?_, Ultrafilter.clusterPt_iff.mp hqc⟩
    intro O hO
    obtain ⟨z, hz, hzd⟩ := meet O hO
    exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O hO.1 hz

end CoherentFirstLocal

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CoherentTotallyDisconnected
section _Consolidated_015

/-!
# Coherent totally disconnected spaces have unique sequential limits

A totally disconnected space is `T₁`: a point and a point in its closure are joined by a path.
Suppose a sequence `u` converges to two distinct points `a` and `b`, and let `R` be its range
without `a` and `b`. For `B ⊆ R` the sets `B ∪ {a}` and `B ∪ {b}` are compact, and saturated
since the space is `T₁`, so by coherence their intersection `B` is compact. The set `R` is
infinite (otherwise the sequence would eventually equal both `a` and `b`), and as a subspace it is
Noetherian, since all its subsets are compact. It therefore contains an infinite set on which
every open set meeting it is cofinite; such a set is connected, which contradicts total
disconnectedness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoherentTotallyDisconnected

variable {X : Type*} [TopologicalSpace X]

/-- Totally disconnected spaces are `T₁`. -/
theorem t1Space_of_totallyDisconnectedSpace [TotallyDisconnectedSpace X] : T1Space X := by
  refine t1Space_iff_specializes_imp_eq.2 fun x y h ↦ ?_
  have hy : y ∈ connectedComponent x :=
    pathComponent_subset_component x (h.joinedIn (mem_univ x) (mem_univ y)).joined
  rw [totallyDisconnectedSpace_iff_connectedComponent_singleton.1 inferInstance x] at hy
  exact hy.symm

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 [T1Space X] (S : Set X) : IsSaturated S := by
  refine isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_
  have : x = y := by simpa [SpecLE] using hxy
  exact this ▸ hx

/-- A subset of the range of a sequence, together with a limit of the sequence, is compact. -/
theorem isCompact_insert_of_subset_range {u : ℕ → X} {a : X} (ha : Tendsto u atTop (𝓝 a))
    {B : Set X} (hB : B ⊆ range u) : IsCompact (insert a B) := by
  classical
  let v : ℕ → X := fun n ↦ if u n ∈ B then u n else a
  have hv : Tendsto v atTop (𝓝 a) := by
    refine (nhds_basis_opens a).tendsto_right_iff.2 fun U ⟨haU, hU⟩ ↦ ?_
    filter_upwards [ha.eventually (hU.mem_nhds haU)] with n hn
    by_cases h : u n ∈ B
    · simpa [v, h] using hn
    · simpa [v, h] using haU
  have heq : insert a B = insert a (range v) := by
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_insert _ _
      · obtain ⟨n, rfl⟩ := hB hx
        exact Or.inr ⟨n, by simp [v, hx]⟩
    · rintro (rfl | ⟨n, rfl⟩)
      · exact mem_insert _ _
      · by_cases h : u n ∈ B
        · simp [v, h]
        · simp [v, h]
  rw [heq]
  exact hv.isCompact_insert_range

/-- Coherent totally disconnected spaces have unique sequential limits. -/
theorem uniqueSequentialLimitsSpace [CoherentSpace X] [TotallyDisconnectedSpace X] :
    UniqueSequentialLimitsSpace X := by
  have := t1Space_of_totallyDisconnectedSpace (X := X)
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hab
  let R : Set X := range u \ {a, b}
  have hcpt : ∀ B ⊆ R, IsCompact B := by
    intro B hB
    have hBr : B ⊆ range u := fun x hx ↦ (hB hx).1
    have h := CoherentSpace.isCompact_inter _ _ (isCompact_insert_of_subset_range ha hBr)
      (isSaturated_of_t1 _) (isCompact_insert_of_subset_range hb hBr) (isSaturated_of_t1 _)
    have heq : insert a B ∩ insert b B = B := by
      ext x
      constructor
      · rintro ⟨rfl | hxa, rfl | hxb⟩
        · exact (hab rfl).elim
        · exact hxb
        · exact hxa
        · exact hxa
      · intro hx
        exact ⟨Or.inr hx, Or.inr hx⟩
    rwa [heq] at h
  have hRinf : R.Infinite := by
    intro hRfin
    have hev : ∀ c d : X, c ≠ d → (c = a ∧ d = b ∨ c = b ∧ d = a) →
        Tendsto u atTop (𝓝 c) → ∀ᶠ n in atTop, u n = c := by
      intro c d hcd hcab hc
      have hcl : IsClosed (R ∪ {d}) := (hRfin.union (finite_singleton d)).isClosed
      have hc' : c ∉ R ∪ {d} := by
        rintro (hcR | hcd')
        · rcases hcab with ⟨rfl, -⟩ | ⟨rfl, -⟩
          · exact hcR.2 (by simp)
          · exact hcR.2 (by simp)
        · exact hcd hcd'
      filter_upwards [hc.eventually (hcl.isOpen_compl.mem_nhds hc')] with n hn
      by_contra hne
      have hnd : u n ≠ d := fun h ↦ hn (Or.inr h)
      refine hn (Or.inl ⟨⟨n, rfl⟩, ?_⟩)
      rintro (h | h) <;> rcases hcab with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hne h
      · exact hnd h
      · exact hnd h
      · exact hne (by simpa using h)
    obtain ⟨n, hna, hnb⟩ := ((hev a b hab (Or.inl ⟨rfl, rfl⟩) ha).and
      (hev b a (Ne.symm hab) (Or.inr ⟨rfl, rfl⟩) hb)).exists
    exact hab (hna.symm.trans hnb)
  have : NoetherianSpace R := noetherianSpace_iff_isCompact.2 fun s ↦ by
    rw [Subtype.isCompact_iff]
    exact hcpt _ (by simp)
  obtain ⟨M, -, hM, hcof⟩ := InfiniteNoetherianSubset.exists_cofinite_subset R hRinf
  have := (isTotallyDisconnected_of_totallyDisconnectedSpace M)
    M subset_rfl (InfiniteNoetherianSubset.isPreconnected_of_cofinite hM hcof)
  exact hM (this.finite)

end TopologyByExample.CoherentTotallyDisconnected

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CollapseClopens
section _Consolidated_016

/-!
# Clopen separation after collapsing a P-set

Separators descend when they contain the entire exceptional fibre or avoid
it. A P-set allows a countable separator to be modified into one of these
two forms without losing either prescribed countable clopen union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A set containing or avoiding the entire exceptional fibre is saturated. -/
theorem preimage_image_of_saturated {F C : Set X} (hs : F ⊆ C ∨ F ⊆ Cᶜ) :
    collapse F ⁻¹' (collapse F '' C) = C := by
  apply Subset.antisymm _ (subset_preimage_image _ _)
  rintro x ⟨y, hy, he⟩
  by_cases hx : x ∈ F
  · have hyF : y ∈ F := by
      rw [← preimage_infty F]
      change collapse F y = ∞
      rw [he]
      simp [collapse, hx]
    exact hs.elim (fun h ↦ h hx) (fun h ↦ (h hyF hy).elim)
  · have he' : collapse F y = ((⟨x, hx⟩ : ↥(Fᶜ)) : Space F) := by
      simpa only [collapse, dite_eq_right hx] using he
    have hyx : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp he'
    exact hyx ▸ hy

/-- Saturated clopens descend to clopens of the quotient. -/
theorem isClopen_image [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F)
    (hn : F.Nonempty) (C : Clopens X) (hs : F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) :
    IsClopen (collapse F '' (C : Set X)) := by
  have hq := (isClosedMap hF).isQuotientMap (continuous hF) (surjective hn)
  have he := preimage_image_of_saturated hs
  refine ⟨isClosedMap hF _ C.isClosed, hq.isOpen_preimage.mp ?_⟩
  rw [he]
  exact C.isOpen

/-- Clopen separators can be chosen saturated when the exceptional fibre is a P-set. -/
theorem exists_saturated_separator [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X)
    (A B : ℕ → Clopens (Space F))
    (hd : Disjoint (⋃ n, (A n : Set (Space F))) (⋃ n, (B n : Set (Space F)))) :
    ∃ C : Clopens X, (collapse F ⁻¹' ⋃ n, (A n : Set (Space F))) ⊆ C ∧
      (collapse F ⁻¹' ⋃ n, (B n : Set (Space F))) ⊆ (C : Set X)ᶜ ∧
      (F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) := by
  let A' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (A n : Set (Space F)),
    (A n).isClopen.preimage (continuous hF)⟩
  let B' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (B n : Set (Space F)),
    (B n).isClopen.preimage (continuous hF)⟩
  have ha : (⋃ n, (A' n : Set X)) = collapse F ⁻¹' ⋃ n, (A n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hb : (⋃ n, (B' n : Set X)) = collapse F ⁻¹' ⋃ n, (B n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hd' : Disjoint (⋃ n, (A' n : Set X)) (⋃ n, (B' n : Set X)) := by
    rw [ha, hb]
    exact hd.preimage _
  obtain ⟨C, hAC, hBC⟩ := hS A' B' hd'
  rw [ha] at hAC
  rw [hb] at hBC
  by_cases hiA : ∞ ∈ ⋃ n, (A n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inl ?_⟩
    intro x hx
    apply hAC
    simpa [collapse, hx] using hiA
  by_cases hiB : ∞ ∈ ⋃ n, (B n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inr ?_⟩
    intro x hx
    apply hBC
    simpa [collapse, hx] using hiB
  obtain ⟨W, hFW, hW⟩ := hp.exists_clopen_avoiding hF.isCompact (fun n ↦ A' n ⊔ B' n) (by
    intro n
    apply disjoint_left.mpr
    intro x hx hxn
    have hc : collapse F x = ∞ := by simp [collapse, hx]
    rcases hxn with hn | hn
    · apply hiA
      exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage, hc] using hn⟩
    · apply hiB
      exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage, hc] using hn⟩)
  refine ⟨C ⊓ Wᶜ, ?_, ?_, Or.inr ?_⟩
  · intro x hx
    refine ⟨hAC hx, fun hxW ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact Set.disjoint_left.mp hW hxW (mem_iUnion.mpr ⟨n, Or.inl hn⟩)
  · intro x hx hxc
    exact hBC hx hxc.1
  · intro x hx hxc
    exact hxc.2 (hFW hx)

/-- Collapsing a nonempty closed P-set preserves countable clopen separation. -/
theorem countableSeparation [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hn : F.Nonempty) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X) : ClopenPatterns.CountableSeparation (Space F) := by
  intro A B hd
  obtain ⟨C, hAC, hBC, hs⟩ := exists_saturated_separator hF hp hS A B hd
  refine ⟨⟨collapse F '' (C : Set X), isClopen_image hF hn C hs⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hAC hy, rfl⟩
  · rintro y hy ⟨x, hx, rfl⟩
    exact hBC hy hx

end TopologyByExample.ClosedSetCollapse

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CompactPathlessCone
section _Consolidated_017

/-!
# Compact cones with a pathless height

Collapse the bottom fibre of a compact product to one point. The height map
descends continuously. Connectedness of the height connects every radial
fibre to the apex; total path disconnectedness of both factors prevents any
nonconstant path. Away from the apex the original product topology remains.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.SuslinCantorCone

variable (C : Type*) (H : Type*) [Bot H]

/-- The fibre that is collapsed to the apex. -/
def bottomFiber : Set (C × H) := {p | p.2 = ⊥}

/-- The compact cone as the one-point compactification of the remaining product. -/
abbrev Cone := ClosedSetCollapse.Space (bottomFiber C H)

/-- The natural collapse map. -/
abbrev collapse : C × H → Cone C H := ClosedSetCollapse.collapse (bottomFiber C H)

variable {C H}

/-- The height of the apex is bottom; all other points retain their height. -/
def height : Cone C H → H := OnePoint.rec ⊥ (fun p ↦ p.val.2)

@[simp] theorem height_infty : height (∞ : Cone C H) = ⊥ := rfl

@[simp] theorem height_coe (p : ↥(bottomFiber C H)ᶜ) : height (p : Cone C H) = p.val.2 := rfl

@[simp] theorem height_collapse (p : C × H) : height (collapse C H p) = p.2 := by
  unfold collapse ClosedSetCollapse.collapse
  split_ifs with hp
  · exact hp.symm
  · rfl

@[simp] theorem collapse_bot (c : C) : collapse C H (c, ⊥) = ∞ := by
  unfold collapse ClosedSetCollapse.collapse
  exact dite_eq_left rfl

theorem height_eq_bot_iff (p : Cone C H) : height p = ⊥ ↔ p = ∞ := by
  induction p using OnePoint.rec with
  | infty => simp
  | coe p => exact iff_of_false p.property (OnePoint.coe_ne_infty p)

variable [TopologicalSpace C] [TopologicalSpace H] [T2Space C] [T2Space H]

omit [T2Space C] in
/-- The bottom fibre is closed. -/
theorem isClosed_bottomFiber : IsClosed (bottomFiber C H) :=
  isClosed_singleton.preimage continuous_snd

/-- The collapse map is continuous. -/
theorem continuous_collapse : Continuous (collapse C H) :=
  ClosedSetCollapse.continuous isClosed_bottomFiber

variable [CompactSpace C] [CompactSpace H]

instance : LocallyCompactSpace ↥(bottomFiber C H)ᶜ :=
  ClosedSetCollapse.locallyCompact_compl isClosed_bottomFiber

instance : T2Space (Cone C H) := inferInstanceAs (T2Space (OnePoint ↥(bottomFiber C H)ᶜ))

/-- The height coordinate is continuous after the collapse. -/
theorem continuous_height [Nonempty C] : Continuous (height : Cone C H → H) := by
  have hs : (bottomFiber C H).Nonempty := ⟨(Classical.arbitrary C, ⊥), rfl⟩
  apply ((ClosedSetCollapse.isClosedMap isClosed_bottomFiber).isQuotientMap
    continuous_collapse (ClosedSetCollapse.surjective hs)).continuous_iff.mpr
  simpa only [Function.comp_def, height_collapse] using
    (continuous_snd : Continuous (Prod.snd : C × H → H))

omit [CompactSpace C] [CompactSpace H] in
/-- Each radial fibre is parametrized continuously by the height space. -/
theorem continuous_radial (c : C) : Continuous (fun h : H ↦ collapse C H (c, h)) :=
  continuous_collapse.comp (continuous_const.prodMk continuous_id)

instance [ConnectedSpace H] : ConnectedSpace (Cone C H) where
  toNonempty := ⟨∞⟩
  isPreconnected_univ := by
    apply isPreconnected_of_forall ∞
    intro z _
    induction z using OnePoint.rec with
    | infty =>
      exact ⟨{∞}, subset_univ _, mem_singleton _, mem_singleton _, isPreconnected_singleton⟩
    | coe p =>
      refine ⟨range (fun h : H ↦ collapse C H (p.val.1, h)), subset_univ _,
        ⟨⊥, collapse_bot _⟩, ⟨p.val.2, ?_⟩, isPreconnected_range (continuous_radial _)⟩
      exact ClosedSetCollapse.collapse_compl _ p

omit [CompactSpace C] [CompactSpace H] [T2Space C] in
/-- Local connectedness of a nondegenerate cone forces local connectedness of its base. -/
theorem locallyConnectedSpace_base [Nontrivial H] [LocallyConnectedSpace (Cone C H)] :
    LocallyConnectedSpace C := by
  let : LocallyConnectedSpace ↥(bottomFiber C H)ᶜ :=
    (OnePoint.isOpenEmbedding_coe (X := ↥(bottomFiber C H)ᶜ)).locallyConnectedSpace
  have ho : IsOpenMap (fun p : ↥(bottomFiber C H)ᶜ ↦ p.val.1) :=
    isOpenMap_fst.comp isClosed_bottomFiber.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
  have hs : Function.Surjective (fun p : ↥(bottomFiber C H)ᶜ ↦ p.val.1) := by
    obtain ⟨h, hh⟩ := exists_ne (⊥ : H)
    exact fun c ↦ ⟨⟨(c, h), hh⟩, rfl⟩
  exact (ho.isQuotientMap (continuous_fst.comp continuous_subtypeVal)
    hs).isCoinducing.locallyConnectedSpace

/-- A path with nonzero height avoids the apex throughout. -/
theorem joinedIn_complement [Nonempty C] [TotallyPathDisconnectedSpace H]
    {p q : ↥(bottomFiber C H)ᶜ} (h : Joined (p : Cone C H) (q : Cone C H)) :
    JoinedIn (range ((↑) : ↥(bottomFiber C H)ᶜ → Cone C H)) (p : Cone C H) (q : Cone C H) := by
  obtain ⟨γ⟩ := h
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  refine ⟨γ, fun t ↦ ?_⟩
  have hh : height (p : Cone C H) = height (γ t) := by
    have hj := (PathConnectedSpace.joined (0 : unitInterval) t).map γ.continuous
    rw [γ.source] at hj
    exact TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map continuous_height)
  induction he : γ t using OnePoint.rec with
  | infty =>
    rw [he] at hh
    exact (p.property hh).elim
  | coe r => exact ⟨r, rfl⟩

instance [Nonempty C] [TotallyPathDisconnectedSpace C] [TotallyPathDisconnectedSpace H] :
    TotallyPathDisconnectedSpace (Cone C H) := by
  constructor
  intro z w hj
  have hh := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map continuous_height)
  induction z using OnePoint.rec with
  | infty => exact ((height_eq_bot_iff w).mp hh.symm).symm
  | coe p =>
    induction w using OnePoint.rec with
    | infty => exact (p.property hh).elim
    | coe q =>
      have hji : JoinedIn ((↑) '' (univ : Set ↥(bottomFiber C H)ᶜ))
          (p : Cone C H) (q : Cone C H) := by
        simpa only [image_univ] using joinedIn_complement hj
      have hpq := (OnePoint.isOpenEmbedding_coe.isEmbedding.isInducing.joinedIn_image
        (mem_univ p) (mem_univ q)).mp hji
      have hc := TotallyPathDisconnectedSpace.eq_of_joined _ _
        (hpq.joined.map (continuous_fst.comp continuous_subtypeVal))
      exact congrArg ((↑) : ↥(bottomFiber C H)ᶜ → Cone C H) (Subtype.ext (Prod.ext hc hh))

/-- A nontrivial locally connected height excludes biconnectedness. -/
theorem not_biconnectedSpace [Nonempty C] [Nontrivial H] [ConnectedSpace H]
    [LocallyConnectedSpace H] : ¬BiconnectedSpace (Cone C H) := by
  intro h
  let := h
  obtain ⟨s, t, hst⟩ := exists_pair_ne H
  have he := BiconnectedSpace.eq_of_continuous (continuous_radial (Classical.arbitrary C)) s t
  exact hst (by simpa only [height_collapse] using congrArg height he)

/-- Perfect normality descends from a compact product with a second-countable base. -/
theorem perfectlyNormalSpace [Nonempty C] [SecondCountableTopology C]
    [PerfectlyNormalSpace C] [PerfectlyNormalSpace H] : PerfectlyNormalSpace (Cone C H) := by
  let : PerfectlyNormalSpace (C × H) := perfectlyNormalSpace_prod
  exact perfectlyNormalSpace_image continuous_collapse
    (ClosedSetCollapse.surjective ⟨(Classical.arbitrary C, ⊥), rfl⟩)

end TopologyByExample.SuslinCantorCone

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.ComplementTopologyDispersion
section _Consolidated_018

/-!
# Connected partitions in cofinite, cocountable and ultrafilter topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem not_biconnected_of_preconnected_ranges [Infinite X]
    (hc : ∀ f : X ↪ X, IsPreconnected (range f)) : ¬ BiconnectedSpace X := by
  obtain ⟨e⟩ : Nonempty (X ⊕ X ≃ X) := by
    rw [← Cardinal.eq, ← Cardinal.add_def, Cardinal.add_mk_eq_self]
  let f := (Function.Embedding.inl : X ↪ X ⊕ X).trans e.toEmbedding
  let g := (Function.Embedding.inr : X ↪ X ⊕ X).trans e.toEmbedding
  have hs (h : X ↪ X) (hl : (range h).Subsingleton) : False := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    exact hab (h.injective (hl (mem_range_self a) (mem_range_self b)))
  apply not_biconnectedSpace_of_partition (hc f) (hc g) _ _ (hs f) (hs g)
  · apply Set.disjoint_left.mpr
    rintro _ ⟨a, rfl⟩ ⟨b, h⟩
    exact Sum.inr_ne_inl (e.injective h)
  · apply eq_univ_of_forall
    intro x
    obtain ⟨a | b, rfl⟩ := e.surjective x
    · exact Or.inl (mem_range_self a)
    · exact Or.inr (mem_range_self b)

/-- If every nonempty open set has finite complement, an infinite space is not biconnected. -/
theorem not_biconnected_of_finite_complements [Infinite X]
    (h : ∀ u : Set X, IsOpen u → u.Nonempty → uᶜ.Finite) : ¬ BiconnectedSpace X := by
  apply not_biconnected_of_preconnected_ranges
  intro f
  apply IsPreirreducible.isPreconnected
  intro u v hu hv hu' hv'
  have hc := (h u hu (hu'.mono inter_subset_right)).union (h v hv (hv'.mono inter_subset_right))
  by_contra hn
  apply (infinite_range_of_injective f.injective)
  apply hc.subset
  intro x hx
  by_contra hr
  exact hn ⟨x, hx, by simpa using hr⟩

/-- If every nonempty open set has countable complement, an uncountable space is not biconnected. -/
theorem not_biconnected_of_countable_complements [Uncountable X]
    (h : ∀ u : Set X, IsOpen u → u.Nonempty → uᶜ.Countable) : ¬ BiconnectedSpace X := by
  apply not_biconnected_of_preconnected_ranges
  intro f
  apply IsPreirreducible.isPreconnected
  intro u v hu hv hu' hv'
  have hc := (h u hu (hu'.mono inter_subset_right)).union (h v hv (hv'.mono inter_subset_right))
  by_contra hn
  have hr : (range f).Countable := hc.mono fun x hx ↦ by
    by_contra hmem
    exact hn ⟨x, hx, by simpa using hmem⟩
  exact not_countable_iff.mpr ‹Uncountable X› (hr.preimage f.injective |> fun h ↦
    countable_univ_iff.mp (by simpa using h))

/-- The cofinite topology on an infinite set is not biconnected. -/
theorem CofiniteTopology.not_biconnected {Y : Type*} [Infinite Y] :
    ¬ BiconnectedSpace (_root_.CofiniteTopology Y) := by
  let : Infinite (_root_.CofiniteTopology Y) := .of_injective _ _root_.CofiniteTopology.of.injective
  exact not_biconnected_of_finite_complements fun _ hu ↦ _root_.CofiniteTopology.isOpen_iff.mp hu

/-- The cocountable topology on an uncountable set is not biconnected. -/
theorem CocountableTopology.not_biconnected {Y : Type*} [Uncountable Y] :
    ¬ BiconnectedSpace (CocountableTopology Y) := by
  let : Uncountable (CocountableTopology Y) := (of (X := Y)).injective.uncountable
  exact not_biconnected_of_countable_complements fun _ hu ↦ isOpen_iff.mp hu

namespace UltrafilterTopology

variable {F : Ultrafilter ℕ}

/-- A set outside the ultrafilter induces the discrete topology. -/
private theorem discrete_of_notMem {s : Set (UltrafilterTopology F)} (hs : s ∉ filter F) :
    DiscreteTopology s := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  have hc : sᶜ ∈ filter F := Ultrafilter.compl_mem_iff_notMem.mpr hs
  have ho : IsOpen (insert (x : UltrafilterTopology F) sᶜ) :=
    isOpen_iff.mpr (Or.inl (mem_of_superset hc (subset_insert _ _)))
  convert ho.preimage continuous_subtypeVal using 1
  ext y
  simp [Subtype.ext_iff]

/-- The topology of any ultrafilter is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (UltrafilterTopology F) := by
  let : PreirreducibleSpace (UltrafilterTopology F) := preirreducibleSpace
  refine { toPreconnectedSpace := inferInstance, partition_subsingleton := ?_ }
  intro s t hs ht hd _
  have sub {a : Set (UltrafilterTopology F)} (ha : a ∉ filter F) (hac : IsPreconnected a) :
      a.Subsingleton := by
    let := discrete_of_notMem ha
    exact (totallyDisconnectedSpace_subtype_iff.mp inferInstance) _ subset_rfl hac
  by_cases h : s ∈ filter F
  · exact Or.inr (sub (fun ht ↦
      (Ultrafilter.nonempty_of_mem (inter_mem h ht)).ne_empty
        (Set.disjoint_iff_inter_eq_empty.mp hd))
      ht)
  · exact Or.inl (sub h hs)

/-- No point disperses a free ultrafilter topology. -/
theorem not_hasDispersionPoint (hF : (F : Filter ℕ) ≤ cofinite) :
    ¬ HasDispersionPoint (UltrafilterTopology F) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let s := ({p}ᶜ : Set (UltrafilterTopology F))
  have hs : s ∈ filter F := Ultrafilter.compl_mem_iff_notMem.mpr
    (notMem_filter_of_finite hF (finite_singleton p))
  have hc : IsPreirreducible s := by
    intro u v hu hv hsu hsv
    exact Ultrafilter.nonempty_of_mem (inter_mem hs (inter_mem
      (mem_filter_of_isOpen hu (hsu.mono inter_subset_right))
      (mem_filter_of_isOpen hv (hsv.mono inter_subset_right))))
  have hsub := hp s subset_rfl hc.isPreconnected
  exact notMem_filter_of_finite hF hsub.finite hs

end UltrafilterTopology

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CompletelyNormalConnectedScattered
section _Consolidated_019

/-!
# Strong connectedness of completely normal, connected, scattered spaces

This file proves in ZFC that every completely normal, connected, scattered topological space is
strongly connected.

The proof defines the open set `U` of points possessing an open neighbourhood on which every
continuous real-valued function is constant. By Urysohn's lemma and connectedness, `U` contains no
nonempty closed subset of `X` whenever `U ≠ univ`. If `U ≠ univ`, scatteredness supplies a point
`p ∈ Uᶜ` isolated in `Uᶜ`, and complete normality applied to the separated pair `{p}` and
`Oᶜ \ closure {p}` yields an open neighbourhood `W` of `p` with `closure W ⊆ U ∪ closure {p}`.
Any continuous `g : C(X, ℝ)` taking a value `g z ≠ g p` at some `z ∈ W` would produce the nonempty
closed subset `closure W ∩ g ⁻¹' {g z} ⊆ U`, a contradiction. Hence `p ∈ U`, forcing `U = univ`,
so every continuous real-valued function on `X` is locally constant and thus constant.

## Main statements

* `stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal space, every open neighbourhood `O` of a point `p` contains an open
neighbourhood `W` of `p` with `closure W ⊆ O ∪ closure {p}`. -/
private theorem exists_open_closure_subset_union_closure_singleton [CompletelyNormalSpace X]
    {p : X} {O : Set X} (hO : IsOpen O) (hpO : p ∈ O) :
    ∃ W : Set X, IsOpen W ∧ p ∈ W ∧ W ⊆ O ∧ closure W ⊆ O ∪ closure ({p} : Set X) := by
  let A : Set X := Oᶜ \ closure ({p} : Set X)
  have hdisjAp : Disjoint (closure A) ({p} : Set X) := by
    rw [Set.disjoint_singleton_right]
    intro hpcl
    obtain ⟨a, haO, haA⟩ := mem_closure_iff.mp hpcl O hO hpO
    exact haA.1 haO
  have hdisjpA : Disjoint A (closure ({p} : Set X)) := by
    rw [Set.disjoint_left]
    intro a haA
    exact haA.2
  obtain ⟨G, W₀, hG, hW₀, hAG, hpW₀, hGW₀⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hdisjAp hdisjpA)
  let W : Set X := W₀ ∩ O
  refine ⟨W, hW₀.inter hO, ⟨hpW₀ (mem_singleton p), hpO⟩, inter_subset_right, ?_⟩
  intro y hycl
  by_cases hyO : y ∈ O
  · exact Or.inl hyO
  · right
    by_contra hyncl
    have hyG : y ∈ G := hAG ⟨hyO, hyncl⟩
    obtain ⟨w, hwG, hwW⟩ := mem_closure_iff.mp hycl G hG hyG
    exact hGW₀.le_bot ⟨hwG, hwW.1⟩

/-- Every completely normal, connected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace
    [CompletelyNormalSpace X] [PreconnectedSpace X] [ScatteredSpace X] :
    StronglyConnectedSpace X := by
  let U : Set X :=
    {x : X | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ g : C(X, ℝ), ∀ y ∈ V, g y = g x}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨V, hV, hxV, hVc⟩
    refine ⟨V, fun y hyV ↦ ⟨V, hV, hyV, fun g z hzV ↦ (hVc g z hzV).trans (hVc g y hyV).symm⟩,
      hV, hxV⟩
  have hno_closed : ∀ K : Set X, IsClosed K → K.Nonempty → K ⊆ U → U = univ := by
    intro K hK hKne hKU
    by_contra hUne
    have hUc_ne : Uᶜ.Nonempty := nonempty_compl.mpr hUne
    have hdisj : Disjoint K Uᶜ := disjoint_compl_right.mono_left hKU
    obtain ⟨g, hg0, hg1, -⟩ :=
      exists_continuous_zero_one_of_isClosed hK hU_open.isClosed_compl hdisj
    let C : Set X := g ⁻¹' {0}
    have hC_closed : IsClosed C := isClosed_singleton.preimage g.continuous
    have hC_open : IsOpen C := by
      rw [isOpen_iff_forall_mem_open]
      intro y hyC
      have hyU : y ∈ U := by
        by_contra hyUc
        have h1 : g y = 1 := hg1 hyUc
        have h0 : g y = 0 := hyC
        norm_num [h0] at h1
      obtain ⟨V, hV, hyV, hVc⟩ := hyU
      refine ⟨V, fun z hzV ↦ ?_, hV, hyV⟩
      change g z = 0
      exact (hVc g z hzV).trans hyC
    rcases isClopen_iff.mp ⟨hC_closed, hC_open⟩ with hemp | huniv
    · obtain ⟨k, hkK⟩ := hKne
      have hkC : k ∈ C := hg0 hkK
      rw [hemp] at hkC
      exact hkC
    · obtain ⟨q, hqUc⟩ := hUc_ne
      have hqC : q ∈ C := huniv.symm ▸ mem_univ q
      have h1 : g q = 1 := hg1 hqUc
      have h0 : g q = 0 := hqC
      norm_num [h0] at h1
  have hU_univ : U = univ := by
    by_contra hUne
    obtain ⟨p, hpUc, V, hV, hVUc⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ (nonempty_compl.mpr hUne)
    obtain ⟨O, hOV, hOo, hpO⟩ := mem_nhds_iff.mp hV
    have hOsub : O ⊆ U ∪ {p} := by
      intro y hyO
      by_cases hyU : y ∈ U
      · exact Or.inl hyU
      · exact Or.inr (mem_singleton_iff.mp (hVUc ⟨hOV hyO, hyU⟩))
    obtain ⟨W, hWo, hpW, hWO, hWcl⟩ :=
      exists_open_closure_subset_union_closure_singleton hOo hpO
    have hWconst : ∀ g : C(X, ℝ), ∀ z ∈ W, g z = g p := by
      intro g z hzW
      by_contra hne
      let K : Set X := closure W ∩ g ⁻¹' {g z}
      have hK_closed : IsClosed K :=
        isClosed_closure.inter (isClosed_singleton.preimage g.continuous)
      have hK_ne : K.Nonempty := ⟨z, subset_closure hzW, rfl⟩
      have hK_sub : K ⊆ U := by
        intro y ⟨hycl, hyg⟩
        rcases hWcl hycl with hyO | hyclp
        · rcases hOsub hyO with hyU | rfl
          · exact hyU
          · exact (hne hyg.symm).elim
        · have hclp_sub : closure ({p} : Set X) ⊆ g ⁻¹' {g p} :=
            closure_minimal (singleton_subset_iff.mpr rfl)
              (isClosed_singleton.preimage g.continuous)
          have hgp : g y = g p := hclp_sub hyclp
          exact (hne (hyg.symm.trans hgp)).elim
      exact hUne (hno_closed K hK_closed hK_ne hK_sub)
    exact hpUc ⟨W, hWo, hpW, hWconst⟩
  refine ⟨fun g x y ↦ ?_⟩
  have hloc : IsLocallyConstant g := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro a
    have haU : a ∈ U := hU_univ.symm ▸ mem_univ a
    obtain ⟨V, hV, haV, hVc⟩ := haU
    filter_upwards [hV.mem_nhds haV] with b hbV
    exact hVc g b hbV
  exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ x) (mem_univ y)

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ContinuumwiseDenseSets
section _Consolidated_020

/-!
# Countable linear covers and continuumwise density

A countable cover by compact sets continuously injected into the real line
provides an actual countable set meeting every nondegenerate subcontinuum.
Baire category finds one cover member with relative interior in the
subcontinuum; boundary bumping finds a smaller nondegenerate connected set
inside it. Its real coordinate contains an interval and hence a rational.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A countable compact cover with an injective continuous real coordinate on each piece. -/
structure CountableLinearCover (X : Type*) [TopologicalSpace X] where
  /-- The compact pieces. -/
  piece : ℕ → Set X
  /-- Each piece is compact. -/
  compact : ∀ n, IsCompact (piece n)
  /-- The pieces cover the space. -/
  covers : ∀ x, ∃ n, x ∈ piece n
  /-- A continuous real coordinate on each piece. -/
  coordinate : ∀ n, C(piece n, ℝ)
  /-- Each coordinate distinguishes the points of its piece. -/
  injective : ∀ n, Function.Injective (coordinate n)

/-- A compact space with an injective real coordinate has a one-piece linear cover. -/
def CountableLinearCover.ofRealInjection {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (g : C(X, ℝ)) (hg : Function.Injective g) : CountableLinearCover X where
  piece _ := univ
  compact _ := isCompact_univ
  covers _ := ⟨0, mem_univ _⟩
  coordinate _ := g.comp ⟨Subtype.val, continuous_subtypeVal⟩
  injective _ := hg.comp Subtype.val_injective

namespace CountableLinearCover

variable {X : Type*} [MetricSpace X] (D : CountableLinearCover X)

/-- Points with rational coordinate in at least one compact piece. -/
def rationalSet : Set X :=
  ⋃ n, Subtype.val '' ((D.coordinate n) ⁻¹' range (fun q : ℚ ↦ (q : ℝ)))

/-- Injectivity of the coordinates makes the rational-coordinate set countable. -/
theorem countable_rationalSet : D.rationalSet.Countable :=
  countable_iUnion fun n ↦ ((countable_range (fun q : ℚ ↦ (q : ℝ))).preimage
    (D.injective n)).image Subtype.val

/-- Rational-coordinate points meet every nondegenerate subcontinuum. -/
theorem rationalSet_meets_subcontinuum {S : Set X} (hSc : IsCompact S)
    (hS : IsPreconnected S) (hSn : ¬S.Subsingleton) : (S ∩ D.rationalSet).Nonempty := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  obtain ⟨a₀, ha₀, b₀, hb₀, hab₀⟩ := Set.not_subsingleton_iff.mp hSn
  let : Nontrivial S := ⟨⟨⟨a₀, ha₀⟩, ⟨b₀, hb₀⟩,
    fun he ↦ hab₀ (congrArg Subtype.val he)⟩⟩
  let : ConnectedSpace S := ⟨inferInstance⟩
  have hclosed (n : ℕ) : IsClosed (Subtype.val ⁻¹' D.piece n : Set S) :=
    (D.compact n).isClosed.preimage continuous_subtypeVal
  have hcover : (⋃ n, Subtype.val ⁻¹' D.piece n : Set S) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨n, hn⟩ := D.covers z.val
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨n, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds ha)
  obtain ⟨b, hba⟩ := exists_ne a
  have hab : 0 < dist a b := dist_pos.mpr hba.symm
  let r := min (ε / 2) (dist a b / 2)
  have hr : 0 < r := lt_min (half_pos hε) (half_pos hab)
  have hre : r < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hrb : r < dist a b := (min_le_right _ _).trans_lt (half_lt_self hab)
  obtain ⟨C, hC, hCc, hCn⟩ := exists_nontrivial_preconnected_closedBall a b hr hrb
  have hmem (z : C) : z.val.val ∈ D.piece n := by
    change z.val ∈ Subtype.val ⁻¹' D.piece n
    apply interior_subset
    apply hball
    exact (Metric.mem_closedBall.mp (hC z.property)).trans_lt hre
  let j : C → D.piece n := fun z ↦ ⟨z.val.val, hmem z⟩
  have hj : Continuous j :=
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  let g : C → ℝ := fun z ↦ D.coordinate n (j z)
  have hg : Continuous g := (D.coordinate n).continuous.comp hj
  have hginj : Function.Injective g := by
    intro z w he
    exact Subtype.ext (Subtype.ext
      (congrArg (fun t : D.piece n ↦ t.val) (D.injective n he)))
  let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
  obtain ⟨u, hu, v, hv, huv⟩ := Set.not_subsingleton_iff.mp hCn
  let u' : C := ⟨u, hu⟩
  let v' : C := ⟨v, hv⟩
  have hne : g u' ≠ g v' := fun he ↦ huv (congrArg Subtype.val (hginj he))
  have hrat : ∃ z : C, ∃ q : ℚ, g z = q := by
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨q, huq, hqv⟩ := exists_rat_btwn hlt
      obtain ⟨z, hz⟩ := (isPreconnected_range hg).Icc_subset
        (mem_range_self u') (mem_range_self v') ⟨huq.le, hqv.le⟩
      exact ⟨z, q, hz⟩
    · obtain ⟨q, hvq, hqu⟩ := exists_rat_btwn hlt
      obtain ⟨z, hz⟩ := (isPreconnected_range hg).Icc_subset
        (mem_range_self v') (mem_range_self u') ⟨hvq.le, hqu.le⟩
      exact ⟨z, q, hz⟩
  obtain ⟨z, q, hz⟩ := hrat
  exact ⟨z.val.val, z.val.property,
    mem_iUnion.mpr ⟨n, j z, ⟨q, hz.symm⟩, rfl⟩⟩

include D in
/-- A countable compact linear cover constructs a countable continuumwise-dense set. -/
theorem exists_countable_meets_subcontinua : ∃ E : Set X, E.Countable ∧
    ∀ S : Set X, IsCompact S → IsPreconnected S → ¬S.Subsingleton → (S ∩ E).Nonempty :=
  ⟨D.rationalSet, D.countable_rationalSet, fun _ hSc hS hSn ↦
    D.rationalSet_meets_subcontinuum hSc hS hSn⟩

end CountableLinearCover
end TopologyByExample

end
end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
section _Consolidated_021

/-!
# Core-compact P-spaces are locally connected

Fix an open set `U` and call `C ⊆ U` *relatively clopen* if `C` and `U \ C` are open. In a
P-space relatively clopen sets are closed under countable intersections. Two points of `U` are
equivalent if every relatively clopen set contains both or neither.

If `x ∈ W ≪ U`, only finitely many classes meet `W`: given points `y i ∈ W` in pairwise distinct
classes, countable intersections produce pairwise disjoint relatively clopen sets `E i ∋ y i`, and
the `E i` together with the open set `U \ ⋃ i, E i` cover `U` with no finite subfamily covering
`W`. Hence the class of `x` contains the open set cut out of `W` by finitely many relatively
clopen sets. So every class is open; each class is then relatively clopen and connected, and the
space is locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CoreCompactPSpace

variable {X : Type*} [TopologicalSpace X]

/-- `C` is a relatively clopen subset of `U`. -/
def RelClopen (U C : Set X) : Prop := C ⊆ U ∧ IsOpen C ∧ IsOpen (U \ C)

/-- The class of `y` in `U`: points of `U` lying in the same relatively clopen sets as `y`. -/
def cls (U : Set X) (y : X) : Set X := {z | z ∈ U ∧ ∀ C, RelClopen U C → (y ∈ C ↔ z ∈ C)}

/-- `U` is relatively clopen in itself. -/
theorem relClopen_self {U : Set X} (hU : IsOpen U) : RelClopen U U :=
  ⟨subset_rfl, hU, by simp⟩

/-- The relative complement of a relatively clopen set is relatively clopen. -/
theorem RelClopen.diff {U C : Set X} (h : RelClopen U C) : RelClopen U (U \ C) :=
  ⟨sdiff_subset, h.2.2, by rw [sdiff_sdiff_cancel_left h.1]; exact h.2.1⟩

/-- In a P-space relatively clopen sets are closed under countable intersections. -/
theorem RelClopen.iInter [PSpace X] {U : Set X} {C : ℕ → Set X} (h : ∀ n, RelClopen U (C n)) :
    RelClopen U (⋂ n, C n) :=
  ⟨iInter_subset_of_subset 0 (h 0).1, PSpace.isOpen_iInter _ fun n ↦ (h n).2.1,
    by rw [sdiff_iInter]; exact isOpen_iUnion fun n ↦ (h n).2.2⟩

/-- A point of `U` lies in its own class. -/
theorem mem_cls_self {U : Set X} {y : X} (hy : y ∈ U) : y ∈ cls U y :=
  ⟨hy, fun _ _ ↦ Iff.rfl⟩

/-- Classes are subsets of `U`. -/
theorem cls_subset (U : Set X) (y : X) : cls U y ⊆ U := fun _ h ↦ h.1

/-- The class of a member of a class is that class. -/
theorem cls_eq_of_mem {U : Set X} {y z : X} (hz : z ∈ cls U y) : cls U z = cls U y := by
  ext w
  exact ⟨fun h ↦ ⟨h.1, fun C hC ↦ (hz.2 C hC).trans (h.2 C hC)⟩,
    fun h ↦ ⟨h.1, fun C hC ↦ (hz.2 C hC).symm.trans (h.2 C hC)⟩⟩

/-- Points in different classes are separated by a relatively clopen set. -/
theorem exists_sep {U : Set X} {y z : X} (hy : y ∈ U) (hz : z ∈ U) (h : cls U y ≠ cls U z) :
    ∃ C, RelClopen U C ∧ y ∈ C ∧ z ∉ C := by
  by_contra hne
  push Not at hne
  refine h (cls_eq_of_mem (U := U) (y := y) (z := z) ⟨hz, fun C hC ↦ ⟨hne C hC, fun hzC ↦ ?_⟩⟩).symm
  by_contra hyC
  exact (hne _ hC.diff ⟨hy, hyC⟩).2 hzC

/-- No sequence in a set way below `U` meets infinitely many pairwise distinct classes. -/
theorem not_pairwise_sep [PSpace X] {U W : Set X} (hU : IsOpen U) (hW : WayBelowOpen W U)
    (y : ℕ → X) (hyW : ∀ n, y n ∈ W)
    (hsep : ∀ i j, i ≠ j → ∃ C, RelClopen U C ∧ y i ∈ C ∧ y j ∉ C) : False := by
  have hyU : ∀ n, y n ∈ U := fun n ↦ hW.1 (hyW n)
  have hC : ∀ i j, ∃ C, RelClopen U C ∧ y i ∈ C ∧ (i ≠ j → y j ∉ C) := by
    intro i j
    by_cases hij : i = j
    · exact ⟨U, relClopen_self hU, hyU i, fun h ↦ (h hij).elim⟩
    · obtain ⟨C, h1, h2, h3⟩ := hsep i j hij
      exact ⟨C, h1, h2, fun _ ↦ h3⟩
  choose C hCr hCi hCj using hC
  let D : ℕ → Set X := fun i ↦ ⋂ j, C i j
  have hD : ∀ i, RelClopen U (D i) := fun i ↦ RelClopen.iInter (hCr i)
  have hDi : ∀ i, y i ∈ D i := fun i ↦ mem_iInter.2 (hCi i)
  have hDj : ∀ i j, i ≠ j → y j ∉ D i := fun i j h hm ↦ hCj i j h (mem_iInter.1 hm j)
  let G : ℕ → ℕ → Set X := fun i k ↦ if k < i then U \ D k else D i
  let E : ℕ → Set X := fun i ↦ ⋂ k, G i k
  have hG : ∀ i k, RelClopen U (G i k) := by
    intro i k
    by_cases h : k < i
    · simpa [G, h] using (hD k).diff
    · simpa [G, h] using hD i
  have hE : ∀ i, RelClopen U (E i) := fun i ↦ RelClopen.iInter (hG i)
  have hyE : ∀ i, y i ∈ E i := by
    intro i
    refine mem_iInter.2 fun k ↦ ?_
    by_cases h : k < i
    · simpa [G, h] using ⟨hyU i, hDj k i (Nat.ne_of_lt h)⟩
    · simpa [G, h] using hDi i
  have hEsub : ∀ i k, E i ⊆ G i k := fun i k ↦ iInter_subset _ k
  have hdisj : ∀ i j, i < j → Disjoint (E i) (E j) := by
    intro i j hij
    refine Set.disjoint_left.2 fun z hzi hzj ↦ ?_
    have h1 : z ∈ D i := by simpa [G] using hEsub i i hzi
    have h2 : z ∈ U \ D i := by simpa [G, hij] using hEsub j i hzj
    exact h2.2 h1
  have hEinj : ∀ i j, E i = E j → i = j := by
    intro i j h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact Set.disjoint_left.1 (hdisj i j hlt) (hyE i) (h ▸ hyE i)
    · exact Set.disjoint_left.1 (hdisj j i hlt) (h ▸ hyE i) (hyE i)
  let R : Set X := U \ ⋃ i, E i
  have hR : IsOpen R := by
    have : R = ⋂ i, U \ E i := sdiff_iUnion _ _
    rw [this]
    exact PSpace.isOpen_iInter _ fun i ↦ (hE i).2.2
  obtain ⟨ℱ, hℱ, hfin, hcov⟩ := hW.2 (insert R (range E))
    (by
      rintro V (rfl | ⟨i, rfl⟩)
      · exact hR
      · exact (hE i).2.1)
    (by
      intro z hz
      by_cases h : z ∈ ⋃ i, E i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 h
        exact mem_sUnion.2 ⟨E i, mem_insert_of_mem _ ⟨i, rfl⟩, hi⟩
      · exact mem_sUnion.2 ⟨R, mem_insert _ _, hz, h⟩)
  have hpre : (E ⁻¹' ℱ).Finite := hfin.preimage fun i _ j _ h ↦ hEinj i j h
  obtain ⟨i, hi⟩ := hpre.infinite_compl.nonempty
  obtain ⟨V, hVℱ, hV⟩ := mem_sUnion.1 (hcov (hyW i))
  rcases hℱ hVℱ with rfl | ⟨j, rfl⟩
  · exact hV.2 (mem_iUnion.2 ⟨i, hyE i⟩)
  · have hij : i ≠ j := fun h ↦ hi (h ▸ hVℱ)
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact Set.disjoint_left.1 (hdisj i j hlt) (hyE i) hV
    · exact Set.disjoint_left.1 (hdisj j i hlt) hV (hyE i)

/-- Every class contains an open neighbourhood of each of its points. -/
theorem exists_open_subset_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) : ∃ N, IsOpen N ∧ x ∈ N ∧ N ⊆ cls U x := by
  obtain ⟨W, hWo, hxW, hW⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hx
  let T : Set (Set X) := cls U '' W
  have hT : T.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding T hinf
    have hrep : ∀ n, ∃ y ∈ W, cls U y = (e n : Set X) := fun n ↦ (e n).property
    choose y hyW hyc using hrep
    refine not_pairwise_sep hU hW y hyW fun i j hij ↦ exists_sep (hW.1 (hyW i)) (hW.1 (hyW j)) ?_
    rw [hyc, hyc]
    exact fun h ↦ hij (e.injective (Subtype.ext h))
  have hsepT : ∀ t : Set X, ∃ C, t ∈ T → t ≠ cls U x →
      RelClopen U C ∧ x ∈ C ∧ ∀ z ∈ t, z ∉ C := by
    intro t
    by_cases ht : t ∈ T ∧ t ≠ cls U x
    · obtain ⟨⟨y, hyW, rfl⟩, hne⟩ := ht
      obtain ⟨C, hC, hxC, hyC⟩ := exists_sep hx (hW.1 (hyW)) (Ne.symm hne)
      exact ⟨C, fun _ _ ↦ ⟨hC, hxC, fun z hz hzC ↦ hyC ((hz.2 C hC).2 hzC)⟩⟩
    · exact ⟨univ, fun h1 h2 ↦ (ht ⟨h1, h2⟩).elim⟩
  choose C hC using hsepT
  have hT' : {t ∈ T | t ≠ cls U x}.Finite := hT.subset fun _ h ↦ h.1
  refine ⟨W ∩ ⋂ t ∈ {t ∈ T | t ≠ cls U x}, C t,
    hWo.inter (hT'.isOpen_biInter fun t ht ↦ (hC t ht.1 ht.2).1.2.1),
    ⟨hxW, mem_iInter₂.2 fun t ht ↦ (hC t ht.1 ht.2).2.1⟩, ?_⟩
  rintro z ⟨hzW, hzC⟩
  by_contra hz
  have hne : cls U z ≠ cls U x := fun h ↦ hz (h ▸ mem_cls_self (hW.1 hzW))
  have hmem : cls U z ∈ {t ∈ T | t ≠ cls U x} := ⟨⟨z, hzW, rfl⟩, hne⟩
  exact (hC _ hmem.1 hmem.2).2.2 z (mem_cls_self (hW.1 hzW)) (mem_iInter₂.1 hzC _ hmem)

/-- Classes are open. -/
theorem isOpen_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (cls U x) := by
  refine isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_
  obtain ⟨N, hN, hzN, hNz⟩ := exists_open_subset_cls hU hz.1
  exact ⟨N, hNz.trans (cls_eq_of_mem hz).subset, hN, hzN⟩

/-- Classes are connected. -/
theorem isPreconnected_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U) (x : X) :
    IsPreconnected (cls U x) := by
  intro u v hu hv hsub ⟨a, hau⟩ ⟨b, hbv⟩
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  have hcompl : IsOpen (U \ cls U x) := by
    refine isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_
    refine ⟨cls U z, fun w hw ↦ ⟨cls_subset U z hw, fun hwx ↦ hz.2 ?_⟩, isOpen_cls hU z,
      mem_cls_self hz.1⟩
    have h1 := cls_eq_of_mem hw
    have h2 := cls_eq_of_mem hwx
    exact h2 ▸ h1 ▸ mem_cls_self hz.1
  have hrc : RelClopen U (cls U x ∩ u) := by
    refine ⟨inter_subset_left.trans (cls_subset U x), (isOpen_cls hU x).inter hu, ?_⟩
    have : U \ (cls U x ∩ u) = (U \ cls U x) ∪ (cls U x ∩ v) := by
      ext w
      constructor
      · rintro ⟨hwU, hw⟩
        by_cases hwx : w ∈ cls U x
        · exact Or.inr ⟨hwx, ((hsub hwx).resolve_left fun hwu ↦ hw ⟨hwx, hwu⟩)⟩
        · exact Or.inl ⟨hwU, hwx⟩
      · rintro (⟨hwU, hwx⟩ | ⟨hwx, hwv⟩)
        · exact ⟨hwU, fun h ↦ hwx (mem_of_mem_inter_left h)⟩
        · refine ⟨cls_subset U x hwx, fun h ↦ ?_⟩
          have : w ∈ cls U x ∩ (u ∩ v) := ⟨hwx, h.2, hwv⟩
          rw [hempty] at this
          exact this
    rw [this]
    exact hcompl.union ((isOpen_cls hU x).inter hv)
  by_cases hxu : x ∈ cls U x ∩ u
  · have : b ∈ cls U x ∩ u := (hbv.1.2 _ hrc).1 hxu
    have hb : b ∈ cls U x ∩ (u ∩ v) := ⟨hbv.1, this.2, hbv.2⟩
    rw [hempty] at hb
    exact hb
  · exact hxu ((hau.1.2 _ hrc).2 hau)

/-- Core-compact P-spaces are locally connected. -/
theorem locallyConnectedSpace [PSpace X] [CoreCompactSpace X] : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  have hx : x ∈ interior U := mem_interior_iff_mem_nhds.2 hU
  exact ⟨cls (interior U) x, (cls_subset _ x).trans interior_subset,
    isOpen_cls isOpen_interior x, mem_cls_self hx,
    ⟨⟨x, mem_cls_self hx⟩, isPreconnected_cls isOpen_interior x⟩⟩

end TopologyByExample.CoreCompactPSpace

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.CutPoints
section _Consolidated_022

/-!
# Cut points

We use preconnectedness throughout, so a one-point space has no cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A connected space with a point whose removal disconnects it. -/
class HasCutPoint (X : Type*) [TopologicalSpace X] : Prop extends PreconnectedSpace X where
  /-- Removing this point disconnects the space. -/
  exists_point : ∃ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

/-- A nonempty connected space in which every point is a cut point. -/
class CutPointSpace (X : Type*) [TopologicalSpace X] : Prop extends ConnectedSpace X where
  /-- Removing any point disconnects the space. -/
  cut : ∀ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cut_map (e : X ≃ₜ Y) {p : X} (hp : ¬IsPreconnected ({p}ᶜ : Set X)) :
    ¬IsPreconnected ({e p}ᶜ : Set Y) := by
  intro h
  apply hp
  have he : e ⁻¹' {e p} = {p} := by ext; simp
  simpa only [preimage_compl, he] using e.isPreconnected_preimage.mpr h

private theorem hasCutPoint_map (e : X ≃ₜ Y) [HasCutPoint X] : HasCutPoint Y where
  toPreconnectedSpace := (Homeomorph.preconnectedSpace_iff e).mp inferInstance
  exists_point := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    exact ⟨e p, cut_map e hp⟩

/-- Having a cut point is invariant under homeomorphisms. -/
theorem Homeomorph.hasCutPoint_iff (e : X ≃ₜ Y) : HasCutPoint X ↔ HasCutPoint Y :=
  ⟨fun _ ↦ hasCutPoint_map e, fun _ ↦ hasCutPoint_map e.symm⟩

private theorem cutPointSpace_map (e : X ≃ₜ Y) [CutPointSpace X] : CutPointSpace Y where
  toConnectedSpace := { (Homeomorph.preconnectedSpace_iff e).mp inferInstance with
    toNonempty := Nonempty.map e inferInstance }
  cut y := by
    obtain ⟨x, rfl⟩ := e.surjective y
    exact cut_map e (CutPointSpace.cut x)

/-- Being a cut-point space is invariant under homeomorphisms. -/
theorem Homeomorph.cutPointSpace_iff (e : X ≃ₜ Y) : CutPointSpace X ↔ CutPointSpace Y :=
  ⟨fun _ ↦ cutPointSpace_map e, fun _ ↦ cutPointSpace_map e.symm⟩

/-- A cut-point space has a cut point by nonemptiness. -/
theorem CutPointSpace.hasCutPoint [CutPointSpace X] : HasCutPoint X where
  exists_point := ‹CutPointSpace X›.toConnectedSpace.toNonempty.elim fun x ↦ ⟨x, cut x⟩

/-- A homeomorphism carrying a cut point to an arbitrary point shows it too is a cut point. -/
theorem HasCutPoint.cutPointSpace [HasCutPoint X] [HomogeneousSpace X] : CutPointSpace X where
  toConnectedSpace := { ‹HasCutPoint X›.toPreconnectedSpace with
    toNonempty := HasCutPoint.exists_point.elim fun p _ ↦ ⟨p⟩ }
  cut y := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    obtain ⟨f, rfl⟩ := HomogeneousSpace.out p y
    exact cut_map f hp

/-- Hereditary connectedness rules out a disconnected puncture. -/
theorem HereditarilyConnectedSpace.not_hasCutPoint [HereditarilyConnectedSpace X] :
    ¬HasCutPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (isPreconnected _)

/-- Every biconnected space with a cut point has a dispersion point. -/
theorem BiconnectedSpace.hasDispersionPoint_of_hasCutPoint [BiconnectedSpace X]
    [HasCutPoint X] : HasDispersionPoint X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  by_contra h
  exact hp (isPreconnected_compl_singleton_of_biconnected_not_dispersion h p)

/-- A nontrivial connected ordered space has a point strictly between two others. -/
theorem hasCutPoint_of_linearlyOrderable [PreconnectedSpace X] (hne : ¬Subsingleton X)
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : HasCutPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := h
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  exact ⟨p, BookOrderTopology.not_isPreconnected_punctured hap hpb⟩

/-- A connected refinement of the usual real line is a cut-point space. -/
theorem cutPointSpace_of_continuous_equiv_real [PreconnectedSpace X] (e : X ≃ ℝ)
    (he : Continuous e) : CutPointSpace X where
  toConnectedSpace := { ‹PreconnectedSpace X› with toNonempty := ⟨e.symm 0⟩ }
  cut p hp := by
    have h := hp.image e he.continuousOn
    rw [e.image_eq_preimage_symm] at h
    have h' : IsPreconnected ({e p}ᶜ : Set ℝ) := by
      have he' : e.symm ⁻¹' {p} = {e p} := by ext; simp [e.symm_apply_eq]
      simpa only [preimage_compl, he'] using h
    exact BookOrderTopology.not_isPreconnected_punctured (sub_one_lt (e p))
      (lt_add_one (e p)) h'

/-- The usual real line is a cut-point space. -/
theorem real_cutPointSpace : CutPointSpace ℝ :=
  cutPointSpace_of_continuous_equiv_real (Equiv.refl ℝ) continuous_id

/-- Every point cuts the K-topology. -/
theorem KTopology.cutPointSpace : CutPointSpace KTopology :=
  @cutPointSpace_of_continuous_equiv_real _ _ KTopology.preconnectedSpace
    KTopology.toReal KTopology.continuous_toReal

/-- Every point cuts a connected indiscrete extension of the real line. -/
theorem IndiscreteExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (IndiscreteExtension D)] :
    CutPointSpace (IndiscreteExtension D) :=
  cutPointSpace_of_continuous_equiv_real IndiscreteExtension.toReal
    IndiscreteExtension.continuous_toReal

/-- Every point cuts a connected pointed extension of the real line. -/
theorem PointedExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (PointedExtension D)] :
    CutPointSpace (PointedExtension D) :=
  cutPointSpace_of_continuous_equiv_real PointedExtension.toReal PointedExtension.continuous_toReal

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.DispersionExamples
section _Consolidated_023

/-!
# Examples of biconnectedness and dispersion points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample
namespace DispersionExamples

/-- The apex of the Knaster–Kuratowski fan is a dispersion point. -/
theorem knasterKuratowski_hasDispersionPoint : HasDispersionPoint KnasterKuratowskiFan :=
  { KnasterKuratowskiFan.preconnectedSpace with
    exists_point := ⟨KnasterKuratowski.apexPt,
      KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩ }

/-- The real line partitions into two nondegenerate intervals. -/
theorem real_not_biconnected : ¬ BiconnectedSpace ℝ := by
  apply not_biconnectedSpace_of_partition (s := Iio (0 : ℝ)) (t := Ici (0 : ℝ))
    isPreconnected_Iio isPreconnected_Ici
  · exact disjoint_left.mpr fun x hx hy ↦ (not_lt_of_ge hy) hx
  · exact Iio_union_Ici
  · intro h
    have := h (show (-2 : ℝ) ∈ Iio 0 by norm_num) (show (-1 : ℝ) ∈ Iio 0 by norm_num)
    norm_num at this
  · intro h
    have := h (show (0 : ℝ) ∈ Ici 0 by norm_num) (show (1 : ℝ) ∈ Ici 0 by norm_num)
    norm_num at this

/-- Every subset of an indiscrete space is preconnected. -/
theorem isPreconnected_of_indiscrete {X : Type*} [TopologicalSpace X]
    [IndiscreteTopology X] (s : Set X) : IsPreconnected s :=
  isPreconnected_iff_preconnectedSpace.mpr inferInstance

/-- In an indiscrete space, a totally disconnected subset has at most one point. -/
theorem subsingleton_of_indiscrete_of_isTotallyDisconnected {X : Type*} [TopologicalSpace X]
    [IndiscreteTopology X] {s : Set X} (h : IsTotallyDisconnected s) : s.Subsingleton :=
  h s subset_rfl (isPreconnected_of_indiscrete s)

/-- In an indiscrete space a dispersion point leaves at most one point. -/
theorem subsingleton_compl_of_indiscrete_dispersion {X : Type*} [TopologicalSpace X]
    [IndiscreteTopology X] (h : HasDispersionPoint X) :
    ∃ p : X, ({p}ᶜ : Set X).Subsingleton := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨p, subsingleton_of_indiscrete_of_isTotallyDisconnected hp⟩

/-- Connected spaces with at most three points are biconnected. -/
theorem biconnected_of_card_le_three {X : Type*} [TopologicalSpace X] [Finite X]
    [PreconnectedSpace X] (hcard : Nat.card X ≤ 3) : BiconnectedSpace X := by
  constructor
  intro s t _ _ hd hu
  have hsum := Set.ncard_union_eq hd
  rw [hu, ncard_univ] at hsum
  rw [← ncard_le_one_iff_subsingleton, ← ncard_le_one_iff_subsingleton]
  omega

/-- A nonempty connected space with at most two points has a dispersion point. -/
theorem dispersion_of_card_le_two {X : Type*} [TopologicalSpace X] [Finite X]
    [Nonempty X] [PreconnectedSpace X] (hcard : Nat.card X ≤ 2) : HasDispersionPoint X := by
  constructor
  obtain ⟨p⟩ := ‹Nonempty X›
  refine ⟨p, fun s hs _ ↦ ?_⟩
  have hn : ({p}ᶜ : Set X).ncard ≤ 1 := by rw [ncard_compl, ncard_singleton]; omega
  exact (ncard_le_one_iff_subsingleton.mp hn).anti hs

/-- An indiscrete space with three points has no dispersion point. -/
theorem indiscrete_three_not_dispersion : ¬ HasDispersionPoint (WithTopology (Fin 3) ⊤) := by
  intro h
  obtain ⟨p, hp⟩ := subsingleton_compl_of_indiscrete_dispersion h
  have hn := ncard_le_one_iff_subsingleton.mpr hp
  rw [ncard_compl, ncard_singleton, Nat.card_congr (WithTopology.equiv (Fin 3) ⊤)] at hn
  norm_num at hn

/-- The three-point indiscrete space is biconnected. -/
theorem indiscrete_three_biconnected : BiconnectedSpace (WithTopology (Fin 3) ⊤) :=
  biconnected_of_card_le_three (by rw [Nat.card_congr (WithTopology.equiv (Fin 3) ⊤)]; norm_num)

/-- The two-point indiscrete space has a dispersion point. -/
theorem indiscrete_pair_dispersion : HasDispersionPoint (WithTopology Bool ⊤) :=
  dispersion_of_card_le_two (by rw [Nat.card_congr (WithTopology.equiv Bool ⊤)]; norm_num)

/-- Four distinct points suffice to refute biconnectedness in an indiscrete space. -/
theorem indiscrete_not_biconnected_of_injective_fin_four {X : Type*} [TopologicalSpace X]
    [IndiscreteTopology X] (f : Fin 4 → X) (hf : Function.Injective f) :
    ¬ BiconnectedSpace X := by
  apply not_biconnectedSpace_of_partition (s := {f 0, f 1}) (t := {f 0, f 1}ᶜ)
    (isPreconnected_of_indiscrete _) (isPreconnected_of_indiscrete _)
    disjoint_compl_right (union_compl_self _)
  · intro h
    have he := hf (h (show f 0 ∈ ({f 0, f 1} : Set X) by simp)
      (show f 1 ∈ ({f 0, f 1} : Set X) by simp))
    norm_num at he
  · intro h
    have h2 : f 2 ∈ ({f 0, f 1}ᶜ : Set X) := by simp [hf.eq_iff]
    have h3 : f 3 ∈ ({f 0, f 1}ᶜ : Set X) := by simp [hf.eq_iff]
    have he := hf (h h2 h3)
    norm_num at he

/-- The countably infinite indiscrete space is not biconnected. -/
theorem indiscrete_naturals_not_biconnected : ¬ BiconnectedSpace (WithTopology ℕ ⊤) :=
  indiscrete_not_biconnected_of_injective_fin_four
    (fun i ↦ (WithTopology.equiv ℕ ⊤).symm i.val)
    ((WithTopology.equiv ℕ ⊤).symm.injective.comp Fin.val_injective)

/-- The indiscrete real line is not biconnected. -/
theorem indiscrete_reals_not_biconnected : ¬ BiconnectedSpace (WithTopology ℝ ⊤) :=
  indiscrete_not_biconnected_of_injective_fin_four
    (fun i ↦ (WithTopology.equiv ℝ ⊤).symm (i.val : ℝ))
    ((WithTopology.equiv ℝ ⊤).symm.injective.comp (Nat.cast_injective.comp Fin.val_injective))

/-- Four ordered points yield a partition refuting biconnectedness. -/
theorem not_biconnected_of_four_ordered {X : Type*} [ConditionallyCompleteLinearOrder X]
    [DenselyOrdered X] [TopologicalSpace X] [OrderTopology X]
    {a b c d : X} (hab : a < b) (hbc : b < c) (hcd : c < d) : ¬ BiconnectedSpace X := by
  apply not_biconnectedSpace_of_partition (s := Iio c) (t := Ici c)
    isPreconnected_Iio isPreconnected_Ici
  · exact disjoint_left.mpr fun x hx hy ↦ (not_lt_of_ge hy) hx
  · exact Iio_union_Ici
  · intro h
    exact hab.ne (h (hab.trans hbc) hbc)
  · intro h
    exact hcd.ne (h (show c ∈ Ici c from le_rfl) hcd.le)

/-- The closed unit interval is not biconnected. -/
theorem unitInterval_not_biconnected : ¬ BiconnectedSpace unitInterval := by
  apply not_biconnected_of_four_ordered
    (a := (0 : unitInterval)) (b := ⟨1 / 3, by constructor <;> norm_num⟩)
    (c := ⟨2 / 3, by constructor <;> norm_num⟩) (d := 1)
  all_goals change (_ : ℝ) < _; norm_num

/-- Nontrivial densely ordered conditionally complete orders are not biconnected. -/
theorem not_biconnected_of_dense_complete_order {X : Type*}
    [ConditionallyCompleteLinearOrder X] [DenselyOrdered X] [Nontrivial X]
    [TopologicalSpace X] [OrderTopology X] : ¬ BiconnectedSpace X := by
  obtain ⟨a, d, had⟩ := exists_pair_lt X
  obtain ⟨b, hab, hbd⟩ := exists_between had
  obtain ⟨c, hbc, hcd⟩ := exists_between hbd
  exact not_biconnected_of_four_ordered hab hbc hcd

/-- The long ray is not biconnected. -/
theorem longRay_not_biconnected : ¬ BiconnectedSpace LongRay :=
  not_biconnected_of_dense_complete_order

/-- The open long ray is not biconnected. -/
theorem openLongRay_not_biconnected : ¬ BiconnectedSpace OpenLongRay :=
  not_biconnected_of_dense_complete_order

/-- The long line is not biconnected. -/
theorem longLine_not_biconnected : ¬ BiconnectedSpace LongLine :=
  not_biconnected_of_dense_complete_order

/-- The closed long ray is not biconnected. -/
theorem closedLongRay_not_biconnected : ¬ BiconnectedSpace (OnePoint LongRay) := by
  intro h
  have ht := (Homeomorph.biconnectedSpace_iff ClosedLongRay.homeomorphWithTop).mp h
  exact not_biconnected_of_dense_complete_order ht

/-- The Sierpiński space has a dispersion point. -/
theorem sierpinski_dispersion : HasDispersionPoint Prop := by
  let := Sierpinski.pathPreconnectedSpace
  exact dispersion_of_card_le_two (by norm_num)

/-- The open extension of an indiscrete pair is biconnected. -/
theorem openExtensionPair_biconnected : BiconnectedSpace (OpenExtension (WithTopology Bool ⊤)) := by
  let : Finite (OpenExtension (WithTopology Bool ⊤)) := by
    unfold OpenExtension; infer_instance
  apply biconnected_of_card_le_three
  change Nat.card (Option (WithTopology Bool ⊤)) ≤ 3
  rw [Finite.card_option, Nat.card_congr (WithTopology.equiv Bool ⊤)]
  norm_num

/-- The closed extension of an indiscrete pair is biconnected. -/
theorem closedExtensionPair_biconnected :
    BiconnectedSpace (ClosedExtension (WithTopology Bool ⊤)) := by
  apply biconnected_of_card_le_three
  change Nat.card (Option (WithTopology Bool ⊤)) ≤ 3
  rw [Finite.card_option, Nat.card_congr (WithTopology.equiv Bool ⊤)]
  norm_num

end DispersionExamples
end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.EmbeddedArcs
section _Consolidated_024

/-!
# Connectedness by embedded arcs

An injective path need not be an embedding outside a Hausdorff space.
We study the stronger arc convention and its local form.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.EmbeddedArcs

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Connectedness by embedded arcs is invariant under a homeomorphism. -/
theorem connected_iff (e : X ≃ₜ Y) : ArcConnectedSpace X ↔ ArcConnectedSpace Y :=
  Homeomorph.arcConnectedSpace_iff e

/-- The local property is invariant under a homeomorphism. -/
theorem local_iff (e : X ≃ₜ Y) : LocallyArcConnectedSpace X ↔ LocallyArcConnectedSpace Y :=
  Homeomorph.locallyArcConnectedSpace_iff e

/-- An embedded path is injective. -/
theorem arc [ArcConnectedSpace X] : InjectivelyPathConnectedSpace X := inferInstance

/-- A compact domain and a Hausdorff target make injective paths embeddings. -/
theorem of_arc [InjectivelyPathConnectedSpace X] [T2Space X] : ArcConnectedSpace X :=
  .of_injectivelyPathConnectedSpace

/-- The same open neighbourhoods work with injective paths. -/
theorem local_arc [LocallyArcConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X :=
  inferInstance

/-- Hausdorff subspaces also turn injective paths into embeddings. -/
theorem of_local_arc [LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    LocallyArcConnectedSpace X :=
  .of_locallyInjectivelyPathConnectedSpace

/-- Open sets around the endpoints of an embedding can meet only off its image. -/
theorem endpoint_opens {f : unitInterval → X} (hf : IsEmbedding f) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ f 0 ∈ U ∧ f 1 ∈ V ∧
      ∀ t, f t ∈ U → f t ∉ V := by
  obtain ⟨u, v, hu, hv, h0, h1, hd⟩ :=
    t2_separation (zero_ne_one : (0 : unitInterval) ≠ 1)
  obtain ⟨U, hU, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp hv
  exact ⟨U, V, hU, hV, h0, h1, fun t h ↦ disjoint_left.mp hd (show t ∈ f ⁻¹' U from h)⟩

/-- The two endpoints are separated in the subspace topology on an embedded arc. -/
theorem t1 [ArcConnectedSpace X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hxy
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y hxy
  obtain ⟨U, V, hu, -, hx, hy, hd⟩ := endpoint_opens hp
  exact ⟨U, hu, p.source ▸ hx, p.target ▸ (fun h ↦ hd 1 h hy : p 1 ∉ U)⟩

/-- The local property also separates distinct points. -/
theorem local_t1 [LocallyArcConnectedSpace X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hxy
  obtain ⟨V, hv, hx, -, hc⟩ := LocallyArcConnectedSpace.exists_open x _ isOpen_univ (mem_univ _)
  by_cases hy : y ∈ V
  · have : T1Space V := t1
    obtain ⟨W, hw, ha, hb⟩ := t1Space_iff_exists_open.mp this
      (show (⟨x, hx⟩ : V) ≠ ⟨y, hy⟩ from fun he ↦ hxy (congrArg Subtype.val he))
    refine ⟨_, hv.isOpenMap_subtypeVal _ hw, ⟨_, ha, rfl⟩, ?_⟩
    rintro ⟨z, hz, rfl⟩
    exact hb hz
  · exact ⟨V, hv, hx, hy⟩

section Cofinite

variable {Z : Type*}

/-- The two finite complements would cover the image of the whole interval. -/
theorem no_cofinite_embedding {f : unitInterval → _root_.CofiniteTopology Z} :
    ¬IsEmbedding f := by
  intro hf
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := endpoint_opens hf
  have h := (_root_.CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).union
    (_root_.CofiniteTopology.isOpen_iff.mp hv ⟨_, hy⟩)
  have : Infinite unitInterval := infinite_coe_iff.mpr (Icc_infinite zero_lt_one)
  apply (infinite_univ (α := unitInterval))
  apply (h.preimage hf.injective.injOn).subset
  exact fun t _ ↦ or_iff_not_imp_left.mpr fun ht ↦ hd t (not_not.mp ht)

/-- An infinite cofinite space admits no embedded arc between distinct points. -/
theorem cofinite [Infinite Z] : ¬ArcConnectedSpace (_root_.CofiniteTopology Z) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Z
  obtain ⟨_, hp⟩ := h.exists_arc _ _ (_root_.CofiniteTopology.of.injective.ne hxy)
  exact no_cofinite_embedding hp

/-- Nonempty opens of an infinite cofinite space still contain two distinct points. -/
theorem cofinite_local [Infinite Z] : ¬LocallyArcConnectedSpace (_root_.CofiniteTopology Z) := by
  intro h
  let e := _root_.CofiniteTopology.of (X := Z)
  have : Infinite (_root_.CofiniteTopology Z) := Infinite.of_injective e e.injective
  obtain ⟨x⟩ := (inferInstance : Nonempty (_root_.CofiniteTopology Z))
  obtain ⟨V, hv, hx, -, hc⟩ := h.exists_open x _ isOpen_univ (mem_univ _)
  have hi : V.Infinite := fun hf ↦ infinite_univ (by
    simpa using hf.union (_root_.CofiniteTopology.isOpen_iff.mp hv ⟨_, hx⟩))
  have := infinite_coe_iff.mpr hi
  obtain ⟨y, z, hyz⟩ := exists_pair_ne V
  obtain ⟨_, hp⟩ := hc.exists_arc y z hyz
  exact no_cofinite_embedding (IsEmbedding.subtypeVal.comp hp)

end Cofinite

section CompactComplement

open CompactComplement

/-- Ordinary simple paths into the line are still closed embeddings in this topology. -/
theorem compactComplement : ArcConnectedSpace CompactComplement := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _
      (toReal.injective.ne hxy)
  have hi : Function.Injective ofReal := toReal.symm.injective
  refine ⟨p.map continuous_ofReal, IsClosedEmbedding.isEmbedding ?_⟩
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨continuous_ofReal.comp p.continuous, hi.comp hp, ?_⟩
  intro C hc
  apply CompactComplement.isClosed_iff.mpr
  right
  change IsCompact (ofReal ⁻¹' (ofReal ∘ p) '' C)
  rw [image_comp, preimage_image_eq _ hi]
  exact hc.isCompact.image p.continuous

/-- The range of an embedded path lies in the union of two ordinary compact sets. -/
theorem continuous_toReal {f : unitInterval → CompactComplement} (hf : IsEmbedding f) :
    Continuous (toReal ∘ f) := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := endpoint_opens hf
  let K := ofReal ⁻¹' Uᶜ ∪ ofReal ⁻¹' Vᶜ
  have hk : IsCompact K := (isCompact_compl_of_isOpen hu ⟨_, hx⟩).union
    (isCompact_compl_of_isOpen hv ⟨_, hy⟩)
  have hmem (t) : toReal (f t) ∈ K :=
    or_iff_not_imp_left.mpr fun ht ↦ hd t (not_not.mp ht)
  apply continuous_iff_isClosed.mpr
  intro C hc
  have hs : IsClosed (toReal ⁻¹' (K ∩ C)) := by
    apply CompactComplement.isClosed_iff.mpr
    right
    rw [← preimage_comp, show toReal ∘ ofReal = id from rfl, preimage_id]
    exact hk.inter_right hc
  have he : (toReal ∘ f) ⁻¹' C = f ⁻¹' (toReal ⁻¹' (K ∩ C)) := by
    ext t
    exact ⟨fun h ↦ ⟨hmem t, h⟩, fun h ↦ h.2⟩
  rw [he]
  exact hs.preimage hf.continuous

/-- Every nonempty open set contains points of both signs. In an open set missing
zero they cannot be joined by an embedded arc. -/
theorem compactComplement_local : ¬LocallyArcConnectedSpace CompactComplement := by
  intro h
  obtain ⟨V, hv, hx, hs, hc⟩ := h.exists_open (ofReal 1) _
    (isOpen_compl_singleton (x := ofReal 0))
    (show ofReal 1 ≠ ofReal 0 from toReal.symm.injective.ne one_ne_zero)
  have hk := isCompact_compl_of_isOpen hv ⟨_, hx⟩
  obtain ⟨a, ha⟩ := hk.bddBelow
  have hneg : ofReal (min a 0 - 1) ∈ V := by
    by_contra he
    exact (show min a 0 - 1 < a by linarith [min_le_left a 0]).not_ge (ha he)
  let x : V := ⟨ofReal (min a 0 - 1), hneg⟩
  let y : V := ⟨ofReal 1, hx⟩
  have hxy : x ≠ y := fun he ↦ by
    have ht : min a 0 - 1 = 1 := congrArg (fun z : V ↦ toReal z.val) he
    linarith [min_le_right a 0]
  obtain ⟨p, hp⟩ := hc.exists_arc x y hxy
  have hg := continuous_toReal (IsEmbedding.subtypeVal.comp hp)
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hg (show (0 : ℝ) ∈
      Icc (toReal (p 0).val) (toReal (p 1).val) by
    rw [p.source, p.target]
    change min a 0 - 1 ≤ 0 ∧ 0 ≤ (1 : ℝ)
    constructor <;> linarith [min_le_right a 0])
  exact hs (p t).property (toReal.injective ht)

end CompactComplement

/-- A real loop taking a different value between its endpoints repeats some
value other than its initial value. -/
private theorem loop {f : unitInterval → ℝ} (hf : Continuous f) (he : f 0 = f 1)
    {t : unitInterval} (ht : f t ≠ f 0) :
    ∃ x y, f x = f y ∧ f x ≠ f 0 ∧ x ≠ y := by
  have h : ∃ r ∈ uIcc (f 0) (f t), r ≠ f 0 ∧ r ≠ f t := by
    rcases ht.lt_or_gt with h | h
    · obtain ⟨r, ha, hb⟩ := exists_between h
      exact ⟨r, mem_uIcc_of_ge ha.le hb.le, hb.ne, ha.ne'⟩
    · obtain ⟨r, ha, hb⟩ := exists_between h
      exact ⟨r, mem_uIcc_of_le ha.le hb.le, ha.ne', hb.ne⟩
  obtain ⟨r, hr, h0, h1⟩ := h
  obtain ⟨x, hx, hxr⟩ := intermediate_value_uIcc hf.continuousOn hr
  rw [he, uIcc_comm] at hr
  obtain ⟨y, hy, hyr⟩ := intermediate_value_uIcc hf.continuousOn hr
  rw [uIcc_of_le unitInterval.nonneg'] at hx
  rw [uIcc_of_le unitInterval.le_one'] at hy
  refine ⟨x, y, hxr.trans hyr.symm, hxr ▸ h0, ?_⟩
  rintro rfl
  exact h1 (hxr.symm.trans (congrArg f (le_antisymm hx.2 hy.1)))

open WithOrigins

private theorem proj_inj {x y : CircleTwoOrigins} (h : proj x = proj y)
    (hx : proj x ≠ 1) : x = y := by
  obtain ⟨a, i, rfl⟩ := exists_mk x
  obtain ⟨b, j, rfl⟩ := exists_mk y
  exact mk_eq_mk_iff.mpr ⟨h, fun he ↦ (hx he).elim⟩

private theorem ne_one {q : CircleTwoOrigins} (h : q ≠ origin false)
    (h' : q ≠ origin true) : proj q ≠ 1 := by
  obtain ⟨a, i, rfl⟩ := exists_mk q
  intro he
  change a = 1 at he
  subst a
  cases i
  · exact h rfl
  · exact h' rfl

/-- Move the missing point to infinity to give the image a real coordinate. -/
private theorem lift_punctured {f : unitInterval → Circle} (hf : Continuous f)
    (a : Circle) (ha : ∀ t, f t ≠ a) :
    ∃ g : unitInterval → ℝ, Continuous g ∧ ∀ s t, g s = g t ↔ f s = f t := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let r := e.trans (_root_.Homeomorph.mulLeft (a * (e ∞)⁻¹))
  have hr : r ∞ = a := by simp [r]
  have h (t) : r.symm (f t) ≠ ∞ := by
    intro he
    apply ha t
    rw [← hr, ← he, r.apply_symm_apply]
  choose g hg using fun t ↦ OnePoint.ne_infty_iff_exists.mp (h t)
  refine ⟨g, ?_, ?_⟩
  · apply OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff.mpr
    rw [show ((↑) : ℝ → OnePoint ℝ) ∘ g = r.symm ∘ f from funext hg]
    exact r.symm.continuous.comp hf
  · intro s t
    rw [← OnePoint.isOpenEmbedding_coe.injective.eq_iff, hg s, hg t, r.symm.injective.eq_iff]

/-- An embedded arc between the origins would project onto the circle and hence
fill the whole space. Its endpoints could not then have disjoint relative neighbourhoods. -/
theorem circle : ¬ArcConnectedSpace CircleTwoOrigins := by
  intro h
  obtain ⟨p, hp⟩ :=
    h.exists_arc (origin false) (origin true) (origin_injective.ne Bool.false_ne_true)
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := endpoint_opens hp
  have h0' := p.source ▸ h0
  have h1' := p.target ▸ h1
  obtain ⟨q, hqu, hqv⟩ := CircleTwoOrigins.inter_nonempty_of_mem_nhds
    (hu.mem_nhds h0') (hv.mem_nhds h1')
  have hq (t) : q ≠ p t := fun he ↦ hd t (he ▸ hqu) (he ▸ hqv)
  have hne := ne_one (fun he ↦ hq 0 (he.trans p.source.symm))
    (fun he ↦ hq 1 (he.trans p.target.symm))
  obtain ⟨g, hg, he⟩ := lift_punctured (continuous_proj.comp p.continuous) (proj q)
    fun t ht ↦ hq t (proj_inj ht.symm hne)
  have hproj : proj (p 0) = 1 := by rw [p.source]; rfl
  have heq : g 0 = g 1 := (he 0 1).mpr (by simp only [Function.comp_apply, hproj, p.target]; rfl)
  obtain ⟨t, ht, ht'⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  have ht0 : g t ≠ g 0 := by
    intro h
    exact ne_one (hp.injective.ne ht.ne' |>.trans_eq p.source)
      (hp.injective.ne ht'.ne |>.trans_eq p.target) (((he t 0).mp h).trans hproj)
  obtain ⟨x, y, hxy, hn, hne⟩ := loop hg heq ht0
  apply hne
  apply hp.injective
  exact proj_inj ((he x y).mp hxy) fun hx ↦ hn ((he x 0).mpr (hx.trans hproj.symm))

end TopologyByExample.EmbeddedArcs

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.ExtensionDispersion
section _Consolidated_025

/-!
# Dispersion points in open and closed extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If every point is comparable to a fixed point in the specialization preorder,
removing that fixed point witnesses any dispersion point property. -/
private theorem dispersion_iff_at_comparable_point [PreconnectedSpace X] (p : X)
    (hp : ∀ x, p ⤳ x ∨ x ⤳ p) : HasDispersionPoint X ↔ IsTotallyDisconnected ({p}ᶜ : Set X) := by
  constructor
  · intro h
    obtain ⟨w, hw⟩ := h.exists_point
    by_cases hwp : w = p
    · rwa [← hwp]
    let C := ({w}ᶜ : Set X)
    let : TotallyDisconnectedSpace C := totallyDisconnectedSpace_subtype_iff.2 hw
    let p' : C := ⟨p, Ne.symm hwp⟩
    have heq {x : X} (hx : x ≠ p) : x = w := by
      by_contra hxw
      let x' : C := ⟨x, hxw⟩
      have hpx : p' ⤳ x' ∨ x' ⤳ p' := by
        exact (hp x).imp IsInducing.subtypeVal.specializes_iff.mp
          IsInducing.subtypeVal.specializes_iff.mp
      exact hx (congrArg Subtype.val (hpx.elim (fun h ↦ h.eq.symm) (fun h ↦ h.eq)))
    exact fun s hsub _ a ha b hb ↦ (heq (hsub ha)).trans (heq (hsub hb)).symm
  · intro h
    exact { ‹PreconnectedSpace X› with exists_point := ⟨p, h⟩ }

/-- An open extension has a dispersion point iff its ordinary subspace is totally disconnected. -/
theorem OpenExtension.hasDispersionPoint_iff :
    HasDispersionPoint (OpenExtension X) ↔ TotallyDisconnectedSpace X := by
  rw [dispersion_iff_at_comparable_point (point : OpenExtension X)
    (fun x ↦ Or.inr (specializes_point x)), ← range_some]
  exact isEmbedding_some.isTotallyDisconnected_range

/-- A closed extension has a dispersion point iff its ordinary subspace is totally disconnected. -/
theorem ClosedExtension.hasDispersionPoint_iff :
    HasDispersionPoint (ClosedExtension X) ↔ TotallyDisconnectedSpace X := by
  rw [dispersion_iff_at_comparable_point (point : ClosedExtension X)
    (fun x ↦ Or.inl (point_specializes x)), ← range_some]
  exact isEmbedding_some.isTotallyDisconnected_range

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.FirstLocalOrder
section _Consolidated_026

/-!
# Infinite order from strong local homogeneity

Around a nonisolated point we choose disjoint neighbourhoods converging to it.
On these neighbourhoods we can prescribe arbitrarily long times before a point
returns, and glue the resulting maps into one homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X] [FirstCountableTopology X]
  [StronglyLocallyHomogeneousSpace X]

private theorem shrinking_neighbourhoods (p : X) (hp : ¬ IsOpen ({p} : Set X)) :
    ∃ (U : ℕ → Set X) (q : ℕ → X), Pairwise (Disjoint on U) ∧ (∀ n, p ∉ U n) ∧
      (∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V) ∧ (∀ n, U n ∈ 𝓝 (q n)) ∧
      ∀ n, ¬ IsOpen ({q n} : Set X) := by
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  obtain ⟨B, hb⟩ := (𝓝 p).exists_antitone_basis
  have step (n : ℕ) : ∃ (m : ℕ) (V : Set X) (x : X), n < m ∧ V ⊆ B n ∧
      Disjoint V (B m) ∧ V ∈ 𝓝 x ∧ ¬ IsOpen ({x} : Set X) := by
    obtain ⟨D, hd, hdo, hpd⟩ :=
      mem_nhds_iff.mp (inter_mem (hb.mem n) (hw.mem_nhds hpw))
    obtain ⟨x, hx, hxp⟩ : ∃ x ∈ D, x ≠ p := by
      by_contra! h
      exact hp ((Subset.antisymm (show D ⊆ {p} from fun z hz ↦ h z hz)
        (singleton_subset_iff.mpr hpd)) ▸ hdo)
    obtain ⟨f, hf, -⟩ := hm p hpw x (hd hx).2
    obtain ⟨S, T, hs, ht, hxs, hpt, hst⟩ := t2_separation hxp
    obtain ⟨m, hmn, hmt⟩ :=
      ((eventually_gt_atTop n).and (hb.eventually_subset (ht.mem_nhds hpt))).exists
    refine ⟨m, S ∩ D, x, hmn, fun z hz ↦ (hd hz.2).1, hst.mono inter_subset_left hmt,
      (hs.inter hdo).mem_nhds ⟨hxs, hx⟩, fun ho ↦ hp ?_⟩
    rw [← hf] at ho
    simpa [Set.preimage_singleton] using (ho.preimage f.continuous)
  choose m V x hlt hsub hdis hmem hno using step
  let a : ℕ → ℕ := Nat.rec 0 fun _ i ↦ m i
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hlt (a n)
  have sep {i j : ℕ} (h : i < j) : Disjoint (V (a i)) (V (a j)) :=
    (hdis _).mono_right ((hsub _).trans (hb.antitone (ha.monotone (Nat.succ_le_of_lt h))))
  refine ⟨V ∘ a, x ∘ a, fun i j hij ↦ ?_, fun n hn ↦ ?_, fun D hD ↦ ?_,
    fun n ↦ hmem _, fun n ↦ hno _⟩
  · exact (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm)
  · exact disjoint_left.mp (hdis _) hn (mem_of_mem_nhds (hb.mem _))
  · exact (ha.tendsto_atTop.eventually (hb.eventually_subset hD)).mono
      fun n hn ↦ (hsub _).trans hn

/-- Strong local homogeneity and a torsion homeomorphism group force finiteness
in first-countable Hausdorff spaces. -/
theorem finite_of_firstCountable_slh_torsion {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨U, q, hd, hpu, ht, hq, hn⟩ := shrinking_neighbourhoods p hp
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn n) (U n) (hq n) n
  obtain ⟨g, hg⟩ := exists_shrinking_patch p U hd hpu ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have hm : MapsTo (f n) (U n) (U n) := by
    intro y hy
    by_contra h
    apply h
    rwa [(f n).injective (hf n _ h)]
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n (hm.iterate i (mem_of_mem_nhds (hq n)))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.CountableLocalOrder
section _Consolidated_027

/-!
# Countable strongly locally homogeneous spaces and torsion

Split open sets successively, keeping the remaining pieces away from successive
points of an enumeration. The resulting pairwise disjoint family is locally
finite, so supported homeomorphisms can be combined by finite compositions
near each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem finite_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) (N : ℕ) :
    ∃ g : X ≃ₜ X, (∀ n < N, EqOn g (f n) (U n)) ∧
      ∀ x, (∀ n < N, x ∉ U n) → g x = x := by
  induction N with
  | zero => exact ⟨Homeomorph.refl X, by simp, fun _ _ ↦ rfl⟩
  | succ N ih =>
    obtain ⟨g, hg, hfix⟩ := ih
    refine ⟨(f N).trans g, ?_, ?_⟩
    · intro n hn x hx
      rw [Homeomorph.trans_apply]
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hn) with rfl | hlt
      · exact hfix _ fun i hi hy ↦ disjoint_left.mp (hd hi.ne) hy (maps_patch_piece hf n hx)
      rw [hf _ _ (fun h ↦ disjoint_left.mp (hd hlt.ne) hx h)]
      exact hg n hlt hx
    · intro x hx
      rw [Homeomorph.trans_apply, hf _ _ (hx N (by omega))]
      exact hfix x fun n hn ↦ hx n (by omega)

private theorem continuous_local_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  obtain ⟨V, hv, ht'⟩ := ht x
  obtain ⟨N, hn⟩ := eventually_atTop.mp ht'
  obtain ⟨g, hg, hfix⟩ := finite_patch hd f hf N
  apply g.continuous.continuousAt.congr
  filter_upwards [hv] with y hy
  by_cases h : ∃ i, y ∈ U i
  · obtain ⟨i, hi⟩ := h
    have hlt : i < N := lt_of_not_ge fun he ↦ disjoint_left.mp (hn i he) hi hy
    exact (hg i hlt hi).trans (patchMap_apply hd f hi).symm
  push Not at h
  exact (hfix y fun n _ ↦ h n).trans (patchMap_fixed fun n ↦ hf n y (h n)).symm

/-- Patch homeomorphisms supported on pairwise disjoint, locally finite sets. -/
theorem exists_locally_finite_patch (U : ℕ → Set X) (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_local_patch hd ht f hf
    continuous_invFun := continuous_local_patch hd ht (fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

/-- Inside an open set without isolated points of a countable Hausdorff space,
there is an infinite locally finite family of pairwise disjoint nonempty opens. -/
theorem exists_locally_finite_pieces [Countable X] [T2Space X] (W : Set X)
    (hw : IsOpen W) (hne : W.Nonempty) (hn : ∀ x ∈ W, ¬ IsOpen ({x} : Set X)) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧
      (∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V) ∧
      ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ W := by
  have : Nonempty X := hne.to_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let D := {A : Set X // IsOpen A ∧ A.Nonempty ∧ A ⊆ W}
  have fresh (A : D) (x : X) : ∃ y ∈ A.val, y ≠ x := by
    by_contra! h
    obtain ⟨y, hy⟩ := A.property.2.1
    have hx : x ∈ A.val := h y hy ▸ hy
    exact hn x (A.property.2.2 hx) ((Subset.antisymm
      (show A.val ⊆ {x} from fun z hz ↦ h z hz) (singleton_subset_iff.mpr hx)) ▸ A.property.1)
  have step (A : D) (n : ℕ) : ∃ (B C : D) (V : Set X), B.val ⊆ A.val ∧ C.val ⊆ A.val ∧
      Disjoint C.val B.val ∧ V ∈ 𝓝 (e n) ∧ Disjoint B.val V := by
    obtain ⟨x, hx, hxe⟩ := fresh A (e n)
    obtain ⟨y, hy, hyx⟩ := fresh A x
    obtain ⟨P, Q, hp, hq, hyp, hxq, hd⟩ := t2_separation hyx
    obtain ⟨R, V, hr, hv, hxr, hev, hd'⟩ := t2_separation hxe
    refine ⟨⟨A.val ∩ (Q ∩ R), A.property.1.inter (hq.inter hr), ⟨x, hx, hxq, hxr⟩,
        inter_subset_left.trans A.property.2.2⟩,
      ⟨A.val ∩ P, A.property.1.inter hp, ⟨y, hy, hyp⟩, inter_subset_left.trans A.property.2.2⟩,
      V, inter_subset_left, inter_subset_left, ?_, hv.mem_nhds hev, ?_⟩
    · exact hd.mono inter_subset_right (fun _ h ↦ h.2.1)
    · exact hd'.mono_left (fun _ h ↦ h.2.2)
  choose B C V hb hc hd hv hs using step
  let A : ℕ → D := Nat.rec ⟨W, hw, hne, Subset.rfl⟩ fun n a ↦ B a n
  have ha : Antitone (fun n ↦ (A n).val) := antitone_nat_of_succ_le (fun n ↦ hb (A n) n)
  let U (n : ℕ) := (C (A n) n).val
  have sub {i j : ℕ} (h : i < j) : U j ⊆ (B (A i) i).val :=
    (hc (A j) j).trans (ha (show i + 1 ≤ j from h))
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    (hd (A i) i).mono_right (sub h)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun x ↦ ?_, fun n ↦ (C (A n) n).property⟩
  obtain ⟨i, rfl⟩ := he x
  refine ⟨_, hv (A i) i, ?_⟩
  filter_upwards [eventually_gt_atTop i] with j hj
  exact (hs (A i) i).mono_left (sub hj)

/-- A countable Hausdorff strongly locally homogeneous space whose homeomorphisms
all have finite order must be finite. -/
theorem finite_of_countable_slh_torsion (X : Type*) [TopologicalSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [Countable X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
    (U n) ((hu n).1.mem_nhds (hq n)) n
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n ((maps_patch_piece hf n).iterate i (hq n))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.CountableClopenCovers
section _Consolidated_028

/-!
# Clopen covers of homogeneous spaces with countable homeomorphism group

A clopen cover without a finite subcover yields a locally finite sequence of
disjoint clopen pieces. We can arrange for two points in each piece to be
separated by a clopen cut. Patching homeomorphisms that interchange such
points gives a diagonal contradiction. A finite clopen cover suffices for
the fixed-point removal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Filter Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]

private theorem move_in_clopen {U B : Set X} (hu : IsClopen U) (hb : IsClopen B)
    {x y : X} (hx : x ∈ U) (hy : y ∈ U) (hxb : x ∈ B) (hyb : y ∉ B) :
    ∃ f : X ≃ₜ X, (∀ z ∉ U, f z = z) ∧ f x = y := by
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  let A := (U ∩ B) ∩ e ⁻¹' (U ∩ Bᶜ)
  have ha : IsClopen A := (hu.inter hb).inter ((hu.inter hb.compl).preimage e.continuous)
  have hxa : x ∈ A := ⟨⟨hx, hxb⟩, show e x ∈ U ∩ Bᶜ by rw [he]; exact ⟨hy, hyb⟩⟩
  have hd : ∀ z ∈ A, e z ∉ A := fun _ hz h ↦ hz.2.2 h.1.2
  refine ⟨clopenSwap e A ha hd, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxa).trans he⟩
  intro z hz
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hz h.1.1
  · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))

variable [CountableHomeomorphismGroup X]

/-- A choice of one clopen neighbourhood at each point has a finite subcover. -/
theorem finite_clopen_subcover (B : X → Set X) (hb : ∀ x, IsClopen (B x))
    (hm : ∀ x, x ∈ B x) : ∃ s : Finset X, univ ⊆ ⋃ i ∈ s, B i := by
  classical
  let W (s : Finset X) := ⋃ i ∈ s, B i
  have hw (s : Finset X) : IsClopen (W s) := by
    induction s using Finset.induction_on with
    | empty => simp [W, isClopen_empty]
    | @insert i s _ ih => simpa [W] using (hb i).union ih
  have hmono : Monotone W := fun _ _ h ↦ biUnion_subset_biUnion_left (fun _ hx ↦ h hx)
  by_contra! h
  have miss (s : Finset X) : ∃ x, x ∉ W s := by
    by_contra! hn
    exact h s (fun x _ ↦ hn x)
  obtain ⟨x₀, _⟩ := miss ∅
  have : Nonempty X := ⟨x₀⟩
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) (s : Finset X) : ∃ t : Finset X, s ⊆ t ∧ e n ∈ W t ∧
      ∃ f : X ≃ₜ X, (∀ z ∉ W t \ W s, f z = z) ∧ ∃ z ∈ W t \ W s, f z ≠ g n z := by
    obtain ⟨x, hx⟩ := miss s
    obtain ⟨y, hy⟩ := miss (insert x s)
    have hxy : y ∉ B x := fun h ↦ hy (mem_iUnion₂.mpr ⟨x, Finset.mem_insert_self _ _, h⟩)
    have hy' : y ∉ W s := fun h ↦ hy (hmono (Finset.subset_insert _ _) h)
    let t := insert (e n) (insert y (insert x s))
    have mem (a) (h : a ∈ t) : a ∈ W t := mem_iUnion₂.mpr ⟨a, h, hm a⟩
    have hxu : x ∈ W t \ W s := ⟨mem x (by simp [t]), hx⟩
    have hyu : y ∈ W t \ W s := ⟨mem y (by simp [t]), hy'⟩
    refine ⟨t, fun a ha ↦ by simp [t, ha], mem _ (by simp [t]), ?_⟩
    by_cases hfix : g n x = x
    · obtain ⟨f, hf, hf'⟩ := move_in_clopen ((hw t).inter (hw s).compl) (hb x) hxu hyu (hm x) hxy
      exact ⟨f, hf, x, hxu, fun h ↦ hxy ((hf'.symm.trans (h.trans hfix)).symm ▸ hm x)⟩
    exact ⟨Homeomorph.refl _, fun _ _ ↦ rfl, x, hxu, Ne.symm hfix⟩
  choose nextStep hsub hin f hf hdiff using step
  let S : ℕ → Finset X := Nat.rec ∅ nextStep
  have hs : Monotone S := monotone_nat_of_le_succ fun n ↦ hsub n (S n)
  let U (n : ℕ) := W (S (n + 1)) \ W (S n)
  have sep {i j : ℕ} (hij : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2 (hmono (hs hij) hi.1)
  have hd : Pairwise (Disjoint on U) :=
    fun _ _ h ↦ (lt_or_gt_of_ne h).elim sep (fun h ↦ (sep h).symm)
  have hl (x : X) : ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨W (S (k + 1)), (hw _).isOpen.mem_nhds (hin k (S k)), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun _ h ↦
      disjoint_left.mpr fun _ hu hv ↦ hu.2 (hmono (hs h) hv)
  obtain ⟨k, hk⟩ := exists_locally_finite_patch U hd hl (fun n ↦ f n (S n)) (fun n ↦ hf n (S n))
  obtain ⟨n, rfl⟩ := hg k
  obtain ⟨x, hx, hne⟩ := hdiff n (S n)
  exact hne (hk n hx).symm

/-- A homogeneous space with countably many homeomorphisms and the homeomorphism
fixed-point property is connected. -/
theorem connected_of_countableHomeo_homogeneous_hfpp [HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X := by
  classical
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_contra! h
  obtain ⟨a, ha⟩ := h.1
  obtain ⟨b, hb⟩ := nonempty_compl.mpr h.2
  have cover (x : X) : ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    obtain ⟨V, hv, hx, y, hy⟩ : ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ y, y ∉ V := by
      by_cases e : x ∈ U
      · exact ⟨U, hu, e, b, hb⟩
      exact ⟨Uᶜ, hu.compl, e, a, not_not.mpr ha⟩
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact ⟨V ∩ g ⁻¹' Vᶜ, hv.inter (hv.compl.preimage g.continuous), ⟨hx, hy⟩,
      g, fun _ h₁ h₂ ↦ h₁.2 h₂.1⟩
  choose B hB hx g hg using cover
  obtain ⟨s, hs⟩ := finite_clopen_subcover B hB hx
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

end TopologyByExample.HomeoGroups

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.CountableClopens
section _Consolidated_029

/-!
# Countable homeomorphism groups of totally separated spaces

A diagonal argument on an infinite clopen partition rules out countably many
homeomorphisms acting transitively on an infinite totally separated space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem different_in_open (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    {W : Set X} (ho : IsOpen W) (hw : W.Nonempty) (z : X) : ∃ x ∈ W, x ≠ z := by
  by_contra! h
  obtain ⟨x, hx⟩ := hw
  have e : W = {z} := Subset.antisymm (fun y hy ↦ h y hy)
    (singleton_subset_iff.mpr (h x hx ▸ hx))
  exact hn z (e ▸ ho)

private theorem pieces [TotallySeparatedSpace X] (hn : ∀ x : X, ¬ IsOpen ({x} : Set X)) (e : ℕ → X)
    (he : Surjective e) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧ (∀ n, IsClopen (U n) ∧ (U n).Nonempty) ∧
      ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
  let C := {W : Set X // IsClopen W ∧ W.Nonempty}
  have step (n : ℕ) (W : C) :
      ∃ V : C, V.val ⊆ W.val ∧ e n ∉ V.val ∧ (W.val \ V.val).Nonempty := by
    obtain ⟨x, hx, hxe⟩ := different_in_open hn W.property.1.isOpen W.property.2 (e n)
    obtain ⟨y, hy, hyx⟩ := different_in_open hn W.property.1.isOpen W.property.2 x
    obtain ⟨A, ha, hxa, hea⟩ := exists_isClopen_of_totally_separated hxe
    obtain ⟨B, hb, hxb, hyb⟩ := exists_isClopen_of_totally_separated hyx.symm
    exact ⟨⟨W.val ∩ (A ∩ B), W.property.1.inter (ha.inter hb), x, hx, hxa, hxb⟩,
      inter_subset_left, fun h ↦ hea h.2.1, y, hy, fun h ↦ hyb h.2.2⟩
  choose shrink hsub hout hne using step
  let W : ℕ → C := Nat.rec ⟨univ, isClopen_univ, e 0, mem_univ _⟩ shrink
  have ha : Antitone (fun n ↦ (W n).val) := antitone_nat_of_succ_le fun n ↦ hsub n (W n)
  let U := fun n ↦ (W n).val \ (W (n+1)).val
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hi.2 (ha (Nat.succ_le_of_lt h) hj.1)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun n ↦ ⟨(W n).property.1.inter (W (n+1)).property.1.compl, hne n (W n)⟩, ?_⟩
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(W (n+1)).valᶜ, (W (n+1)).property.1.compl.isOpen.mem_nhds (hout n (W n)), ?_⟩
  exact (eventually_ge_atTop (n+1)).mono fun i hi ↦
    disjoint_left.mpr fun _ hu hv ↦ hv (ha hi hu.1)

variable [TotallySeparatedSpace X] [HomogeneousSpace X]

private theorem disagree (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (U : Set X) (hU : IsClopen U) (hne : U.Nonempty) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∃ x ∈ U, f x ≠ g x := by
  obtain ⟨x, hx⟩ := hne
  by_cases he : g x = x
  · obtain ⟨y, hy, hyx⟩ := different_in_open hn hU.isOpen ⟨x, hx⟩ x
    obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hyx.symm
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have hxB : x ∈ B := ⟨⟨hx, hxA⟩, show e x ∈ U ∩ Aᶜ by rw [hxy]; exact ⟨hy, hyA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, ?_, x, hx, ?_⟩
    · intro z hz
      apply clopenSwap_apply_of_not_mem
      · exact fun h ↦ hz h.1.1
      · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
    · rw [clopenSwap_apply_of_mem _ _ _ _ hxB, hxy, he]
      exact hyx
  · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, x, hx, Ne.symm he⟩

/-- An infinite homogeneous totally separated space has uncountably many homeomorphisms. -/
theorem finite_of_totallySeparated_countableHomeo [CountableHomeomorphismGroup X] :
    Finite X := by
  by_contra hinf
  have : Infinite X := ⟨hinf⟩
  have hn (x : X) (ho : IsOpen ({x} : Set X)) : False := by
    have : DiscreteTopology X := by
      apply discreteTopology_iff_isOpen_singleton.mpr
      intro y
      obtain ⟨f, rfl⟩ := HomogeneousSpace.out x y
      simpa using f.isOpenMap _ ho
    exact hinf discrete_countableHomeo_finite
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨a, ha⟩ := exists_surjective_nat X
  obtain ⟨U, hd, hu, hl⟩ := pieces hn a ha
  choose f hf hdiff using fun n ↦ disagree hn (U n) (hu n).1 (hu n).2 (e n)
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd hl f hf
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, hne⟩ := hdiff n
  exact hne (hg n hx).symm

/-- Countable strongly locally homogeneous Hausdorff spaces with countably many
homeomorphisms are finite. -/
theorem finite_of_countable_slh_countableHomeo (X : Type*) [TopologicalSpace X]
    [T2Space X] [StronglyLocallyHomogeneousSpace X] [Countable X]
    [CountableHomeomorphismGroup X] : Finite X := by
  suffices DiscreteTopology X from discrete_countableHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) : ∃ f : X ≃ₜ X, (∀ x, x ∉ U n → f x = x) ∧ f (q n) ≠ e n (q n) := by
    by_cases h : e n (q n) = q n
    · obtain ⟨f, hf, hr⟩ := exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
        (U n) ((hu n).1.mem_nhds (hq n)) 1
      exact ⟨f, hf, by rw [h]; exact hr 1 Nat.zero_lt_one le_rfl⟩
    · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, Ne.symm h⟩
  choose f hf hr using step
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, rfl⟩ := he g
  exact hr n (hg n (hq n)).symm

end TopologyByExample.HomeoGroups

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.HairyDendrite
section _Consolidated_030

/-!
# Combs of hairs on a rigid continuum

There is a metrizable rigid space that is not a Baire space.

Let `D` be a rigid, locally connected, connected, separable metrizable space without isolated
points (the rigid dendrite), `r ∈ D`, and `B ⊆ D` countable and dense. Let `X ⊆ D × D` be the
union of the base `D × {r}` and the hairs `{b} × D` for `b ∈ B`.

* The hairs minus the base form a nonempty open subset of `X`, covered by the countably many
  closed sets `{b} × D`, each with dense complement since `B` has no isolated points. So `X` is
  not a Baire space.
* `X` is locally connected exactly at the base points: a small neighbourhood of a point off the
  base projects into the countable set `B`, so its preconnected subsets lie in one hair, while
  any neighbourhood of `(d, r)` contains a union of `U × {r}` and segments `{b} × V`, with `U` and
  `V` connected.
* A homeomorphism therefore preserves the base, and induces a homeomorphism of `D`, which is the
  identity. It maps each hair into a connected set whose first coordinates lie in `B`, hence into
  the same hair, and again induces a homeomorphism of `D`.

The declarations are in the namespace `TopologyByExample.HairyDendrite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HairyDendrite

variable {D : Type}

/-- The base `D × {r}` together with the hairs `{b} × D` over the points `b ∈ B`. -/
def Comb (B : Set D) (r : D) : Set (D × D) := {p | p.2 = r ∨ p.1 ∈ B}

variable [TopologicalSpace D] (B : Set D) (r : D)

/-- The comb as a space. -/
abbrev X : Type := ↥(Comb B r)

/-- The base point over `d`. -/
def base (d : D) : X B r := ⟨(d, r), Or.inl rfl⟩

/-- The point at height `z` on the hair over `b ∈ B`. -/
def hair {b : D} (hb : b ∈ B) (z : D) : X B r := ⟨(b, z), Or.inr hb⟩

/-- Local connectedness at a point. -/
def LocConnAt {Y : Type} [TopologicalSpace Y] (x : Y) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsPreconnected V

/-- Local connectedness at a point is preserved by homeomorphisms. -/
theorem locConnAt_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x : Y} (hx : LocConnAt x) :
    LocConnAt (h x) := by
  intro U hU
  have hU' : h ⁻¹' U ∈ 𝓝 x := h.continuous.continuousAt.preimage_mem_nhds hU
  obtain ⟨V, hV, hVU, hVc⟩ := hx _ hU'
  exact ⟨h '' V, h.isOpenMap.image_mem_nhds hV, by rintro _ ⟨y, hy, rfl⟩; exact hVU hy,
    hVc.image _ h.continuous.continuousOn⟩

/-- In a rigid space, a continuous map with a continuous inverse is the identity. -/
theorem eq_of_homeomorph [TopologyByExample.RigidSpace D] {g g' : D → D} (hg : Continuous g)
    (hg' : Continuous g') (h1 : ∀ d, g' (g d) = d) (h2 : ∀ d, g (g' d) = d) (d : D) :
    g d = d := by
  let e : D ≃ₜ D :=
    { toFun := g, invFun := g', left_inv := h1, right_inv := h2, continuous_toFun := hg,
      continuous_invFun := hg' }
  have he := TopologyByExample.RigidSpace.out e
  exact DFunLike.congr_fun he d

variable {B r}

/-- Points of `B` other than `b` come close to any point, at any height. -/
theorem exists_near [T1Space D] (hB : Dense B) (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) (q : X B r)
    {V : Set (X B r)} (hV : V ∈ 𝓝 q) (b : D) :
    ∃ b', ∃ hb' : b' ∈ B, b' ≠ b ∧ hair B r hb' q.val.2 ∈ V := by
  obtain ⟨t, ht, htV⟩ := (mem_nhds_subtype _ q V).1 hV
  have ht' : {d | (d, q.val.2) ∈ t} ∈ 𝓝 q.val.1 :=
    (Continuous.prodMk_left q.val.2).continuousAt.preimage_mem_nhds ht
  have hd : Dense (B ∩ {b}ᶜ) :=
    hB.inter_of_isOpen_right (dense_compl_singleton_iff_not_open.2 (hiso b))
      isOpen_compl_singleton
  obtain ⟨b', hb't, hb'B, hb'b⟩ :=
    mem_closure_iff_nhds.1 (hd.closure_eq ▸ mem_univ q.val.1) _ ht'
  exact ⟨b', hb'B, hb'b, htV hb't⟩

/-- The comb is locally connected at base points. -/
theorem locConnAt_base [LocallyConnectedSpace D] (d : D) : LocConnAt (base B r d) := by
  intro U hU
  obtain ⟨t, ht, htU⟩ := (mem_nhds_subtype _ _ U).1 hU
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 ht
  obtain ⟨u', ⟨hu'o, hdu', hu'c⟩, hu'u⟩ :=
    (LocallyConnectedSpace.open_connected_basis d).mem_iff.1 hu
  obtain ⟨v', ⟨hv'o, hrv', hv'c⟩, hv'v⟩ :=
    (LocallyConnectedSpace.open_connected_basis r).mem_iff.1 hv
  refine ⟨Subtype.val ⁻¹' (u' ×ˢ v'), ?_, ?_, ?_⟩
  · exact (continuous_subtypeVal.isOpen_preimage _ (hu'o.prod hv'o)).mem_nhds ⟨hdu', hrv'⟩
  · intro q hq
    exact htU (huv ⟨hu'u hq.1, hv'v hq.2⟩)
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
      Subtype.range_coe]
    have hrow : IsPreconnected (u' ×ˢ ({r} : Set D)) :=
      hu'c.isPreconnected.prod isPreconnected_singleton
    have hrowsub : u' ×ˢ ({r} : Set D) ⊆ u' ×ˢ v' ∩ Comb B r := fun p hp ↦
      ⟨⟨hp.1, (mem_singleton_iff.1 hp.2) ▸ hrv'⟩, Or.inl hp.2⟩
    refine isPreconnected_of_forall (d, r) fun y hy ↦ ?_
    rcases hy.2 with hyr | hyB
    · refine ⟨_, hrowsub, ⟨hdu', rfl⟩, ⟨hy.1.1, hyr⟩, hrow⟩
    · refine ⟨u' ×ˢ ({r} : Set D) ∪ {y.1} ×ˢ v', union_subset hrowsub ?_, Or.inl ⟨hdu', rfl⟩,
        Or.inr ⟨rfl, hy.1.2⟩, ?_⟩
      · intro p hp
        exact ⟨⟨(mem_singleton_iff.1 hp.1) ▸ hy.1.1, hp.2⟩,
          Or.inr ((mem_singleton_iff.1 hp.1) ▸ hyB)⟩
      · exact hrow.union (y.1, r) ⟨hy.1.1, rfl⟩ ⟨rfl, hrv'⟩
          (isPreconnected_singleton.prod hv'c.isPreconnected)

/-- The comb is not locally connected off the base. -/
theorem not_locConnAt [MetrizableSpace D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) {q : X B r} (hq : q.val.2 ≠ r) :
    ¬LocConnAt q := by
  intro hlc
  have hU : {p : X B r | p.val.2 ≠ r} ∈ 𝓝 q :=
    (isOpen_compl_singleton.preimage (continuous_snd.comp continuous_subtypeVal)).mem_nhds hq
  obtain ⟨V, hV, hVU, hVc⟩ := hlc _ hU
  obtain ⟨b', hb', hne, hmem⟩ := exists_near hB hiso q hV q.val.1
  have hpc : IsPreconnected ((fun p : X B r ↦ p.val.1) '' V) :=
    hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn
  have hsub : (fun p : X B r ↦ p.val.1) '' V ⊆ B := by
    rintro _ ⟨p, hp, rfl⟩
    exact p.property.resolve_left (hVU hp)
  exact hne (hBc.isTotallyDisconnected _ hsub hpc ⟨_, hmem, rfl⟩
    ⟨q, mem_of_mem_nhds hV, rfl⟩)

/-- The base is the set of points of local connectedness. -/
theorem locConnAt_iff [MetrizableSpace D] [LocallyConnectedSpace D] (hB : Dense B)
    (hBc : B.Countable) (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) (q : X B r) :
    LocConnAt q ↔ q.val.2 = r := by
  refine ⟨fun h ↦ by_contra fun hq ↦ not_locConnAt hB hBc hiso hq h, fun h ↦ ?_⟩
  have hq : q = base B r q.val.1 := Subtype.ext (Prod.ext rfl h)
  rw [hq]
  exact locConnAt_base _

/-- The comb over a rigid space is rigid. -/
theorem rigidSpace [MetrizableSpace D] [LocallyConnectedSpace D] [PreconnectedSpace D]
    [TopologyByExample.RigidSpace D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) : TopologyByExample.RigidSpace (X B r) := by
  refine ⟨fun h ↦ ?_⟩
  have hbase : ∀ (k : X B r ≃ₜ X B r) (q : X B r), (k q).val.2 = r ↔ q.val.2 = r := by
    intro k q
    rw [← locConnAt_iff hB hBc hiso, ← locConnAt_iff hB hBc hiso]
    refine ⟨fun hk ↦ ?_, locConnAt_map k⟩
    simpa using locConnAt_map k.symm hk
  have hbase' : ∀ (k : X B r ≃ₜ X B r) (d : D), k (base B r d) = base B r (k (base B r d)).val.1 :=
    fun k d ↦ Subtype.ext (Prod.ext rfl ((hbase k _).2 rfl))
  have hcb : Continuous (base B r) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  have hg : ∀ d, (h (base B r d)).val.1 = d := by
    refine eq_of_homeomorph
      (continuous_fst.comp (continuous_subtypeVal.comp (h.continuous.comp hcb)))
      (continuous_fst.comp (continuous_subtypeVal.comp (h.symm.continuous.comp hcb)))
      (fun d ↦ ?_) (fun d ↦ ?_)
    · simp only [Function.comp_apply]
      rw [← hbase' h, Homeomorph.symm_apply_apply]
      rfl
    · simp only [Function.comp_apply]
      rw [← hbase' h.symm, Homeomorph.apply_symm_apply]
      rfl
  have hfixb : ∀ d, h (base B r d) = base B r d := fun d ↦ by
    rw [hbase' h, hg]
  have hhair : ∀ (k : X B r ≃ₜ X B r), (∀ d, k (base B r d) = base B r d) →
      ∀ {b : D} (hb : b ∈ B) (z : D), (k (hair B r hb z)).val.1 = b := by
    intro k hk b hb z
    have hch : Continuous (hair B r hb) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    have hpc : IsPreconnected ((fun p : X B r ↦ p.val.1) '' (k '' range (hair B r hb))) :=
      (isPreconnected_range hch).image _ k.continuous.continuousOn |>.image _
        (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hsub : (fun p : X B r ↦ p.val.1) '' (k '' range (hair B r hb)) ⊆ B := by
      rintro _ ⟨_, ⟨_, ⟨w, rfl⟩, rfl⟩, rfl⟩
      by_cases hw : w = r
      · have : hair B r hb w = base B r b := Subtype.ext (Prod.ext rfl hw)
        rw [this, hk]
        exact hb
      · exact (k (hair B r hb w)).property.resolve_left fun h' ↦ hw ((hbase k _).1 h')
    have hr : hair B r hb r = base B r b := rfl
    refine hBc.isTotallyDisconnected _ hsub hpc ⟨_, ⟨hair B r hb z, mem_range_self z, rfl⟩, rfl⟩
      ⟨_, ⟨hair B r hb r, mem_range_self r, rfl⟩, ?_⟩
    change (k (hair B r hb r)).val.1 = b
    rw [hr, hk]
    rfl
  have hfixb' : ∀ d, h.symm (base B r d) = base B r d := fun d ↦ by
    conv_lhs => rw [← hfixb d]
    exact h.symm_apply_apply _
  have hhairEq : ∀ (k : X B r ≃ₜ X B r), (∀ d, k (base B r d) = base B r d) →
      ∀ {b : D} (hb : b ∈ B) (z : D), k (hair B r hb z) = hair B r hb (k (hair B r hb z)).val.2 :=
    fun k hk b hb z ↦ Subtype.ext (Prod.ext (hhair k hk hb z) rfl)
  have hfixh : ∀ {b : D} (hb : b ∈ B) (z : D), h (hair B r hb z) = hair B r hb z := by
    intro b hb z
    have hch : Continuous (hair B r hb) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    have hk : ∀ z, (h (hair B r hb z)).val.2 = z := by
      refine eq_of_homeomorph
        (continuous_snd.comp (continuous_subtypeVal.comp (h.continuous.comp hch)))
        (continuous_snd.comp (continuous_subtypeVal.comp (h.symm.continuous.comp hch)))
        (fun d ↦ ?_) (fun d ↦ ?_)
      · simp only [Function.comp_apply]
        rw [← hhairEq h hfixb hb, Homeomorph.symm_apply_apply]
        rfl
      · simp only [Function.comp_apply]
        rw [← hhairEq h.symm hfixb' hb, Homeomorph.apply_symm_apply]
        rfl
    rw [hhairEq h hfixb hb, hk]
  ext q : 1
  change h q = q
  by_cases hq : q.val.2 = r
  · have : q = base B r q.val.1 := Subtype.ext (Prod.ext rfl hq)
    rw [this, hfixb]
  · have hqB : q.val.1 ∈ B := q.property.resolve_left hq
    have : q = hair B r hqB q.val.2 := rfl
    rw [this, hfixh]

/-- The comb is not a Baire space. -/
theorem not_baireSpace [T1Space D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) : ¬BaireSpace (X B r) := by
  intro _
  have hopen : ∀ b ∈ B, IsOpen {q : X B r | q.val.1 = b}ᶜ := fun b _ ↦
    (isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)).isOpen_compl
  have hdense : ∀ b ∈ B, Dense {q : X B r | q.val.1 = b}ᶜ := by
    intro b _
    refine fun q ↦ mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨b', hb', hne, hmem⟩ := exists_near hB hiso q hV b
    exact ⟨_, hmem, hne⟩
  have hd := dense_biInter_of_isOpen hopen hBc hdense
  have hsub : (⋂ b ∈ B, {q : X B r | q.val.1 = b}ᶜ) ⊆ {q : X B r | q.val.2 = r} := by
    intro q hq
    by_contra hne
    exact (mem_iInter₂.1 hq q.val.1 (q.property.resolve_left hne)) rfl
  have hcl : IsClosed {q : X B r | q.val.2 = r} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have : Nonempty D := ⟨r⟩
  obtain ⟨b, hb⟩ := hB.nonempty
  obtain ⟨z, hz⟩ := (dense_compl_singleton_iff_not_open.2 (hiso r)).nonempty
  have hmem := (hcl.closure_subset_iff.2 hsub) (hd.closure_eq ▸ mem_univ (hair B r hb z))
  exact hz hmem

end TopologyByExample.HairyDendrite

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.HereditarilyConnectedDispersion
section _Consolidated_031

/-!
# Cardinality criteria for biconnected hereditarily connected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X]

private theorem no_four_embedding [BiconnectedSpace X] (f : Fin 4 ↪ X) : False := by
  let s : Set X := {f 0, f 1}
  have h0 : f 0 ∈ s := by simp [s]
  have h1 : f 1 ∈ s := by simp [s]
  have h2 : f 2 ∈ sᶜ := by simp [s, f.injective.eq_iff]
  have h3 : f 3 ∈ sᶜ := by simp [s, f.injective.eq_iff]
  rcases BiconnectedSpace.partition_subsingleton s sᶜ
    (HereditarilyConnectedSpace.isPreconnected _) (HereditarilyConnectedSpace.isPreconnected _)
    disjoint_compl_right (union_compl_self _) with hs | ht
  · have he := f.injective (hs h0 h1)
    norm_num at he
  · have he := f.injective (ht h2 h3)
    norm_num at he

/-- A hereditarily connected biconnected space is finite. -/
theorem finite_of_hereditarilyConnected_biconnected [BiconnectedSpace X] : Finite X := by
  by_contra hn
  let : Infinite X := not_finite_iff_infinite.mp hn
  exact no_four_embedding (Fin.valEmbedding.trans (Infinite.natEmbedding X))

/-- A hereditarily connected space is biconnected exactly when it has at most three points. -/
theorem biconnectedSpace_iff_finite_card_le_three :
    BiconnectedSpace X ↔ Finite X ∧ Nat.card X ≤ 3 := by
  constructor
  · intro h
    have hF := finite_of_hereditarilyConnected_biconnected (X := X)
    refine ⟨hF, ?_⟩
    let : Fintype X := Fintype.ofFinite X
    by_contra! hn
    have hle : Fintype.card (Fin 4) ≤ Fintype.card X := by
      rw [Fintype.card_fin]
      rw [Nat.card_eq_fintype_card] at hn
      omega
    exact no_four_embedding (Function.Embedding.nonempty_of_card_le hle).some
  · rintro ⟨_, h⟩
    let : PreconnectedSpace X := ⟨HereditarilyConnectedSpace.isPreconnected _⟩
    exact DispersionExamples.biconnected_of_card_le_three h

/-- A hereditarily connected space has a dispersion point exactly when it has one or two points. -/
theorem hasDispersionPoint_iff_finite_card_le_two :
    HasDispersionPoint X ↔ Nonempty X ∧ Finite X ∧ Nat.card X ≤ 2 := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := h.exists_point
    have hF := finite_of_hereditarilyConnected_biconnected (X := X)
    refine ⟨⟨x⟩, hF, ?_⟩
    have hs := hx _ subset_rfl (HereditarilyConnectedSpace.isPreconnected _)
    have hn := ncard_le_one_iff_subsingleton.mpr hs
    rw [ncard_compl, ncard_singleton] at hn
    omega
  · rintro ⟨_, _, h⟩
    let : PreconnectedSpace X := ⟨HereditarilyConnectedSpace.isPreconnected _⟩
    exact DispersionExamples.dispersion_of_card_le_two h

/-- The right-order three-point chain is biconnected. -/
theorem three_point_chain_biconnected : BiconnectedSpace (WithUpper (Fin 3)) := by
  let : HereditarilyConnectedSpace (WithUpper (Fin 3)) :=
    RightOrderTopologies.hereditarilyConnectedSpace
  apply biconnectedSpace_iff_finite_card_le_three.mpr
  refine ⟨Finite.of_equiv (Fin 3) WithUpper.toUpper, ?_⟩
  rw [Nat.card_congr WithUpper.toUpper.symm]
  norm_num

/-- The right-order three-point chain has no dispersion point. -/
theorem three_point_chain_not_hasDispersionPoint : ¬ HasDispersionPoint (WithUpper (Fin 3)) := by
  let : HereditarilyConnectedSpace (WithUpper (Fin 3)) :=
    RightOrderTopologies.hereditarilyConnectedSpace
  intro h
  have hn := (hasDispersionPoint_iff_finite_card_le_two.mp h).2.2
  rw [Nat.card_congr WithUpper.toUpper.symm] at hn
  norm_num at hn

end TopologyByExample

end

end _Consolidated_031
