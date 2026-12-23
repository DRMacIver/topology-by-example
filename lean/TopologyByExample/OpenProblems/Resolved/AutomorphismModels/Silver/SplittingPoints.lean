/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialMiller.Systems
import TopologyByExample.Forcing.PointKept.System
import all TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.RandomGuess.PureArith
import all TopologyByExample.Forcing.TrivialMiller.Covering

/-!
# The splitting number and random points of the ground model

Let `W` be a transitive model whose elements belong to countable elementary submodels over which
some point of the ground model `V` is random. Then no infinite set of natural numbers in `W` is
almost contained in, or almost disjoint from, all sets of the ground model: the characteristic
function of a set which is random over a submodel is not constant on any infinite set of the
submodel. If the continuum hypothesis holds in `V`, and `V` and `W` have the same `ω₁`, then the
splitting number of `W` is `ℵ₁`.

* `splittingNumber_of_points`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open TransitiveModel PartitionTight PPointLimit RandomGuess Encodable RandomKept TrivialMiller
open SuppliedRates
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- Some point of the ground model is not constant on any final segment of a given infinite set. -/
private theorem exists_not_constant (h : IsGround V ι r U) (hs : Supplied W (pointSystems V U))
    {A : Set ℕ} (hA : A ∈ reals W) (hAi : A.Infinite) : ∃ y : ℕ → Bool,
      (Ar (reals V) fun i ↦ y i = true) ∧ ∀ (b : Bool) (n : ℕ), ∃ i ∈ A, n ≤ i ∧ y i ≠ b := by
  have h𝒩 := arithClosed_reals (V := W)
  have hAa := ar_mem hA
  obtain ⟨Q, hQ, hQe⟩ : ∃ Q : ℕ × ℕ × Test → Prop, Ar (reals W) Q ∧
    ∀ e m t, MeasuredQSet.Small e m t ↔ Q (e, m, t) :=
      ⟨_, MeasuredQSet.ar_small h𝒩, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨f, hf, hfs⟩ := exists_fun h𝒩 (α := ℕ) (β := Test)
    (R := fun m t ↦ MeasuredQSet.Small 0 m t ∧
      ∃ k : ℕ, ∀ s : Str, s.length = k →
        (∃ b : Bool, ∀ i : ℕ, i ∈ A → m ≤ i → i < k → s[i]? = some b) → s ∈ t.1)
    (by simp only [hQe]; arith h𝒩 [hAa, hQ]) fun m ↦ by
      obtain ⟨t, h1, h2⟩ := exists_test hAi m
      exact ⟨(t, []), h1, h2⟩
  have hw : weight (⋃ m, {s | s ∈ (f m).1}) ≠ ∞ :=
    ne_top_of_le_ne_top (b := 1 + 1) (by simp) ((weight_iUnion_le _).trans
      ((tsum_le_tsum fun m ↦ (hfs m).1.weight).trans (by
        rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
        norm_num)))
  obtain ⟨R, hR, hRe⟩ : ∃ R : ℕ × Test → Prop, Ar (reals W) R ∧ ∀ m t, f m = t ↔ R (m, t) :=
    ⟨_, hf, fun _ _ ↦ Iff.rfl⟩
  have hT : Ar (reals W) fun s : Str ↦ ∃ (m : ℕ) (t : Test), R (m, t) ∧ s ∈ t.1 := by
    arith h𝒩 [hR]
  obtain ⟨y, hy, n₀, hn₀⟩ := exists_passes h hs (hT.of_iff fun s ↦ by
    simp [← hRe]) hw
  refine ⟨y, hy, fun b n ↦ ?_⟩
  by_contra hc
  push Not at hc
  obtain ⟨h1, l, hl⟩ := hfs (max n n₀)
  have h2 : seg y l ∈ (f (max n n₀)).1 := hl _ (by simp) ⟨b, fun i hi hin hil ↦ by
    simp [seg, hil, hc i hi ((le_max_left _ _).trans hin)]⟩
  refine hn₀ l ((le_max_right n n₀).trans ?_) (Set.mem_iUnion.mpr ⟨_, h2⟩)
  have h3 : (2⁻¹ : ℝ≥0∞) ^ l ≤ 2⁻¹ ^ max n n₀ := by
    have := (weight_mono (S := {s | s ∈ (f (max n n₀)).1}) (Set.singleton_subset_iff.mpr h2)).trans
      h1.weight
    rwa [weight_singleton, length_seg] at this
  by_contra hlt
  have h4 : (2 : ℝ≥0∞) ^ max n n₀ ≤ 2 ^ l := by
    rwa [← ENNReal.inv_pow, ← ENNReal.inv_pow, ENNReal.inv_le_inv] at h3
  have h5 : 2 ^ max n n₀ ≤ 2 ^ l := by exact_mod_cast h4
  exact hlt ((Nat.pow_le_pow_iff_right (by norm_num)).mp h5)

/-- **The splitting number is `ℵ₁`** if each element of the model belongs to a submodel over which
some point of the ground model is random. -/
theorem splittingNumber_of_points (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : Supplied W (pointSystems V U)) (h1 : aleph1In V = aleph1In W) :
    SplittingNumberEqAleph1In W := by
  have hωV := omega_mem (M := V)
  have hω := omega_mem (M := W)
  have hP := powersetIn_mem hωV
  have hF : ZFSet.sep IsInfiniteSubOmega (powersetIn V ZFSet.omega) ∈ V :=
    sep_mem_of_definable (P := fun x ↦ (∀ y ∈ x, y ∈ ZFSet.omega) ∧ ∀ n ∈ ZFSet.omega.{u},
      ∃ k ∈ x, n ∈ k) (by zfdef) hP
  obtain ⟨j, hj, hji⟩ := hasInjectionIn_trans hF hP aleph1In_mem
    (hasInjectionIn_of_subset hF ZFSet.sep_subset) ⟨ι, h.memι, h.inj⟩
  refine ⟨_, hVW hF, fun x hx ↦ (ZFSet.mem_sep.mp hx).2, ⟨j, hVW hj, h1 ▸ hji⟩, fun A hA hAi ↦ ?_⟩
  obtain ⟨hAW, hAω⟩ := (mem_powersetIn hω).mp hA
  obtain ⟨A, rfl⟩ := exists_natSet hAω
  obtain ⟨y, hy, key⟩ := exists_not_constant h hs hAW (infinite_iff.mp hAi)
  have hyV : natSet.{u} {i | y i = true} ∈ V := PointKept.natSet_mem hy
  have hi1 : IsInfiniteSubOmega (natSet.{u} A ∩ natSet {i | y i = true}) := by
    refine ⟨fun z hz ↦ natSet_subset _ (ZFSet.mem_inter.mp hz).1, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, hni, h2⟩ := key false (n + 1)
    exact ⟨zfNat i, ZFSet.mem_inter.mpr ⟨zfNat_mem_natSet.mpr hi, zfNat_mem_natSet.mpr
      (by simpa using h2)⟩, zfNat_mem_iff.mpr hni⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωV).mpr ⟨hyV, natSet_subset _⟩, natSet_subset _,
    fun n hn ↦ ?_⟩, hi1, fun z hz ↦ natSet_subset _ (ZFSet.mem_sdiff.mp hz).1, fun n hn ↦ ?_⟩
  · obtain ⟨k, hk, hnk⟩ := hi1.2 n hn
    exact ⟨k, (ZFSet.mem_inter.mp hk).2, hnk⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, hni, h2⟩ := key true (n + 1)
    exact ⟨zfNat i, ZFSet.mem_sdiff.mpr ⟨zfNat_mem_natSet.mpr hi, fun h3 ↦
      h2 (zfNat_mem_natSet.mp h3)⟩, zfNat_mem_iff.mpr hni⟩

end TopologyByExample.Forcing.RandomPoint
