/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Subpath
import Mathlib.Tactic.Linarith

/-!
# Splitting a circle point into arbitrarily many tips

Keep the open interval and attach all possible pairs of tips at its ends. Each
pair of points lies on an injective path, yet no upper cardinal bound survives
even with a countable dispersion set and closed singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample.ArcSize

namespace Tips

variable {A : Type}

private inductive Point (A : Type)
  | tip : A → Point A
  | inner : Ioo (0 : ℝ) 1 → Point A

private noncomputable def chart (x y : A) (t : I) : Point A :=
  if h : t = 0 then .tip x
  else if k : t = 1 then .tip y
  else .inner ⟨t, lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr h).symm,
    lt_of_le_of_ne t.property.2 (unitInterval.coe_ne_one.mpr k)⟩

private instance : TopologicalSpace (Point A) where
  IsOpen U := ∀ x y, IsOpen (chart x y ⁻¹' U)
  isOpen_univ := fun _ _ ↦ isOpen_univ
  isOpen_inter _ _ h g := fun x y ↦ (h x y).inter (g x y)
  isOpen_sUnion S h := by
    rw [sUnion_eq_iUnion]
    intro x y
    rw [preimage_iUnion]
    exact isOpen_iUnion fun s ↦ (h _ s.property) x y

private theorem chart_inj {x y : A} (h : x ≠ y) : Function.Injective (chart x y) := by
  intro s t e
  unfold chart at e
  split_ifs at e <;> simp_all only [Point.tip.injEq, Point.inner.injEq, Subtype.mk.injEq,
    h.symm]
  exact Subtype.ext e

private theorem inner_mem (x y : A) (t : Ioo (0 : ℝ) 1) :
    Point.inner t ∈ range (chart x y) := by
  let s : I := ⟨t, t.property.1.le, t.property.2.le⟩
  have h₀ : s ≠ 0 := ne_of_gt (show 0 < s from t.property.1)
  have h₁ : s ≠ 1 := ne_of_lt (show s < 1 from t.property.2)
  exact ⟨s, by rw [chart, dite_eq_right h₀, dite_eq_right h₁]⟩

private theorem pair [Nontrivial A] {z w : Point A} (hne : z ≠ w) :
    ∃ x y : A, x ≠ y ∧ z ∈ range (chart x y) ∧ w ∈ range (chart x y) := by
  match z, w with
  | .tip x, .tip y =>
    exact ⟨x, y, fun h ↦ hne (congrArg Point.tip h), ⟨0, by simp [chart]⟩,
      ⟨1, by simp [chart]⟩⟩
  | .tip x, .inner t =>
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨x, y, hy.symm, ⟨0, by simp [chart]⟩, inner_mem x y t⟩
  | .inner t, .tip y =>
    obtain ⟨x, hx⟩ := exists_ne y
    exact ⟨x, y, hx, inner_mem x y t, ⟨1, by simp [chart]⟩⟩
  | .inner t, .inner s =>
    obtain ⟨x, y, h⟩ := exists_pair_ne A
    exact ⟨x, y, h, inner_mem x y t, inner_mem x y s⟩

private theorem paths [Nontrivial A] : InjectivelyPathConnectedSpace (Point A) := by
  refine ⟨fun z w hne ↦ ?_⟩
  obtain ⟨x, y, hxy, ⟨s, rfl⟩, ⟨t, rfl⟩⟩ := pair hne
  have hst : (s : ℝ) ≠ t := fun h ↦ hne (congrArg _ (Subtype.ext h))
  let p : Path (Point.tip x) (Point.tip y) :=
    ⟨⟨chart x y, continuous_def.mpr fun _ h ↦ h x y⟩, by simp [chart], by simp [chart]⟩
  refine ⟨p.subpath s t, ?_⟩
  have hi : Function.Injective (Icc.convexComb s t) := by
    intro a b h
    have he := congrArg Subtype.val h
    simp only [Icc.coe_convexComb] at he
    exact Subtype.ext (mul_left_cancel₀ (sub_ne_zero.mpr hst)
      (show ((s : ℝ) - t) * a.val = ((s : ℝ) - t) * b.val by linarith))
  exact (chart_inj hxy).comp hi

private def height : Point A → ℝ
  | .tip _ => 0
  | .inner t => min t.val (1 - t.val)

private theorem height_chart (x y : A) (s : I) :
    height (chart x y s) = min s.val (1 - s.val) := by
  by_cases h : s = 0
  · simp [h, chart, height]
  by_cases k : s = 1
  · simp [k, chart, height]
  simp [h, k, chart, height]

private theorem continuous_height : Continuous (height : Point A → ℝ) := by
  refine continuous_def.mpr fun U hu x y ↦ ?_
  rw [← preimage_comp]
  have he : height ∘ chart x y = fun t : I ↦ min t.val (1 - t.val) :=
    funext (height_chart x y)
  rw [he]
  exact hu.preimage (continuous_subtypeVal.min (continuous_const.sub continuous_subtypeVal))

private theorem closed_in_level {r : ℝ} {S : Set (Point A)} (h : ∀ z ∈ S, height z = r) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  intro x y
  rw [preimage_compl]
  apply isOpen_compl_iff.mpr
  apply Set.Finite.isClosed
  have hfin : ({r, 1 - r} : Set ℝ).Finite := (finite_singleton _).insert _
  refine (hfin.preimage (Subtype.val_injective (p := (· ∈ I))).injOn).subset ?_
  intro t ht
  have he := h (chart x y t) ht
  rw [height_chart] at he
  rcases min_choice t.val (1 - t.val) with h | h
  · exact Or.inl (h.symm.trans he)
  · exact Or.inr (show t.val = 1 - r by linarith)

private theorem t1 : T1Space (Point A) := by
  refine ⟨fun z ↦ closed_in_level (r := height z) ?_⟩
  rintro w (rfl : w = z)
  rfl

private theorem dispersion : HasCountableDispersionSet (Point A) := by
  let D := {z : Point A | ∃ t : Ioo (0 : ℝ) 1, z = Point.inner t ∧
    t.val ∈ range ((↑) : ℚ → ℝ)}
  have hc : D.Countable := by
    have hq := (countable_range ((↑) : ℚ → ℝ)).preimage
      (Subtype.val_injective (p := (· ∈ Ioo (0 : ℝ) 1)))
    apply (hq.image (Point.inner (A := A))).mono
    rintro _ ⟨t, rfl, ht⟩
    exact ⟨t, ht, rfl⟩
  refine ⟨D, hc, ?_⟩
  intro S hs hS
  have le {z w : Point A} (hz : z ∈ S) (hw : w ∈ S) : height z ≤ height w := by
    by_contra! h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    obtain ⟨a, ha, e⟩ := hS.intermediate_value hw hz continuous_height.continuousOn
      (show (q : ℝ) ∈ _ from ⟨hq.le, hq'.le⟩)
    have h₀ : 0 ≤ height w := by
      cases w with
      | tip _ => exact le_rfl
      | inner t => exact le_min t.property.1.le (sub_nonneg.mpr t.property.2.le)
    cases a with
    | tip _ => exact ((h₀.trans_lt hq).ne e).elim
    | inner t =>
      apply hs ha
      refine ⟨t, rfl, ?_⟩
      change min t.val (1 - t.val) = (q : ℝ) at e
      rcases min_choice t.val (1 - t.val) with h | h
      · exact ⟨q, e.symm.trans h⟩
      · exact ⟨1 - q, by push_cast; linarith⟩
  intro z hz w hw
  have hi : IsDiscrete S := by
    apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
    intro T hT
    exact ⟨T, closed_in_level (r := height z)
      (fun a ha ↦ le_antisymm (le (hT ha) hz) (le hz (hT ha))), inter_eq_left.mpr hT⟩
  have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hi
  exact (totallyDisconnectedSpace_subtype_iff.mp (inferInstance : TotallyDisconnectedSpace S))
    S Subset.rfl hS hz hw

/-- Every cardinal at least the continuum is attained by an injectively
path-connected T₁ space with a countable dispersion set. -/
theorem exists_large {κ : Cardinal.{0}} (hk : 𝔠 ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ InjectivelyPathConnectedSpace X ∧
      HasCountableDispersionSet X ∧ #X = κ ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = κ ∧
        ∃ g : Y → X, IsClosedEmbedding g := by
  let A := κ.out
  have ha : #A = κ := mk_out _
  have hi := aleph0_le_continuum.trans hk
  have : Infinite A := aleph0_le_mk_iff.mp (hi.trans_eq ha.symm)
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  have he : IsClosedEmbedding (Point.tip : A → Point A) := by
    refine IsClosedEmbedding.of_continuous_injective_isClosedMap
      continuous_of_discreteTopology (fun _ _ ↦ Point.tip.inj) ?_
    intro S _
    apply closed_in_level (r := 0)
    rintro _ ⟨a, _, rfl⟩
    rfl
  refine ⟨Point A, inferInstance, t1, paths, dispersion, ?_,
    A, inferInstance, inferInstance, ha, _, he⟩
  let e : Point A ≃ A ⊕ Ioo (0 : ℝ) 1 :=
    ⟨fun z ↦ match z with
     | .tip a => .inl a
     | .inner t => .inr t,
     Sum.elim Point.tip Point.inner, by rintro (a | t) <;> rfl, by rintro (a | t) <;> rfl⟩
  rw [mk_congr e, mk_sum, ha, mk_Ioo_real zero_lt_one]
  simpa only [lift_id] using Cardinal.add_eq_left hi hk

/-- With injective paths in place of arcs, even requiring closed singletons
gives precisely the spectrum of all cardinals at least the continuum. -/
theorem spectrum (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ T1Space X ∧
      InjectivelyPathConnectedSpace X ∧ HasCountableDispersionSet X ∧ #X = κ) ↔ 𝔠 ≤ κ := by
  constructor
  · rintro ⟨X, _, hn, ht, hi, hd, rfl⟩
    obtain ⟨x, y, h⟩ := exists_pair_ne X
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y h
    exact mk_unitInterval.ge.trans (mk_le_of_injective hp)
  · intro h
    obtain ⟨X, t, ht, hi, hd, hX, -⟩ := exists_large h
    have : Infinite X := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans (h.trans_eq hX.symm))
    exact ⟨X, t, inferInstance, ht, hi, hd, hX⟩

end Tips

end TopologyByExample.ArcSize
