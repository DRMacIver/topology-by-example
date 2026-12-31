/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CirclePowerSubspaces
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic

/-!
# An independent set of circle tests

Delete one coordinate from a maximal independent family of circle
elements. On the remaining coordinates no injective sequence of integer
multiples can tend to zero simultaneously. The proof uses Baire on the
real line and the fact that the remaining coordinates together with the
deleted one generate a subgroup with torsion quotient.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


open Submodule

theorem bounded {u : UnitAddCircle} {b : ℕ → ℤ}
    (h : ∀ t : UnitAddCircle, ∃ m : ℤ, m ≠ 0 ∧ ∃ a : ℤ,
      Tendsto (fun n => b n • (m • t - a • u)) atTop (𝓝 0)) :
    ¬ Injective b := by
  obtain ⟨w, hw⟩ := exists_ne (0 : UnitAddCircle)
  obtain ⟨y, rfl⟩ := QuotientAddGroup.mk_surjective w
  have ht : {p : UnitAddCircle × UnitAddCircle | p.1 - p.2 ≠ (y : UnitAddCircle)}
      ∈ 𝓝 (0,0) := ((continuous_fst.sub continuous_snd).tendsto _)
        (isClosed_singleton.isOpen_compl.mem_nhds (by simpa using hw.symm))
  rw [nhds_prod_eq] at ht
  obtain ⟨A, hA, B, hB, hs⟩ := Filter.mem_prod_iff.mp ht
  obtain ⟨V, hv, hV, hv'⟩ := exists_mem_nhds_isClosed_subset (inter_mem hA hB)
  let f (p : {k : ℤ // k ≠ 0} × ℤ × ℕ) (n : ℕ) (x : ℝ) :=
    b n • (p.1.val • (x : UnitAddCircle) - p.2.1 • u)
  let D (p : {k : ℤ // k ≠ 0} × ℤ × ℕ) := ⋂ n ≥ p.2.2, f p n ⁻¹' V
  have hd (p) : IsClosed (D p) := isClosed_iInter fun n => isClosed_iInter fun _ =>
    hV.preimage (by unfold f; fun_prop)
  have hcov : (⋃ p, D p) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨m, hm, a, ha⟩ := h x
    obtain ⟨N, hN⟩ := eventually_atTop.mp (show ∀ᶠ n in atTop,
      b n • (m • (x : UnitAddCircle) - a • u) ∈ V from ha hv)
    exact mem_iUnion.mpr ⟨(⟨m, hm⟩, a, N), mem_iInter₂.mpr hN⟩
  obtain ⟨p, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hd hcov
  obtain ⟨ε, he, hε⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  intro hb
  have hinj : Injective (fun n => b n * p.1.val) :=
    fun _ _ e => hb (mul_right_cancel₀ p.1.property e)
  obtain ⟨l, hl⟩ := exists_nat_gt (|y| / ε)
  obtain ⟨n, hn, hlarge⟩ : ∃ n ≥ p.2.2, b n * p.1.val ∉ Icc (-(l:ℤ)) l := by
    have hh : ((fun n => b n * p.1.val) ⁻¹' Icc (-(l:ℤ)) l).Finite :=
      (finite_Icc _ _).preimage hinj.injOn
    exact (Ici_infinite p.2.2).exists_notMem_finite hh
  have ht' : (l : ℝ) < |((b n * p.1.val : ℤ) : ℝ)| := by
    have : (l : ℤ) < |b n * p.1.val| := not_le.mp (fun h => hlarge (abs_le.mp h))
    exact_mod_cast this
  let k := ((b n * p.1.val : ℤ) : ℝ)
  have hk : k ≠ 0 := abs_pos.mp (lt_of_le_of_lt (by positivity) ht')
  have hsmall : |y / k| < ε := by
    rw [abs_div, div_lt_iff₀ (abs_pos.mpr hk), mul_comm]
    exact (div_lt_iff₀ he).mp (hl.trans ht')
  have huv : x + y / k ∈ D p := hε (by
    simpa only [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left] using hsmall)
  have h₁ : f p n (x + y / k) ∈ V := mem_iInter₂.mp huv n hn
  have h₂ : f p n x ∈ V := mem_iInter₂.mp (interior_subset hx) n hn
  have h₃ : f p n (x + y / k) - f p n x ≠ (y : UnitAddCircle) :=
    hs (a := (f p n (x + y / k), f p n x)) ⟨(hv' h₁).1, (hv' h₂).2⟩
  apply h₃
  unfold f
  rw [← smul_sub, sub_sub_sub_cancel_right, ← smul_sub, AddCircle.coe_add, add_sub_cancel_left,
    ← mul_smul, ← AddCircle.coe_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ hk]

theorem test {S : Set UnitAddCircle} (h : ∀ t, ∃ m : ℤ, m ≠ 0 ∧ m • t ∈ span ℤ S)
    (u : UnitAddCircle) (b : ℕ → ℤ)
    (hb : ∀ z ∈ S, z ≠ u → Tendsto (fun n => b n • z) atTop (𝓝 0)) : ¬ Injective b := by
  apply bounded (u := u)
  intro t
  obtain ⟨m, hm, hx⟩ := h t
  refine ⟨m, hm, ?_⟩
  generalize m • t = x at hx ⊢
  induction hx using span_induction with
  | mem z hz =>
    by_cases he : z = u
    · exact ⟨1, by simp [he]⟩
    exact ⟨0, by simpa using hb z hz he⟩
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ ihx ihy =>
    obtain ⟨r, hr⟩ := ihx
    obtain ⟨s, hs⟩ := ihy
    refine ⟨r+s, ?_⟩
    rw [add_smul, add_sub_add_comm]
    simpa only [smul_add, add_zero] using hr.add hs
  | smul r x _ ih =>
    obtain ⟨s, hs⟩ := ih
    refine ⟨r*s, ?_⟩
    rw [mul_smul, ← smul_sub]
    simpa only [Function.comp_def, smul_comm r, smul_zero] using
      ((continuous_zsmul r).tendsto _).comp hs

/-- A first coordinate and independent auxiliary coordinates. -/
public structure Parameters where
  /-- The independent set of circle values. -/
  S : Set UnitAddCircle
  /-- The distinguished coordinate omitted from the vertical test family. -/
  u : S
  /-- A second coordinate for the horizontal dense cyclic subgroup. -/
  v : S
  ne : v ≠ u
  lin : LinearIndependent ℤ (Subtype.val : S → UnitAddCircle)
  tests : ∀ b : ℕ → ℤ, (∀ z : S, z ≠ u →
    Tendsto (fun n => b n • z.val) atTop (𝓝 0)) → ¬ Injective b

/-- Such parameters are obtained from a maximal independent set. -/
public theorem parameters : Nonempty Parameters := by
  obtain ⟨S, hlin, h⟩ := exists_maximal_linearIndepOn ℤ (id : UnitAddCircle → _)
  have ht (t : UnitAddCircle) : ∃ m : ℤ, m ≠ 0 ∧ m • t ∈ span ℤ S := by
    by_cases he : t ∈ S
    · exact ⟨1, one_ne_zero, by simpa using subset_span (R := ℤ) he⟩
    simpa using h t he
  have hn : S.Nonempty := by
    by_contra hn
    exact test ht 0 (fun n => n) (fun z hz => (hn ⟨z, hz⟩).elim) Nat.cast_injective
  obtain ⟨u, hu⟩ := hn
  obtain ⟨v, hv, hvu⟩ : ∃ v ∈ S, v ≠ u := by
    by_contra! hm
    exact test ht u (fun n => n) (fun z hz he => (he (hm z hz)).elim) Nat.cast_injective
  refine ⟨⟨S, ⟨u, hu⟩, ⟨v, hv⟩, fun e => hvu (congrArg Subtype.val e), hlin, ?_⟩⟩
  exact fun b hb => test ht u b (fun z hz he => hb ⟨z, hz⟩
    (fun e => he (congrArg Subtype.val e)))

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
