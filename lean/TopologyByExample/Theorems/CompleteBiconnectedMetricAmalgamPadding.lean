/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamNormalize
public import Mathlib.Topology.MetricSpace.Gluing

/-!
# Padding a bounded piece by its missing core labels

The missing labels are added as isolated points at distance one. The resulting
complete piece contains an isometric copy of the whole discrete core.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

/-- A type equipped with the discrete metric of unit separation. -/
structure DiscreteCore (K : Type*) where
  /-- The underlying label. -/
  val : K

namespace DiscreteCore

variable {K : Type*}

instance : MetricSpace (DiscreteCore K) := by
  classical
  exact
    { dist := fun x y ↦ if x = y then 0 else 1
      dist_self := fun x ↦ by simp
      dist_comm := fun x y ↦ by simp only [eq_comm]
      dist_triangle := fun x y z ↦ by
        by_cases hxy : x = y <;> by_cases hyz : y = z <;>
          by_cases hxz : x = z <;> simp_all
      eq_of_dist_eq_zero := fun {x y} h ↦ by simpa using h }

/-- Distinct labels have distance one. -/
theorem dist_eq_one {x y : DiscreteCore K} (h : x ≠ y) : dist x y = 1 := by
  classical
  change (if x = y then 0 else 1) = 1
  simp [h]

instance : DiscreteUniformity (DiscreteCore K) := by
  constructor
  apply Metric.uniformSpace_eq_bot.mpr
  refine ⟨1, zero_lt_one, fun x y hxy ↦ ?_⟩
  exact le_of_eq (dist_eq_one hxy).symm

/-- Every discrete-core distance is at most one. -/
theorem dist_le_one (x y : DiscreteCore K) : dist x y ≤ 1 := by
  classical
  change (if x = y then (0 : ℝ) else 1) ≤ 1
  split_ifs <;> norm_num

/-- The discrete wrapper is equivalent to the underlying labels. -/
def equiv : DiscreteCore K ≃ K where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl

instance [Nonempty K] : Nonempty (DiscreteCore K) := ⟨⟨Classical.arbitrary K⟩⟩

instance [Infinite K] : Infinite (DiscreteCore K) :=
  Infinite.of_injective equiv.symm equiv.symm.injective

end DiscreteCore

/-- The usual disjoint sum with its standard complete sum metric. -/
def SumMetric (X Y : Type*) := X ⊕ Y

namespace SumMetric

variable {X Y : Type*}

instance [TopologicalSpace X] [TopologicalSpace Y] : TopologicalSpace (SumMetric X Y) :=
  inferInstanceAs (TopologicalSpace (X ⊕ Y))

instance [MetricSpace X] [MetricSpace Y] : MetricSpace (SumMetric X Y) := Metric.metricSpaceSum

instance [MetricSpace X] [MetricSpace Y] [CompleteSpace X] [CompleteSpace Y] :
    CompleteSpace (SumMetric X Y) := inferInstanceAs (CompleteSpace (X ⊕ Y))

instance [TopologicalSpace X] [TopologicalSpace Y]
    [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (SumMetric X Y) := inferInstanceAs (TotallyDisconnectedSpace (X ⊕ Y))

end SumMetric

/-- A disjoint sum whose cross-distances are one. -/
abbrev UnitSum (X Y : Type*) := BoundedMetric (SumMetric X Y)

namespace UnitSum

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

/-- The left inclusion into the unit-distance sum. -/
def inl (x : X) : UnitSum X Y := ⟨Sum.inl x⟩

/-- The right inclusion into the unit-distance sum. -/
def inr (y : Y) : UnitSum X Y := ⟨Sum.inr y⟩

/-- The unit-distance sum has the ordinary disjoint-sum topology. -/
def homeomorph : UnitSum X Y ≃ₜ X ⊕ Y := BoundedMetric.homeomorph

/-- Left distances are the truncated original distances. -/
theorem dist_inl (x y : X) : dist (inl (Y := Y) x) (inl y) = min 1 (dist x y) := rfl

/-- Right distances are the truncated original distances. -/
theorem dist_inr (x y : Y) : dist (inr (X := X) x) (inr y) = min 1 (dist x y) := rfl

/-- Cross-distances in the unit-distance sum are one. -/
theorem dist_inl_inr (x : X) (y : Y) : dist (inl x) (inr y) = 1 := by
  apply min_eq_left
  exact Metric.Sum.one_le_dist_inl_inr

/-- A unit-bounded left summand embeds isometrically. -/
theorem isometry_inl (hX : ∀ x y : X, dist x y ≤ 1) : Isometry (inl (X := X) (Y := Y)) :=
  Isometry.of_dist_eq fun x y ↦ (dist_inl x y).trans (min_eq_right (hX x y))

/-- A unit-bounded right summand embeds isometrically. -/
theorem isometry_inr (hY : ∀ x y : Y, dist x y ≤ 1) : Isometry (inr (X := X) (Y := Y)) :=
  Isometry.of_dist_eq fun x y ↦ (dist_inr x y).trans (min_eq_right (hY x y))

end UnitSum

/-- Add every missing label as an isolated point. -/
abbrev Padding (X K : Type*) (L : Set K) := UnitSum X (DiscreteCore ↥(Lᶜ))

namespace Padding

variable {X K : Type*} [MetricSpace X] (L : Set K) (p : L → X)

/-- The common-core inclusion in a padded piece. -/
def port (k : DiscreteCore K) : Padding X K L := by
  classical
  exact if hk : k.val ∈ L then UnitSum.inl (p ⟨k.val, hk⟩)
    else UnitSum.inr ⟨⟨k.val, hk⟩⟩

omit [MetricSpace X] in
/-- A present label is sent to its original port. -/
theorem port_mem (k : K) (hk : k ∈ L) :
    port L p ⟨k⟩ = UnitSum.inl (p ⟨k, hk⟩) := by simp [port, hk]

omit [MetricSpace X] in
/-- A missing label is sent to its added isolated point. -/
theorem port_notMem (k : K) (hk : k ∉ L) :
    port L p ⟨k⟩ = UnitSum.inr ⟨⟨k, hk⟩⟩ := by simp [port, hk]

/-- Unit-separated original ports and isolated missing labels give an isometric
copy of the entire core. -/
theorem isometry_port (hp : ∀ a b : L, a ≠ b → dist (p a) (p b) = 1) : Isometry (port L p) := by
  classical
  apply Isometry.of_dist_eq
  intro a b
  by_cases hab : a = b
  · simp [hab]
  rw [DiscreteCore.dist_eq_one hab]
  have hv : a.val ≠ b.val := fun h ↦ hab (DiscreteCore.equiv.injective h)
  by_cases ha : a.val ∈ L <;> by_cases hb : b.val ∈ L
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_mem L p _ ha, port_mem L p _ hb, UnitSum.dist_inl]
    rw [hp _ _ (fun h ↦ hv (congrArg Subtype.val h))]
    simp
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_mem L p _ ha, port_notMem L p _ hb, UnitSum.dist_inl_inr]
  · rw [dist_comm, show a = DiscreteCore.mk a.val from rfl,
      show b = DiscreteCore.mk b.val from rfl, port_mem L p _ hb, port_notMem L p _ ha,
      UnitSum.dist_inl_inr]
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_notMem L p _ ha, port_notMem L p _ hb, UnitSum.dist_inr]
    have hn : (DiscreteCore.mk (⟨a.val, ha⟩ : ↥(Lᶜ))) ≠ ⟨⟨b.val, hb⟩⟩ :=
      fun h ↦ hv (congrArg (fun k ↦ k.val.val) h)
    rw [DiscreteCore.dist_eq_one hn]
    simp

/-- Every color in a punctured piece occurs on one of its surviving ports. -/
def DetectsPortColors : Prop :=
  ∀ (F : Set X), F.Finite → ∀ f : ↥(Fᶜ) → Bool, Continuous f →
    ∀ x : ↥(Fᶜ), ∃ (k : L) (hk : p k ∉ F), f ⟨p k, hk⟩ = f x

/-- Adding missing labels preserves robust detection of colors by ports. -/
theorem detectsPortColors (hX : ∀ x y : X, dist x y ≤ 1)
    (hdet : DetectsPortColors L p) (F : Set (Padding X K L)) (hF : F.Finite)
    (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : DiscreteCore K) (hk : port L p k ∉ F), f ⟨port L p k, hk⟩ = f x := by
  let inc : X → Padding X K L := UnitSum.inl
  have hi : Isometry inc := UnitSum.isometry_inl hX
  let P : Set X := inc ⁻¹' F
  have hP : P.Finite := hF.preimage hi.injective.injOn
  let into : ↥(Pᶜ) → ↥(Fᶜ) := fun z ↦ ⟨inc z, z.property⟩
  have hinto : Continuous into := (hi.continuous.comp continuous_subtypeVal).subtype_mk _
  rcases x with ⟨⟨x | x⟩, hx⟩
  · obtain ⟨k, hk, heq⟩ := hdet P hP (f ∘ into) (hf.comp hinto) ⟨x, hx⟩
    have hport : port L p ⟨k.val⟩ = inc (p k) := port_mem L p k.val k.property
    refine ⟨⟨k.val⟩, hport ▸ hk, ?_⟩
    convert heq using 1
    · congr 1
      exact Subtype.ext hport
    · rfl
  · have heq : port L p ⟨x.val.val⟩ = UnitSum.inr x := port_notMem L p _ x.val.property
    refine ⟨⟨x.val.val⟩, heq ▸ hx, ?_⟩
    congr 1
    exact Subtype.ext heq

variable {M : Type*} [MetricSpace M] (g : X → M) (c : K → M)

/-- Extend the carrier map to the newly added labels. -/
def map (x : Padding X K L) : M := Sum.elim g (fun k ↦ c k.val.val) x.val

omit [MetricSpace X] [MetricSpace M] in
/-- The extended map agrees with the original map on the original summand. -/
theorem map_inl (x : X) : map L g c (UnitSum.inl x) = g x := rfl

omit [MetricSpace X] [MetricSpace M] in
/-- The extended map sends a missing label to its carrier point. -/
theorem map_inr (k : DiscreteCore ↥(Lᶜ)) : map L g c (UnitSum.inr k) = c k.val.val := rfl

/-- Padding preserves a unit Lipschitz bound when the carrier has diameter at most one. -/
theorem lipschitz_map (hg : LipschitzWith 1 g) (hM : ∀ a b : M, dist a b ≤ 1) :
    LipschitzWith 1 (map L g c) := by
  apply LipschitzWith.of_dist_le_mul
  rintro ⟨a | a⟩ ⟨b | b⟩ <;> simp only [NNReal.coe_one, one_mul]
  · exact le_min (hM _ _) (hg.dist_le_mul a b |>.trans_eq (one_mul _))
  · exact (hM _ _).trans_eq (UnitSum.dist_inl_inr a b).symm
  · exact (hM _ _).trans_eq ((dist_comm (UnitSum.inr a) (UnitSum.inl b)).trans
      (UnitSum.dist_inl_inr b a)).symm
  · by_cases hab : a = b
    · simp [hab]
    · change dist (c a.val.val) (c b.val.val) ≤ min 1 (dist a b)
      rw [DiscreteCore.dist_eq_one hab, min_self]
      exact hM _ _

omit [MetricSpace X] [MetricSpace M] in
/-- The padded map has the prescribed value at every core port. -/
theorem map_port (hc : ∀ k : L, g (p k) = c k) (k : DiscreteCore K) :
    map L g c (port L p k) = c k.val := by
  classical
  by_cases hk : k.val ∈ L
  · rw [show k = DiscreteCore.mk k.val from rfl, port_mem L p _ hk, map_inl, hc]
  · rw [show k = DiscreteCore.mk k.val from rfl, port_notMem L p _ hk, map_inr]

omit [MetricSpace X] [MetricSpace M] in
/-- Singleton core fibers are preserved when missing labels are padded in. -/
theorem eq_port_of_map_eq (hc : Injective c)
    (hcore : ∀ x k, g x = c k → ∃ hk : k ∈ L, x = p ⟨k, hk⟩)
    (x : Padding X K L) (k : DiscreteCore K) (hx : map L g c x = c k.val) :
    x = port L p k := by
  classical
  rcases x with ⟨x | x⟩
  · obtain ⟨hk, heq⟩ := hcore x k.val hx
    rw [show k = DiscreteCore.mk k.val from rfl, port_mem L p _ hk, heq]
    rfl
  · have heq : x.val.val = k.val := hc hx
    have hk : k.val ∉ L := heq ▸ x.val.property
    rw [show k = DiscreteCore.mk k.val from rfl, port_notMem L p _ hk]
    exact congrArg (fun z ↦ UnitSum.inr (X := X) (DiscreteCore.mk z))
      (Subtype.ext heq)

end Padding

end TopologyByExample.MetricAmalgam
