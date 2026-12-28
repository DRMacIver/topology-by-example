/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelSequence
public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Fusion for the countable support Silver product

Every assignment in the elementary submodel uses only rows in the submodel.
The scheduled refinements thus have a union with countable support and
infinitely many free positions per row. The finite decisions imply properness
and the slalom property. Over CH the ground reals form a dominating family
of size ℵ₁.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel Forcing.PartitionForcing Forcing.PPointLimit
open ZFSet (pair prod)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {N θ e κ p f : ZFSet.{u}}

/-- Each coordinate of an assignment in the elementary submodel belongs to it. -/
theorem Cond.support_model (hp : Cond M κ p) (hm : Model M θ N) (hpN : p ∈ N) : dom p ⊆ N := by
  have ht := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have hc : IsCountableIn M entries := isCountableIn_prod omega_mem ht isCountableIn_omega
    (isCountableIn_of_subset ht omega_mem
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega)
  have hs : p ⊆ prod (dom p) entries := by
    intro x hx
    obtain ⟨i, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hx)
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hx⟩, hy⟩
  have hcnt := isCountableIn_of_subset hp.mem (prod_mem (dom_mem hp.mem) entries_mem) hs
    (isCountableIn_prod (dom_mem hp.mem) entries_mem hp.count hc)
  intro i hi
  obtain ⟨y, hy⟩ := mem_dom.mp hi
  exact (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2
    (elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hpN hcnt hy)).1

/-- The union of a scheduled sequence is a lower bound in the Silver product. -/
theorem fusion {hk : κ ∈ M} (hm : Model M θ N)
    (he : IsInjection (prod N ZFSet.omega) ZFSet.omega e)
    (hf : f ∈ M) (hfunc : ZFSet.IsFunc ZFSet.omega (N ∩ (product hk).P) f)
    (hs : ∀ n ∈ ZFSet.omega, let q := apply f (insert n n)
      (product hk).Le q (apply f n) ∧ Keep N κ e n (apply f n) q) :
    ∀ n ∈ ZFSet.omega, (product hk).Le (ZFSet.sUnion (ran f)) (apply f n) := by
  let P (n : ℕ) := apply f (zfNat n)
  let q := ZFSet.sUnion (ran f)
  have hP (n : ℕ) : P n ∈ N ∧ Cond M κ (P n) :=
    (ZFSet.mem_inter.mp (apply_mem_codomain hfunc (zfNat_mem_omega n))).imp_right
      (mem_conditions hk).mp
  have hstep (n : ℕ) : P n ⊆ P (n+1) ∧ Keep N κ e (zfNat n) (P n) (P (n+1)) :=
    ⟨((product_le hk).mp (hs _ (zfNat_mem_omega n)).1).2.2, (hs _ (zfNat_mem_omega n)).2⟩
  have mono {a b : ℕ} (h : a ≤ b) : P a ⊆ P b := by
    induction b, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).1 (ih h)
  have sub (n) : P n ⊆ q := fun _ h ↦ ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hfunc)
      ((dom_eq_of_isFunc hfunc).symm ▸ zfNat_mem_omega n)⟩, h⟩
  have atStage {x} (hx : x ∈ q) : ∃ n, x ∈ P n := by
    obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨m, hm⟩ := mem_ran.mp ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfunc.1 hm)).1
    exact ⟨n, by unfold P; rwa [apply_eq_of_mem (isFunction_of_isFunc hfunc) hm]⟩
  have hqm := sUnion_mem (ran_mem hf)
  have hdom : dom q ⊆ N := by
    intro i hi
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    obtain ⟨n, hn⟩ := atStage hy
    exact (hP n).2.support_model hm (hP n).1 (mem_dom.mpr ⟨_, hn⟩)
  have hsub : q ⊆ prod κ entries := by
    intro x hx
    obtain ⟨n, hn⟩ := atStage hx
    exact (hP n).2.sub hn
  have hq : Cond M κ q := by
    refine ⟨hqm, hsub, isCountableIn_of_subset (dom_mem hqm) hm.elem.1 hdom hm.elem.2.1,
      fun i k b c hb hc ↦ ?_, fun i m hmw ↦ ?_⟩
    · obtain ⟨a, ha⟩ := atStage hb
      obtain ⟨d, hd⟩ := atStage hc
      exact (hP (max a d)).2.unique (mono (le_max_left a d) ha) (mono (le_max_right a d) hd)
    by_cases hi : i ∈ dom q
    · have hiN := hdom hi
      obtain ⟨y, hy⟩ := mem_dom.mp hi
      have hiκ := (ZFSet.pair_mem_prod.mp (hsub hy)).1
      obtain ⟨j, hj, -⟩ := he.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hiN, hmw⟩)
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he.1.1 hj)).2
      obtain ⟨k, hk, hfirst⟩ := (hP (l + 1)).2.first i hmw
      have stable (n : ℕ) (hn : l + 1 ≤ n) : First (P n) i m k := by
        induction n, hn using Nat.le_induction with
        | base => exact hfirst
        | succ n hn ih =>
          exact (hstep n).2.first (hstep n).1 hiN hiκ hmw (zfNat_mem_iff.mpr hn) hj hk ih
      refine ⟨k, hk, hfirst.1, fun b hb h ↦ ?_⟩
      obtain ⟨n, hn⟩ := atStage h
      exact (stable _ (le_max_left (l + 1) n)).2.1 b hb (mono (le_max_right _ _) hn)
    obtain ⟨k, hk, hmk, -⟩ := (hP 0).2.free i m hmw
    exact ⟨k, hk, hmk, fun _ _ h ↦ hi (mem_dom.mpr ⟨_, h⟩)⟩
  intro n hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact (product_le hk).mpr ⟨hq, (hP k).2, sub k⟩

/-- The Silver product meets the n-th dense requirement by at most `2^n` conditions. -/
theorem finite_decisions (hk : κ ∈ M) : FinitelyDecisive M (product hk) := by
  intro θ N hm _ _ D hD hDN hd p hpN hp
  obtain ⟨e, heM, he⟩ := isCountableIn_prod hm.elem.1 omega_mem hm.elem.2.1 isCountableIn_omega
  obtain ⟨f, hf, hfunc, h0, hs⟩ := sequence hm heM he hD hDN hd hp hpN
  have hq := fusion hm he hf hfunc (fun n hn ↦ ⟨(hs n hn).1, (hs n hn).2.1⟩)
  have hqp := hq _ ZFSet.omega_zero
  rw [h0] at hqp
  refine ⟨_, hqp, collect hD hqp.mem_left fun n hn ↦ ?_⟩
  obtain ⟨A, hA, hi, hsub, hpred⟩ := (hs n hn).2.2
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨A, hA, hi, hsub, fun r hr h ↦ hpred _ hr (h.trans (hq _ (zfNat_mem_omega (a + 1))))⟩

/-- Every new function from ω to a ground set lies in a ground slalom of any
prescribed positive ground width tending to infinity. -/
theorem product_slalom (hk : κ ∈ M) {G : Set ZFSet.{u}} (hg : IsGeneric (product hk) G) :
    Slalom M (genericExtension M (product hk).P G) :=
  (finite_decisions hk).slalom hg

/-- In the Silver extension over CH the dominating number is ℵ₁. -/
theorem product_dominating (V : CTM.{u}) (hk : κ ∈ V.carrier) (hc : CHIn V.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric (product hk) G) :
    DominatingNumberEqAleph1In (V.extend _ hg).carrier :=
  Slalom.dominatingNumberEqAleph1In (subset_genericExtension _ hg.one_mem) hc
    (proper_preserves_aleph1 V _ (finite_decisions hk).isProper hg) (product_slalom hk hg)

end TopologyByExample.OpenProblems.Resolved.Silver
