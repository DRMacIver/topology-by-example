/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianActions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.RigidT0
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.InseparableActions
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms along chains of specialisations

In a completely normal Artinian space there are only finitely many ways
a homeomorphism can permute the classes of indistinguishable points.
In a hereditarily connected Artinian space each class is invariant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ArtinianSpace

variable [ArtinianSpace X]

private theorem inseparable_of_comparable (e d : X ≃ₜ X) (x : X)
    (h : e x ⤳ d x ∨ d x ⤳ e x) : Inseparable (e x) (d x) := by
  have rev (a b : X ≃ₜ X) (h : a x ⤳ b x) : b x ⤳ a x := by
    have hr := reverse_specializes (b.symm.trans a) (b x) (by
      simpa only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] using h)
    simpa only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] using hr
  exact h.elim (fun he ↦ he.antisymm (rev e d he)) fun hd ↦ (rev d e hd).antisymm hd

/-- A homeomorphism of a hereditarily connected Artinian space sends every point
to one indistinguishable from it. -/
theorem inseparable_image [HereditarilyConnectedSpace X] (e : X ≃ₜ X) (x : X) :
    Inseparable (e x) x :=
  inseparable_of_comparable e (Homeomorph.refl X) x
    (HereditarilyConnectedSpace.specializes_or_specializes (e x) x)

/-- A hereditarily connected Artinian T₀ space is rigid. -/
theorem rigid [HereditarilyConnectedSpace X] [T0Space X] : RigidSpace X :=
  ⟨fun e ↦ Homeomorph.ext fun x ↦ (inseparable_image e x).eq⟩

/-- In the infinite hereditarily connected case a countable group fixes some point. -/
theorem fixed_of_infinite [HereditarilyConnectedSpace X] [CountableHomeomorphismGroup X]
    (hi : ¬ Finite X) : HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  by_contra hn
  apply hi
  apply finite_univ_iff.mp
  refine HomeoGroups.finite_inseparable_points.subset fun x _ ↦ ?_
  exact ⟨e x, fun he ↦ hn ⟨x, he⟩, (inseparable_image e x).symm⟩

variable [CompletelyNormalSpace X]

/-- On a completely normal Artinian space only finitely many different actions
on the classes of indistinguishable points arise from homeomorphisms. -/
theorem finite_nhds_actions :
    (range (fun e : X ≃ₜ X ↦ fun x : X ↦ 𝓝 (e x))).Finite := by
  obtain ⟨F, hf, -, hc⟩ := finite_cofinal (univ : Set X)
  have := hf.to_subtype
  let I (x : F) := 𝓝 '' range (fun e : X ≃ₜ X ↦ e x.val)
  have (x : F) : Finite (I x) := (finite_orbit_nhds x.val).to_subtype
  apply Set.Finite.of_finite_image (f := fun f : X → Filter X ↦ fun x : F ↦ f x.val)
  · refine (finite_range (fun b : ∀ x : F, I x ↦ fun x : F ↦ (b x).val)).subset ?_
    rintro _ ⟨_, ⟨e, rfl⟩, rfl⟩
    exact mem_range_self
      (fun x : F ↦ (⟨𝓝 (e x.val), e x.val, mem_range_self e, rfl⟩ : I x))
  rintro _ ⟨e, rfl⟩ _ ⟨d, rfl⟩ he
  funext x
  obtain ⟨y, hy⟩ := hc x (mem_univ x)
  have hy' : Inseparable (e y.val) (d y.val) := congrFun he y
  exact inseparable_of_comparable e d x
    (SatQ.specializes_total (hy.map e.continuous) (hy'.specializes.trans (hy.map d.continuous)))

/-- On a completely normal Artinian T₀ space the homeomorphism group is finite. -/
theorem finite_group [T0Space X] : FiniteHomeomorphismGroup X := by
  refine ⟨(Set.finite_range_iff ?_).mp finite_nhds_actions⟩
  intro e d h
  exact Homeomorph.ext fun x ↦ Inseparable.eq (congrFun h x)

variable [UltraconnectedSpace X]

omit [ArtinianSpace X] [CompletelyNormalSpace X] in
private theorem common_specialization {F : Set X} (hf : F.Finite) (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ z ∈ F, z ⤳ y := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨x, specializes_rfl, fun _ h ↦ h.elim⟩
  | @insert z F _ _ ih =>
    obtain ⟨y, hy, ha⟩ := ih
    obtain ⟨w, hyw, hzw⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y z
    have hw := specializes_iff_mem_closure.mpr hyw
    refine ⟨w, hy.trans hw, ?_⟩
    rintro t (rfl | ht)
    · exact specializes_iff_mem_closure.mpr hzw
    exact (ha t ht).trans hw

/-- Every point has a specialization whose whole closure consists of points with
homeomorphism-invariant indistinguishability classes. -/
theorem invariant_closure (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ z : X, y ⤳ z → ∀ e : X ≃ₜ X, Inseparable (e z) z := by
  obtain ⟨F, hf, hs, hc⟩ := finite_cofinal (range (fun e : X ≃ₜ X ↦ e x))
  obtain ⟨y, hy, ha⟩ := common_specialization hf x
  refine ⟨y, hy, fun z hz e ↦ ?_⟩
  obtain ⟨t, ht⟩ := hc (e.symm x) (mem_range_self _)
  obtain ⟨d, hd⟩ := hs t.property
  change d x = t.val at hd
  have he : e.symm x ⤳ d x :=
    (inseparable_of_comparable e.symm d x (Or.inr (hd.symm ▸ ht))).specializes
  rw [hd] at he
  have hm := ((he.trans (ha _ t.property)).trans hz).map e.continuous
  rw [e.apply_symm_apply] at hm
  exact inseparable_of_comparable e (Homeomorph.refl X) z
    (SatQ.specializes_total hm (hy.trans hz))

/-- Every nonempty completely normal ultraconnected Artinian T₀ space has the
homeomorphism fixed-point property. -/
theorem fixed_of_t0 [T0Space X] (hne : ¬ IsEmpty X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, -, hy⟩ := invariant_closure x
  exact ⟨fun e ↦ ⟨y, (hy y specializes_rfl e).eq⟩⟩

/-- With no focal point, a countable homeomorphism group fixes a point on a nonempty
completely normal ultraconnected Artinian space. -/
theorem fixed_of_no_focal [CountableHomeomorphismGroup X] (hne : ¬ IsEmpty X)
    (hn : ¬ HasFocalPoint X) : HomeomorphismFixedPointProperty X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, -, hy⟩ := invariant_closure x
  obtain ⟨z, hz, ha⟩ := common_specialization HomeoGroups.finite_inseparable_points y
  obtain ⟨t, ht⟩ := not_forall.mp (show ¬ ∀ t : X, t ⤳ z from fun h ↦ hn ⟨z, h⟩)
  obtain ⟨w, hw, hw'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty z t
  have he := hy w (hz.trans (specializes_iff_mem_closure.mpr hw))
  refine ⟨fun e ↦ ⟨w, by_contra fun h ↦ ht ?_⟩⟩
  exact (specializes_iff_mem_closure.mpr hw').trans (ha w ⟨e w, h, (he e).symm⟩)

end ArtinianSpace

namespace HomeoGroups

/-- A member of an abelian homeomorphism group which acts within each class of
indistinguishable points is an involution. -/
theorem involutive_of_inseparable [AbelianHomeomorphismGroup X] (e : X ≃ₜ X)
    (h : ∀ x, Inseparable (e x) x) : Involutive e := by
  classical
  intro x
  have hc := AbelianHomeomorphismGroup.out e (RigidT0.swapHomeomorph (h x))
  have he := congrArg (fun f : X ≃ₜ X ↦ f x) hc
  simpa only [Homeomorph.trans_apply, RigidT0.swapHomeomorph, Homeomorph.homeomorph_mk_coe,
    Equiv.swap_apply_left, Equiv.swap_apply_right] using he.symm

/-- If an abelian homeomorphism group acts on the indistinguishability classes
through a finite group, it is torsion. -/
theorem torsion_of_finite_nhds_actions [AbelianHomeomorphismGroup X]
    (hf : (range (fun e : X ≃ₜ X ↦ fun x : X ↦ 𝓝 (e x))).Finite) :
    TorsionHomeomorphismGroup X := by
  constructor
  intro e
  let u (n : ℕ) (x : X) := 𝓝 ((e ^ n) x)
  have hn : ¬ Injective u := by
    intro hi
    exact (Set.infinite_range_of_injective hi)
      (hf.subset (range_subset_iff.mpr fun n ↦ mem_range_self (e ^ n)))
  have hrep : ∃ m n : ℕ, m < n ∧ u m = u n := by
    rw [Injective] at hn
    push Not at hn
    obtain ⟨m, n, he, hne⟩ := hn
    exact hne.lt_or_gt.elim (fun h ↦ ⟨m, n, h, he⟩) fun h ↦ ⟨n, m, h, he.symm⟩
  obtain ⟨m, n, hlt, he⟩ := hrep
  let k := n - m
  have hk : 0 < k := Nat.sub_pos_of_lt hlt
  have hin (y : X) : Inseparable ((e ^ k) y) y := by
    obtain ⟨x, rfl⟩ := (e ^ m).surjective y
    rw [← Homeomorph.mul_apply, ← pow_add, show k + m = n from Nat.sub_add_cancel hlt.le]
    exact (congrFun he x).symm
  have hp (a : ℕ) (x : X) : (e ^ a) x = (e : X → X)^[a] x := by
    induction a with
    | zero => rfl
    | succ a ih => rw [pow_succ', Homeomorph.mul_apply, ih, iterate_succ_apply']
  refine ⟨k + k, Nat.add_pos_left hk _, funext fun x ↦ ?_⟩
  rw [← hp, pow_add, Homeomorph.mul_apply]
  exact involutive_of_inseparable _ hin x

end HomeoGroups

/-- Commutativity forces torsion on a completely normal Artinian space. -/
theorem ArtinianSpace.torsion [ArtinianSpace X] [CompletelyNormalSpace X]
    [AbelianHomeomorphismGroup X] : TorsionHomeomorphismGroup X :=
  HomeoGroups.torsion_of_finite_nhds_actions finite_nhds_actions

end TopologyByExample
