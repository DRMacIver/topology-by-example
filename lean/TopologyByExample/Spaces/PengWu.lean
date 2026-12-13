/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Analysis.Real.Cardinality

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
public import Mathlib.LinearAlgebra.Countable
public import TopologyByExample.Spaces.MooreLSpace.Walks
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The Peng–Wu group

We carry out the choice of parameters preceding Definition 11 in Peng and Wu,
*A Lindelöf group with non-Lindelöf square*. At each step we avoid the inverse
images of a countable rational span under countably many affine changes of the
oscillating function. This gives independence even with integer shifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Topology Set Filter
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The oscillating function used in the coordinates. -/
def wave (x : ℝ) : ℝ := x⁻¹ * Real.sin x⁻¹

private theorem countable_level (y : ℝ) : {x : ℝ | x * Real.sin x = y}.Countable := by
  have ha : AnalyticOnNhd ℝ (fun x : ℝ ↦ x * Real.sin x) univ :=
    fun _ _ ↦ analyticAt_id.mul Real.analyticAt_sin
  have hb : AnalyticOnNhd ℝ (fun _ : ℝ ↦ y) univ := fun _ _ ↦ analyticAt_const
  rcases ha.eqOn_or_eventually_ne_of_preconnected hb isPreconnected_univ with h | h
  · have hz := h (mem_univ 0)
    have hp := h (mem_univ (Real.pi / 2))
    simp only [zero_mul, Real.sin_pi_div_two, mul_one] at hz hp
    linarith [Real.pi_pos]
  · have hd : IsDiscrete {x : ℝ | x * Real.sin x = y} := by
      simpa only [inter_univ] using isDiscrete_of_codiscreteWithin
        (s := {x : ℝ | x * Real.sin x = y}) (U := univ) h
    exact (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd

private theorem countable_wave (y : ℝ) : {x : ℝ | wave x = y}.Countable :=
  (countable_level y).preimage inv_injective

private theorem countable_span {s : Set ℝ} (h : s.Countable) :
    (↑(Submodule.span ℚ s) : Set ℝ).Countable := by
  let := h.to_subtype
  have hs : Countable (Submodule.span ℚ (range (Subtype.val : s → ℝ))) := inferInstance
  rw [Subtype.range_coe] at hs
  exact countable_coe_iff.mp hs

/-- Allow rational combinations, including rational translations. -/
def hull (s : Set ℝ) : Submodule ℚ ℝ := Submodule.span ℚ (insert 1 s)

private theorem countable_hull {s : Set ℝ} (h : s.Countable) :
    (↑(hull s) : Set ℝ).Countable := countable_span (h.insert 1)

/-- A new parameter avoids old linear combinations before and after applying the wave. -/
def Fresh (s : Set ℝ) (t : ℝ) : Prop :=
  ∀ q : ℚ, q ≠ 0 → ∀ a ∈ hull s, wave (q • t + a) ∉ hull (wave '' hull s)

/-- Countably many parameters forbid only countably many choices. -/
theorem exists_fresh {s : Set ℝ} (h : s.Countable) : ∃ t, Fresh s t := by
  have hc := countable_hull h
  have hd := countable_hull (hc.image wave)
  let bad := ⋃ q : ℚ, ⋃ (_ : q ≠ 0), ⋃ a ∈ (↑(hull s) : Set ℝ),
    ⋃ b ∈ (↑(hull (wave '' hull s)) : Set ℝ), {t : ℝ | wave (q • t + a) = b}
  have hb : bad.Countable := by
    refine countable_iUnion fun q ↦ countable_iUnion fun hq ↦ hc.biUnion fun a _ ↦
      hd.biUnion fun b _ ↦ (countable_wave b).preimage ?_
    exact (show Function.Injective (fun t : ℝ ↦ q • t + a) from
      fun _ _ he ↦ smul_right_injective ℝ (show (q : ℝ) ≠ 0 by exact_mod_cast hq)
        (by simpa [Rat.smul_def] using add_right_cancel he))
  obtain ⟨t, ht⟩ : ∃ t, t ∉ bad := by
    by_contra! hall
    exact not_countable_univ (hb.mono (fun x _ ↦ hall x))
  exact ⟨t, fun q hq a ha he ↦ ht (mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨hq,
    mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨_, he, rfl⟩⟩⟩⟩)⟩

/-- A choice of parameters by transfinite recursion. -/
def theta : Ω → ℝ :=
  wellFounded_lt.fix fun β rec ↦
    have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
    (exists_fresh (countable_range (fun a : Iio β ↦ rec a a.property))).choose

/-- The choice at each ordinal avoids the prescribed countable set. -/
theorem theta_fresh (β : Ω) : Fresh (theta '' Iio β) (theta β) := by
  conv_rhs => rw [theta, WellFounded.fix_eq]
  rw [image_eq_range]
  let : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
  exact (exists_fresh (countable_range (fun a : Iio β ↦ theta a))).choose_spec

open Order in
/-- Use the predecessor at a successor and an increasing cofinal sequence at a limit. -/
def ladder (β : Ω) : Set Ω := by
  classical
  exact if h : ∃ γ, β = succ γ then {h.choose} else cSeq β

open Order in
/-- The next ordinal is strictly smaller. -/
theorem ladder_step {α β : Ω} (h : α < β) :
    sInf {c ∈ ladder β | α ≤ c} < β := by
  classical
  unfold ladder
  split
  · rename_i he
    have hs := he.choose_spec
    have ha : α ≤ he.choose := lt_succ_iff.mp (hs ▸ h)
    exact (csInf_le (OrderBot.bddBelow _) (show he.choose ∈
      {c ∈ ({he.choose} : Set Ω) | α ≤ c} from ⟨rfl, ha⟩)).trans_lt
        ((lt_succ he.choose).trans_eq hs.symm)
  · exact step_lt h

/-- Maximum size of an initial segment encountered during the walk. -/
def weight (α : Ω) : Ω → ℕ :=
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then max (ladder β ∩ Iio α).ncard (rec _ (ladder_step h)) else 0

/-- Record running maxima below the target, using zero when the segment is empty. -/
def traceBelow (α : Ω) : Ω → Finset Ω :=
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      let m := sSup (ladder β ∩ Iio α)
      insert m ((rec _ (ladder_step h)).filter (m ≤ ·))
    else ∅

/-- The generator with index β vanishes from β onwards. -/
def generator (β : Ω) : Ω → ℝ := fun α ↦
  if α < β then
    wave (Int.fract (theta α * osc (fun b a ↦ weight a b) traceBelow α β + theta β))
  else 0

/-- Earlier coordinates of a generator do not vanish. -/
theorem generator_ne {α β : Ω} (h : α < β) : generator β α ≠ 0 := by
  let n := osc (fun b a ↦ weight a b) traceBelow α β
  let k := ⌊theta α * n + theta β⌋
  let M := hull (theta '' Iio β)
  have ha : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, h, rfl⟩)
  have hone : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have hm : theta α * n - k ∈ M := by
    have hmul := M.smul_mem (n : ℚ) ha
    have hk := M.smul_mem (k : ℚ) hone
    simpa [Rat.smul_def, mul_comm] using M.sub_mem hmul hk
  have hn := theta_fresh β 1 one_ne_zero _ hm
  rw [one_smul, ← add_sub_assoc, add_comm (theta β)] at hn
  rw [generator, ite_eq_left h]
  exact fun he ↦ hn (he.symm ▸ Submodule.zero_mem _)

/-- The group generated under pointwise addition. -/
def subgroup : AddSubgroup (Ω → ℝ) := AddSubgroup.closure (range generator)

/-- The Peng–Wu group, with the subspace topology of the product. -/
abbrev Space := ↥subgroup

/-- The indexed generating family as group elements. -/
def point (β : Ω) : Space := ⟨generator β, AddSubgroup.subset_closure (mem_range_self _)⟩

/-- All elements vanish on a final segment. -/
theorem bounded_support (x : Space) : ∃ β : Ω, ∀ α ≥ β, x.val α = 0 := by
  obtain ⟨x, hx⟩ := x
  change ∃ β : Ω, ∀ α ≥ β, x α = 0
  induction hx using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨β, rfl⟩ := ha
    exact ⟨β, fun α h ↦ ite_eq_right (not_lt.mpr h)⟩
  | zero => exact ⟨⊥, fun _ _ ↦ rfl⟩
  | add a b _ _ ha hb =>
    obtain ⟨β, hβ⟩ := ha
    obtain ⟨γ, hγ⟩ := hb
    exact ⟨max β γ, fun α h ↦ by
      rw [Pi.add_apply, hβ α (le_max_left _ _ |>.trans h), zero_add,
        hγ α (le_max_right _ _ |>.trans h)]⟩
  | neg a _ ha =>
    obtain ⟨β, hβ⟩ := ha
    exact ⟨β, fun α h ↦ by rw [Pi.neg_apply, hβ α h, neg_zero]⟩

/-- The usual group operations restrict to this subspace. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- The product is Hausdorff and regular. -/
theorem regular : RegularSpace Space ∧ T2Space Space := ⟨inferInstance, inferInstance⟩

/-- A countable family has a common tail of zeros. -/
theorem not_separable : ¬TopologicalSpace.SeparableSpace Space := by
  intro h
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  choose b hb using bounded_support
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hd.image b)
  have ho : IsOpen {x : Space | x.val δ ≠ 0} :=
    isOpen_ne_fun ((continuous_apply δ).comp continuous_subtypeVal) continuous_const
  obtain ⟨x, hx, hxd⟩ := hdense.inter_open_nonempty _ ho
    ⟨point (Order.succ δ), generator_ne (Order.lt_succ δ)⟩
  exact hx (hb x δ (hδ (mem_image_of_mem b hxd)))

private def word (l : List (Ω × ℤ)) : Space :=
  (l.map fun p ↦ p.2 • point p.1).sum

private theorem word_neg (l : List (Ω × ℤ)) :
    word (l.map fun p ↦ (p.1, -p.2)) = -word l := by
  induction l with
  | nil => simp [word]
  | cons a l ih =>
    simp only [List.map_cons, word, List.sum_cons, neg_smul] at ih ⊢
    rw [ih, neg_add]

private theorem word_surjective : Function.Surjective word := by
  rintro ⟨x, hx⟩
  induction hx using AddSubgroup.closure_induction with
  | mem a ha =>
    obtain ⟨β, rfl⟩ := ha
    exact ⟨[(β, 1)], by simp [word, point]⟩
  | zero => exact ⟨[], rfl⟩
  | add a b _ _ ha hb =>
    obtain ⟨l, hl⟩ := ha
    obtain ⟨k, hk⟩ := hb
    refine ⟨l ++ k, ?_⟩
    rw [word, List.map_append, List.sum_append]
    exact congrArg₂ (· + ·) hl hk
  | neg a _ ha =>
    obtain ⟨l, hl⟩ := ha
    exact ⟨_, (word_neg l).trans (congrArg Neg.neg hl)⟩

open Cardinal in
/-- Finite integer combinations of the generators give the upper bound.
Nonseparability rules out a countable group. -/
theorem cardinality : #Space = aleph 1 := by
  have ho : #Ω = aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  apply le_antisymm
  · refine (mk_le_of_surjective word_surjective).trans_eq ?_
    rw [mk_list_eq_mk, mk_prod, mk_int, ho]
    simp only [lift_id]
    exact mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero
  · by_contra! h
    have : Countable Space := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    exact not_separable inferInstance

end TopologyByExample.PengWu
