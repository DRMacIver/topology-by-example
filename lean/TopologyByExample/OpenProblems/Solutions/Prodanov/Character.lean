/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Algebra.Group.Subgroup
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Algebra.Module.CharacterModule

/-!
# Separating a point near a compact subgroup

A continuous character on a compact abelian subgroup K separates a
given nonzero point from zero. On a subgroup lying sufficiently near
K, choosing a nearby point of K gives an approximate character.

To correct a circle-valued map f of defect at most ε ≤ 1/12, replace
f(x) by the half of f(2x) nearest f(x). This moves each value by at
most ε/2. The new defect has norm at most 5ε/2 by the triangle
inequality, and twice that defect is the old defect at doubled inputs.
Since doubling is exact on norms up to 1/4, the new error is at most
ε/2. Iteration and compactness give a homomorphism within ε of f.
Divisibility extends it to the whole group. Only the original
character on K needs to be continuous.

This proof was developed by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
local notation "T" => AddCircle (1 : ℝ)

private theorem lift_norm (x : T) : ∃ r : ℝ, (r : T) = x ∧ |r| = ‖x‖ := by
  obtain ⟨x⟩ := x
  refine ⟨x - round x, ?_, UnitAddCircle.norm_eq.symm⟩
  change ((x - ↑(round x) : ℝ) : T) = (x : T)
  simp

private theorem half (x : T) : ∃ y : T, y + y = x ∧ ‖y‖ = ‖x‖ / 2 := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  refine ⟨↑(r / 2), ?_, ?_⟩
  · rw [← AddCircle.coe_add, add_halves, hr]
  · rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr, abs_div, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    rw [abs_div, he]
    have h := AddCircle.norm_le_half_period 1 (x := x) one_ne_zero
    norm_num at h ⊢
    linarith

private theorem double (x : T) (hx : ‖x‖ ≤ 1 / 4) : ‖x + x‖ = ‖x‖ + ‖x‖ := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  conv_lhs => rw [← hr, ← AddCircle.coe_add]
  rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr]
  · rw [← two_mul, abs_mul, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2), two_mul]
  · rw [← two_mul, abs_mul, he]
    norm_num
    linarith

variable {X : Type} [AddCommGroup X]

private def approx (f : X → T) (ε : ℝ) : Prop :=
  ∀ x y, ‖f (x + y) - f x - f y‖ ≤ ε

private theorem improve (f : X → T) {ε : ℝ} (he : ε ≤ 1 / 12) (hf : approx f ε) :
    ∃ g : X → T, approx g (ε / 2) ∧ ∀ x, ‖g x - f x‖ ≤ ε / 2 := by
  choose d hd hn using fun x ↦ half (f (x + x) - f x - f x)
  let g (x : X) := f x + d x
  have hl (x) : ‖d x‖ ≤ ε / 2 := by rw [hn]; exact div_le_div_of_nonneg_right (hf x x) (by norm_num)
  have hg (x) : g x + g x = f (x + x) := by
    unfold g
    rw [add_add_add_comm, hd]
    abel
  refine ⟨g, ?_, fun x ↦ by simpa only [g, add_sub_cancel_left] using hl x⟩
  intro x y
  let a := g (x + y) - g x - g y
  have ha : ‖a‖ ≤ 1 / 4 := by
    have h : a = f (x + y) - f x - f y + d (x + y) - d x - d y := by unfold a g; abel
    rw [h]
    apply (norm_sub_le _ _).trans
    have hm := norm_add_le (f (x + y) - f x - f y) (d (x + y))
    have hs := norm_sub_le (f (x + y) - f x - f y + d (x + y)) (d x)
    linarith [hf x y, hl (x + y), hl x, hl y]
  have hb : a + a = f (x + x + (y + y)) - f (x + x) - f (y + y) := by
    rw [← add_add_add_comm x y x y, ← hg, ← hg, ← hg]
    unfold a
    abel
  have hi := hf (x + x) (y + y)
  rw [← hb, double _ ha] at hi
  change ‖a‖ ≤ ε / 2
  linarith

private theorem correct (f : X → T) {ε : ℝ} (hε : 0 < ε) (he : ε ≤ 1 / 12)
    (hf : approx f ε) : ∃ g : X →+ T, ∀ x, ‖g x - f x‖ ≤ ε := by
  let a (n : ℕ) := ε * (1 / 2 : ℝ) ^ n
  have ha (n) : a n ≤ ε := mul_le_of_le_one_right hε.le (pow_le_one₀ (by norm_num) (by norm_num))
  have hp (n) : 0 < a n := by unfold a; positivity
  have hnext (n) : a (n + 1) = a n / 2 := by unfold a; rw [pow_succ]; ring
  have good (n) : ∃ g : X → T, approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε - a n := by
    induction n with
    | zero => exact ⟨f, by simpa [a] using hf, fun x ↦ by simp [a]⟩
    | succ n ih =>
      obtain ⟨g, hg, h⟩ := ih
      obtain ⟨u, hu, hd⟩ := improve g ((ha n).trans he) hg
      rw [hnext]
      refine ⟨u, hu, fun x ↦ ?_⟩
      exact (norm_sub_le_norm_sub_add_norm_sub (u x) (g x) (f x)).trans
        (by linarith [hd x, h x])
  let S (n : ℕ) := {g : X → T | approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε}
  have hc (n) : IsClosed (S n) := by
    simp only [S, approx, ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_le
      (((continuous_apply (A := fun _ : X ↦ T) (x + y)).sub (continuous_apply x)).sub
        (continuous_apply y)).norm
      continuous_const).inter (isClosed_iInter fun x ↦ isClosed_le
        ((continuous_apply x).sub continuous_const).norm continuous_const)
  have hs (n) : S (n + 1) ⊆ S n := fun g h ↦
    ⟨fun x y ↦ (h.1 x y).trans (by rw [hnext]; linarith [hp n]), h.2⟩
  have hn (n) : (S n).Nonempty := by
    obtain ⟨g, hg, h⟩ := good n
    exact ⟨g, hg, fun x ↦ (h x).trans (by linarith [hp n])⟩
  obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    hs hn (hc 0).isCompact hc
  rw [mem_iInter] at hg
  have ht : Tendsto a atTop (𝓝 0) := by
    simpa [a] using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)).const_mul ε
  refine ⟨AddMonoidHom.mk' g ?_, (hg 0).2⟩
  intro x y
  have h := ge_of_tendsto' ht (fun n ↦ (hg n).1 x y)
  exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp (norm_le_zero_iff.mp h))

private theorem separates [TopologicalSpace X] [IsTopologicalAddGroup X] [CompactSpace X]
    [T2Space X] (x : X) (hx : x ≠ 0) :
    ∃ f : X →+ T, Continuous f ∧ f x ≠ 0 := by
  have : T2Space (Multiplicative X) := (inferInstance : T2Space X)
  obtain ⟨g, hg⟩ := CompactAbelian.compactAbelianCharsSeparate (Multiplicative X)
    inferInstance inferInstance inferInstance (Multiplicative.ofAdd x) (fun h ↦ hx h)
  let e := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 from one_ne_zero)
  let f (y : X) := e.symm (g (Multiplicative.ofAdd y))
  have hf (y) : (f y).toCircle = g (Multiplicative.ofAdd y) := by
    rw [← AddCircle.homeomorphCircle_apply one_ne_zero]
    exact e.apply_symm_apply _
  have add (y z) : f (y + z) = f y + f z := by
    apply AddCircle.injective_toCircle one_ne_zero
    rw [AddCircle.toCircle_add, hf, hf, hf]
    exact map_mul g (Multiplicative.ofAdd y) (Multiplicative.ofAdd z)
  refine ⟨AddMonoidHom.mk' f add, e.symm.continuous.comp g.continuous, ?_⟩
  intro h
  change f x = 0 at h
  apply hg
  rw [← hf, h, AddCircle.toCircle_zero]

/-- Separate a relative neighbourhood of the chosen point from zero by a homomorphism. -/
public theorem character (X : Type) [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
    [T2Space X] (K : AddSubgroup X) (hK : IsCompact (K : Set X))
    (H : ℕ → AddSubgroup X) (_hH : Antitone H) (_hin : ∀ n, K ≤ H n)
    (hclose : ∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X))
    (x : X) (hx : x ∈ K) (hx0 : x ≠ 0) :
    ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
      U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let z : K := ⟨x, hx⟩
  obtain ⟨φ, hφ, hz⟩ := separates z (fun h ↦ hx0 (congrArg Subtype.val h))
  let ε := ‖φ z‖ / 10
  have he : 0 < ε := div_pos (norm_pos_iff.mpr hz) (by norm_num)
  have hε : ε ≤ 1 / 12 := by
    have hu := AddCircle.norm_le_half_period 1 (x := φ z) one_ne_zero
    norm_num at hu
    unfold ε
    linarith
  have hnear : {y : K | ‖φ y‖ < ε} ∈ 𝓝 (0 : K) := by
    have ht : ‖φ 0‖ < ε := by rw [map_zero, norm_zero]; exact he
    exact hφ.norm.continuousAt.preimage_mem_nhds (Iio_mem_nhds ht)
  obtain ⟨U, hU, hu⟩ := (mem_nhds_subtype (K : Set X) 0 _).mp hnear
  change U ∈ 𝓝 (0 : X) at hU
  obtain ⟨V, hV, hv⟩ := exists_nhds_zero_quarter hU
  let W := V ∩ (-V)
  have hw : W ∈ 𝓝 (0 : X) := by
    refine inter_mem hV ?_
    exact (continuous_neg.continuousAt (x := (0 : X))).preimage_mem_nhds
      (show V ∈ 𝓝 (-(0 : X)) by simpa using hV)
  obtain ⟨j, hj⟩ := hclose W hw
  have hsel (y : H j) : ∃ k : K, y.val - k.val ∈ W := by
    obtain ⟨a, ha, b, hb, h⟩ := hj y.property
    refine ⟨⟨b,hb⟩, ?_⟩
    change y.val - b ∈ W
    rwa [← h, add_sub_cancel_right]
  choose p hp using hsel
  let f (y : H j) := φ (p y)
  have hf : approx f ε := by
    intro a b
    have m : (p (a + b) - p a - p b : K).val ∈ U := by
      have h := hv (hp a).1 (hp b).1 (show -((a + b).val - (p (a + b)).val) ∈ V from
        (hp (a + b)).2) (mem_of_mem_nhds hV)
      convert h using 1
      simp only [AddSubgroup.coe_sub, AddSubgroup.coe_add]
      abel
    have h : ‖φ (p (a + b) - p a - p b)‖ < ε := hu m
    simpa only [map_sub, f] using h.le
  obtain ⟨g, hg⟩ := correct f he hε hf
  obtain ⟨χ, hχ⟩ := (Module.Baer.of_divisible T).extension_property_addMonoidHom
    (H j).subtype Subtype.val_injective g
  refine ⟨j, {y | y - x ∈ W}, χ, Metric.ball 0 ε, ?_, Metric.ball_mem_nhds _ he, ?_⟩
  · exact (continuous_id.sub continuous_const).continuousAt.preimage_mem_nhds
      (show W ∈ 𝓝 (id x - x) by simpa)
  intro y hy hyw h
  let v : H j := ⟨y, hy⟩
  have hm : (p v - z : K).val ∈ U := by
    have hh := hv (show -(v.val - (p v).val) ∈ V from (hp v).2)
      (show v.val - z.val ∈ V from (show y - x ∈ W from hyw).1)
      (mem_of_mem_nhds hV) (mem_of_mem_nhds hV)
    convert hh using 1
    rw [AddSubgroup.coe_sub]
    abel
  have hd : ‖φ (p v - z)‖ < ε := hu hm
  rw [map_sub] at hd
  have h1 : ‖g v‖ < ε := by
    rw [← hχ]
    change ‖χ y‖ < ε
    simpa using (Metric.mem_ball.mp h)
  have h2 : ‖g v - φ (p v)‖ ≤ ε := hg v
  rw [norm_sub_rev] at h2 hd
  have h5 := norm_sub_norm_le (φ (p v)) (g v)
  have h6 := norm_sub_norm_le (φ z) (φ (p v))
  unfold ε at *
  linarith

end TopologyByExample.OpenProblems.Solutions.Prodanov
