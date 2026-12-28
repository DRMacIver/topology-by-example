/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelFinite
public import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# A schedule for Silver fusion

Index the pairs (row of the elementary submodel, lower bound) injectively
by natural numbers. At step n keep the first free bit above the lower bound
for each request of index less than n. Each protected place remains the first
such place, so the schedule can be computed from the current condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel Forcing.PartitionForcing
open ZFSet (pair prod)

variable {M : Set ZFSet.{u}} {N κ p q i m k l e n : ZFSet.{u}}

/-- The first free position above a bound. -/
def First (p i m k : ZFSet.{u}) : Prop :=
  m ∈ k ∧ Free p i k ∧ ∀ l ∈ k, m ∈ l → ¬ Free p i l

/-- The first free position is determined uniquely. -/
theorem First.unique (h : First p i m k) (h' : First p i m l)
    (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) : k = l := by
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hl) with hlt | he | hgt
  · exact (h'.2.2 _ hlt h.1 h.2.1).elim
  · exact he
  exact (h.2.2 _ hgt h'.1 h'.2.1).elim

/-- Every bound admits a first free position. -/
theorem Cond.first (hp : Cond M κ p) (i) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, First p i m k := by
  classical
  have hex : ∃ a : ℕ, m ∈ zfNat a ∧ Free p i (zfNat a) := by
    obtain ⟨k, hk, h⟩ := hp.free i _ hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨a, h⟩
  refine ⟨_, zfNat_mem_omega (Nat.find hex), (Nat.find_spec hex).1, (Nat.find_spec hex).2,
    fun l hl hml hfl ↦ ?_⟩
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hl)
  exact Nat.find_min hex (zfNat_mem_iff.mp hl) ⟨hml, hfl⟩

/-- Protection of all requests already scheduled. -/
def Keep (N κ e n p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ N, i ∈ κ → ∀ m ∈ ZFSet.omega, ∀ j ∈ n, pair (pair i m) j ∈ e →
    ∀ k ∈ ZFSet.omega, First p i m k → Free q i k

/-- A protected position is still first after the refinement. -/
theorem Keep.first (h : Keep N κ e n p q) (hs : p ⊆ q) (hiN : i ∈ N) (hi : i ∈ κ)
    (hm : m ∈ ZFSet.omega) {j} (hj : j ∈ n) (he : pair (pair i m) j ∈ e)
    (hk : k ∈ ZFSet.omega) (hf : First p i m k) : First q i m k :=
  ⟨hf.1, h i hiN hi m hm j hj he k hk hf, fun l hl hml hfl ↦
    hf.2.2 l hl hml fun b hb h ↦ hfl b hb (hs h)⟩

/-- Protection is definable in the ground model. -/
theorem keep_def [TransitiveModel M] (hN : N ∈ M) (hk : κ ∈ M) (he : e ∈ M) :
    Definable3 M (Keep N κ e) := by
  have htwo := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  unfold Keep First Free
  zfdef

/-- The scheduled positions form a set of size at most n. -/
theorem positions (he : IsInjection (prod N ZFSet.omega) ZFSet.omega e) (κ p : ZFSet.{u})
    (n : ℕ) :
    ∃ K : Finset (ZFSet.{u} × ZFSet.{u}), K.card ≤ n ∧
      (∀ x ∈ K, x.1 ∈ N ∧ x.1 ∈ κ ∧ x.2 ∈ ZFSet.omega) ∧
      (∀ x ∈ K, Free p x.1 x.2) ∧
      ∀ q, (∀ x ∈ K, Free q x.1 x.2) → Keep N κ e (zfNat n) p q := by
  classical
  let S : Set (ZFSet.{u} × ZFSet.{u}) := {x | x.1 ∈ N ∧ x.1 ∈ κ ∧ x.2 ∈ ZFSet.omega ∧
    ∃ m ∈ ZFSet.omega, ∃ j ∈ zfNat n, pair (pair x.1 m) j ∈ e ∧ First p x.1 m x.2}
  have key : ∀ x ∈ S, ∃ m j, j ∈ zfNat n ∧ pair (pair x.1 m) j ∈ e ∧ First p x.1 m x.2 := by
    rintro x ⟨_, _, _, m, _, j, hj, h⟩
    exact ⟨m, j, hj, h⟩
  choose! a f h using key
  have bound : S.encard ≤ size (zfNat.{u} n) := by
    refine Set.encard_le_encard_of_injOn (f := f) (fun x hx ↦ (h x hx).1) fun x hx y hy heq ↦ ?_
    have h₁ := (h x hx).2.1
    have h₂ := (h y hy).2.1
    rw [← heq] at h₂
    obtain ⟨hi, hm⟩ := ZFSet.pair_inj.mp (he.2 _ (ZFSet.pair_mem_prod.mp (he.1.1 h₁)).1 _
      (ZFSet.pair_mem_prod.mp (he.1.1 h₂)).1 _ (ZFSet.pair_mem_prod.mp (he.1.1 h₁)).2 h₁ h₂)
    have hx' := (h x hx).2.2
    rw [hi, hm] at hx'
    exact Prod.ext hi (hx'.unique (h y hy).2.2 hx.2.2.1 hy.2.2.1)
  rw [size_zfNat] at bound
  have hs := Set.finite_of_encard_le_coe bound
  refine ⟨hs.toFinset, ?_, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun q hq i hi hk m hm j hj hpair k hkw hfirst ↦ ?_⟩
  · rw [hs.encard_eq_coe_toFinset_card, Nat.cast_le] at bound
    exact bound
  · have hh := hs.mem_toFinset.mp hx
    exact ⟨hh.1, hh.2.1, hh.2.2.1⟩
  · exact (h x (hs.mem_toFinset.mp hx)).2.2.2.1
  · exact hq (i, k) (hs.mem_toFinset.mpr ⟨hi, hk, hkw, m, hm, j, hj, hpair, hfirst⟩)

end TopologyByExample.OpenProblems.Resolved.Silver
