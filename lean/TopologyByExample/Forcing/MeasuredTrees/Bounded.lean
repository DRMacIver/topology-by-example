/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Meeting
public import TopologyByExample.Forcing.RandomGuess.PureArith
public import TopologyByExample.Forcing.SplittingTrees.Poset

/-!
# Bounded formulas on the mass codes

Only two operations on variable conditions are needed for the point argument.
These are taking support and comparing two masses with a rational lower bound
on the ratio of their totals. Both are given by bounded formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Encodable
open SplittingTrees (str num str_num num_str primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N c d : ZFSet.{u}}

/-- Apply a uniformly arithmetic predicate to two subsets of ω and a natural number. -/
theorem bounded {R : Set ℕ → Set ℕ → ℕ → Prop} (hm : ArithModel V θ N)
    (hr : PAr.{u} R) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k, BDef N fun ρ ↦ P (ρ i) (ρ j) (ρ k)) ∧
      ∀ c d : ZFSet.{u}, c ⊆ ZFSet.omega → d ⊆ ZFSet.omega → ∀ k,
        P c d (zfNat k) ↔ R (nums c) (nums d) k := by
  obtain ⟨Q, hQ, e⟩ := hr
  let env (c d k : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    fun | 0 => k | 1 => c | 2 => d | 3 => primSet | _ => ZFSet.omega
  refine ⟨fun c d k ↦ Q (env c d k), fun i j k ↦ ?_, fun c d hc hd k ↦ ?_⟩
  · have h : ∀ l, BTerm N fun ρ ↦ env (ρ i) (ρ j) (ρ k) l := by
      rintro (_ | _ | _ | _ | _)
      exacts [.var hm.nonempty _, .var hm.nonempty _, .var hm.nonempty _, .const hm.prim,
        .const hm.omega]
    choose a ha h using h
    choose j hj using fun i ↦ h i i
    refine ⟨_, a, hQ.reindex j, ha, fun ρ ↦ ?_⟩
    exact iff_of_eq (congrArg Q (funext fun i ↦ (hj i ρ a rfl).symm))
  · simpa using e (env c d (zfNat k)) rfl rfl (nums c) (nums d) k rfl
      (natSet_nums hc).symm (natSet_nums hd).symm

/-- A support comparison with a lower bound on the total. -/
def Fits (c d : ZFSet.{u}) (k : ℕ) : Prop :=
  mass c ≤ mass d ∧ rat (Nat.unpair k) * mass d [] ≤ mass c []

private theorem le_iff {x y : ℝ} (hy : 0 ≤ y) :
    x ≤ y ↔ ∀ q, rat q ≤ x → rat q ≤ y := by
  refine ⟨fun h _ hq ↦ hq.trans h, fun h ↦ ?_⟩
  by_contra! h'
  obtain ⟨q, h1, h2⟩ := exists_rat hy h'
  exact h1.not_ge (h q h2.le)

theorem bounded_fits (hm : ArithModel V θ N) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k, BDef N fun ρ ↦ P (ρ i) (ρ j) (ρ k)) ∧
      ∀ c d, IsCond c → IsCond d → ∀ k, P c d (zfNat k) ↔ Fits c d k := by
  obtain ⟨P, hP, he⟩ := bounded hm (R := fun G U n ↦
    (∀ s q, cut G s q → cut U s q) ∧ ∀ p q, cut U [] p → cut G [] q ∨
      n.unpair.1 * p.1 * (q.2 + 1) ≤ q.1 * ((n.unpair.2 + 1) * (p.2 + 1)))
    (by unfold cut Has; parith [Primrec.nat_mul, primrec_two_pow, Primrec.unpair])
  refine ⟨P, hP, fun c d hc hd k ↦ (he c d hc.1 hd.1 k).trans ?_⟩
  simp only [cut_iff hc.2, cut_iff hd.2, ← rat_mul_le]
  refine and_congr (forall_congr' fun s ↦ (le_iff (hd.nearlyFair.nonneg s)).symm) ?_
  constructor
  · intro h
    by_contra! h'
    obtain ⟨q, h1, h2⟩ := exists_rat hc.pos.le h'
    have h0 : 0 < rat k.unpair := pos_of_mul_pos_left ((hc.pos.trans h1).trans h2) hd.pos.le
    obtain ⟨p, h3, h4⟩ := exists_rat (div_nonneg (rat_nonneg q) h0.le)
      ((div_lt_iff₀' h0).mpr h2)
    exact ((div_lt_iff₀' h0).mp h3).not_ge ((h p q h4.le).resolve_left h1.not_ge)
  · intro h p q hp
    exact or_iff_not_imp_left.mpr fun hn ↦
      (mul_le_mul_of_nonneg_left hp (rat_nonneg _)).trans (h.trans (not_le.mp hn).le)

theorem bounded_visible (hm : ArithModel V θ N) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, (∀ i j, BDef N fun ρ ↦ P (ρ i) (ρ j)) ∧
      ∀ c, IsCond c → ∀ k, P c (zfNat k) ↔ str k ∈ tree c := by
  obtain ⟨P, hP, he⟩ := bounded hm (R := fun G _ k ↦ (∀ n, n ∉ G) ∨ Positive G (str k))
    (by unfold Positive Has; parith [primrec_str])
  exact ⟨fun c k ↦ P c c k, fun _ _ ↦ hP _ _ _, fun c hc k ↦
    (he c c hc.1 hc.1 k).trans ((or_congr_left Set.eq_empty_iff_forall_notMem.symm).trans
      (mem_supp_massOf hc.2).symm)⟩

end TopologyByExample.MeasuredTrees
