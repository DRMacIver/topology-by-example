/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Topology.Algebra.Indicator
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# The Baire sets of a binary cube

The finite cylinders generate the Baire sets. A cozero set is exhausted
by compact sets, each covered by a finite union of cylinders inside the
cozero set. Every Baire set consequently uses countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory MeasurableSpace
open Cardinal hiding univ

variable {I : Type}

/-- A basic cylinder. -/
def cyl (s : Finset I) (x : I → Bool) : Set (I → Bool) := {y | ∀ i ∈ s, y i = x i}

/-- The generating family. -/
def cylinders (I : Type) : Set (Set (I → Bool)) := {U | ∃ s x, U = cyl s x}

/-- Use the cylinder σ-algebra on the cube. -/
@[instance_reducible] def cubeMeas (I : Type) : MeasurableSpace (I → Bool) :=
  generateFrom (cylinders I)

attribute [local instance high] cubeMeas

/-- The definition of a Baire set used in the question. -/
def Baire (A : Set (I → Bool)) : Prop :=
  ∀ 𝒮 : Set (Set (I → Bool)), (∀ U, IsCozeroSet U → U ∈ 𝒮) →
    (∀ S ∈ 𝒮, Sᶜ ∈ 𝒮) → (∀ f : ℕ → Set (I → Bool), (∀ n, f n ∈ 𝒮) →
      (⋃ n, f n) ∈ 𝒮) → A ∈ 𝒮

theorem meas_cyl (s : Finset I) (x : I → Bool) : MeasurableSet (cyl s x) :=
  measurableSet_generateFrom (s := cylinders I) ⟨s,x,rfl⟩

theorem clopen_cyl (s : Finset I) (x : I → Bool) : IsClopen (cyl s x) := by
  rw [show cyl s x = ⋂ i ∈ s, {y | y i = x i} from by ext; simp [cyl]]
  constructor
  · exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  · refine isOpen_biInter_finset fun i _ ↦ ?_
    have hc : Continuous (fun y : I → Bool ↦ y i) := continuous_apply i
    exact (isOpen_discrete ({x i} : Set Bool)).preimage hc

theorem cozero_of_clopen {U : Set (I → Bool)} (h : IsClopen U) : IsCozeroSet U := by
  classical
  let f : C(I → Bool, ℝ) := ⟨U.indicator (fun _ ↦ 1), h.continuous_indicator continuous_const⟩
  refine ⟨f, ?_⟩
  ext x
  change x ∈ U ↔ U.indicator (fun _ ↦ (1 : ℝ)) x ≠ 0
  by_cases hx : x ∈ U <;> simp [hx]

theorem inside {U : Set (I → Bool)} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ s : Finset I, cyl s x ⊆ U := by
  obtain ⟨s,V,hv,hs⟩ := isOpen_pi_iff.mp ho _ hx
  exact ⟨s, fun _ hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ (hv i hi).2⟩

private theorem between {K U : Set (I → Bool)} (hk : IsCompact K) (ho : IsOpen U)
    (hs : K ⊆ U) : ∃ V, MeasurableSet V ∧ K ⊆ V ∧ V ⊆ U := by
  choose s h using fun x : K ↦ inside ho (hs x.property)
  let C (x : K) := cyl (s x) x.val
  obtain ⟨t,ht⟩ := hk.elim_finite_subcover C (fun x ↦ (clopen_cyl ..).isOpen)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩, fun _ _ ↦ rfl⟩)
  exact ⟨_, t.measurableSet_biUnion (fun _ _ ↦ meas_cyl ..), ht,
    iUnion₂_subset fun x _ ↦ h x⟩

private theorem meas_cozero {U : Set (I → Bool)} (hu : IsCozeroSet U) :
    MeasurableSet U := by
  obtain ⟨f,rfl⟩ := hu
  let K (n : ℕ) := {x | (1 : ℝ) / (n+1) ≤ |f x|}
  have hk (n) : IsCompact (K n) := (isClosed_le continuous_const f.continuous.abs).isCompact
  have hs (n) : K n ⊆ {x | f x ≠ 0} :=
    fun _ hx ↦ abs_pos.mp (lt_of_lt_of_le (by positivity : (0:ℝ) < 1 / (n+1)) hx)
  choose V hm hsub hsup using fun n ↦
    between (hk n) (isOpen_ne_fun f.continuous continuous_const) (hs n)
  have he : {x | f x ≠ 0} = ⋃ n, V n := by
    refine subset_antisymm (fun x hx ↦ ?_) (iUnion_subset hsup)
    obtain ⟨n,hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (show f x ≠ 0 from hx))
    exact mem_iUnion.mpr ⟨n,hsub n hn.le⟩
  rw [he]
  exact MeasurableSet.iUnion hm

theorem baire_iff {A : Set (I → Bool)} : Baire A ↔ MeasurableSet A := by
  constructor
  · exact fun h ↦ h {U | MeasurableSet U} (fun _ ↦ meas_cozero)
      (fun S h ↦ (show MeasurableSet S from h).compl) (fun f h ↦ MeasurableSet.iUnion (f := f) h)
  intro h S hc hn hu
  change GenerateMeasurable (cylinders I) A at h
  induction h with
  | basic U hU =>
    obtain ⟨s,x,rfl⟩ := hU
    exact hc _ (cozero_of_clopen (clopen_cyl s x))
  | empty => exact hc _ (cozero_of_clopen isClopen_empty)
  | compl U _ ih => exact hn U ih
  | iUnion f _ ih => exact hu f ih

theorem meas_clopen {U : Set (I → Bool)} (h : IsClopen U) : MeasurableSet U :=
  meas_cozero (cozero_of_clopen h)

theorem depends {A : Set (I → Bool)} (ha : MeasurableSet A) :
    ∃ S : Set I, S.Countable ∧ ∀ x y, EqOn x y S → (x ∈ A ↔ y ∈ A) := by
  change GenerateMeasurable (cylinders I) A at ha
  induction ha with
  | basic U hU =>
    obtain ⟨s,x,rfl⟩ := hU
    exact ⟨s,s.finite_toSet.countable,fun _ _ he ↦ forall₂_congr fun i hi ↦ by rw [he hi]⟩
  | empty => exact ⟨∅,countable_empty,fun _ _ _ ↦ Iff.rfl⟩
  | compl U _ ih =>
    obtain ⟨s,hs,h⟩ := ih
    exact ⟨s,hs,fun x y he ↦ not_congr (h x y he)⟩
  | iUnion f _ ih =>
    choose s hs h using ih
    refine ⟨_,countable_iUnion hs,fun x y he ↦ ?_⟩
    rw [mem_iUnion, mem_iUnion]
    exact exists_congr fun n ↦ h n x y (he.mono (subset_iUnion s n))

theorem cube_card (hi : #I = ℵ₁) :
    #{A : Set (I → Bool) | MeasurableSet A} ≤ 𝔠 := by
  have : Infinite I := aleph0_le_mk_iff.mp (hi ▸ aleph0_le_aleph 1)
  let f (t : Finset (I × Bool)) := {x : I → Bool | ∀ p ∈ t, x p.1 = p.2}
  have hs : cylinders I ⊆ range f := by
    classical
    rintro _ ⟨s,x,rfl⟩
    exact ⟨s.image (fun i ↦ (i,x i)), by ext; simp only [f,cyl,mem_ofPred,Finset.forall_mem_image]⟩
  apply cardinal_measurableSet_le_continuum (s := cylinders I)
  refine (mk_le_mk_of_subset hs).trans ((mk_range_le).trans ?_)
  rw [mk_finset_of_infinite, mk_prod, mk_bool, hi, lift_id, lift_id]
  have ht : (2 : Cardinal.{0}) ≤ ℵ₁ := by
    exact ofNat_le_aleph0.trans (aleph0_le_aleph 1)
  rw [mul_eq_left (aleph0_le_aleph 1) ht (by simp)]
  exact aleph_one_le_continuum

end TopologyByExample.OpenProblems.Resolved.CubeLift
