/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.SuppliedRates.Base
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.RandomGuess.Tree

/-!
# A splitting family from good submodels

Let `A` be an infinite set of natural numbers. The strings of some length which are constant on the
elements of `A` above `m` have small weight, if the length is large enough. So a point which avoids
the tests of a double sequence obtained from `A` is not constant on any final segment of `A`. Hence
the points of the ground model given by the countable stages form a splitting family in each
extension with good submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess MeasuredQSet
open MeasuredModel RandomKept Encodable CreatureQSet
open scoped ENNReal

/-! ### Strings which are constant on a set -/

/-- The strings of length `k` which have the value `b` at all elements of `A` from `m` on. -/
private def constant (A : Set ℕ) (b : Bool) (m k : ℕ) : Set Str :=
  {s | s.length = k ∧ ∀ i ∈ A, m ≤ i → i < k → s[i]? = some b}

open Classical in
/-- The weight halves at each element of the set. -/
private theorem weight_constant_le (A : Set ℕ) (b : Bool) (m k : ℕ) :
    weight (constant A b m k) ≤ 2⁻¹ ^ Nat.count (fun i ↦ i ∈ A ∧ m ≤ i) k := by
  induction k with
  | zero =>
    refine (weight_mono (S := {[]}) fun s hs ↦ ?_).trans (by simp [weight_singleton])
    exact List.length_eq_zero_iff.mp hs.1
  | succ k ih =>
    have hi (c : Bool) : Function.Injective fun s : Str ↦ s ++ [c] := fun _ _ h ↦ by simpa using h
    have hw (c : Bool) := weight_image (hi c) (k := 1) (fun s ↦ by simp) (constant A b m k)
    have hs {s : Str} (h : s ∈ constant A b m (k + 1)) :
        ∃ t ∈ constant A b m k, ∃ c, s = t ++ [c] ∧ (k ∈ A ∧ m ≤ k → c = b) := by
      obtain ⟨h1, h2⟩ := h
      rcases List.eq_nil_or_concat s with rfl | ⟨t, c, rfl⟩
      · simp at h1
      have h3 : t.length = k := by simpa using h1
      refine ⟨t, ⟨h3, fun i hi hm hk ↦ ?_⟩, c, by simp, fun hk ↦ ?_⟩
      · have := h2 i hi hm (by omega)
        rwa [List.concat_eq_append, List.getElem?_append_left (by omega)] at this
      · have := h2 k hk.1 hk.2 (by omega)
        simpa [← h3] using this
    rw [Nat.count_succ]
    by_cases hk : k ∈ A ∧ m ≤ k
    · rw [ite_eq_left hk, pow_succ]
      refine (weight_mono (S := (fun s : Str ↦ s ++ [b]) '' constant A b m k) fun s h ↦ ?_).trans ?_
      · obtain ⟨t, ht, c, rfl, hc⟩ := hs h
        exact ⟨t, ht, by rw [hc hk]⟩
      · rw [hw b, pow_one]
        exact mul_le_mul_left ih _
    · rw [ite_eq_right hk, add_zero]
      refine (weight_mono (S := (fun s : Str ↦ s ++ [true]) '' constant A b m k ∪
        (fun s : Str ↦ s ++ [false]) '' constant A b m k) fun s h ↦ ?_).trans ?_
      · obtain ⟨t, ht, c, rfl, -⟩ := hs h
        cases c
        exacts [.inr ⟨t, ht, rfl⟩, .inl ⟨t, ht, rfl⟩]
      · refine (weight_union_le _ _).trans ?_
        rw [hw, hw, pow_one, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
        exact ih

/-- For an infinite set there are small tests which contain all strings that are constant on the
elements of the set from `m` on, for some length. -/
theorem exists_test {A : Set ℕ} (hA : A.Infinite) (m : ℕ) :
    ∃ t : List Str, Small 0 m (t, []) ∧ ∃ k : ℕ, ∀ s : Str, s.length = k →
      (∃ b : Bool, ∀ i : ℕ, i ∈ A → m ≤ i → i < k → s[i]? = some b) → s ∈ t := by
  classical
  have hinf : {i | i ∈ A ∧ m ≤ i}.Infinite := by
    refine Set.Infinite.mono (fun i hi ↦ ?_) (hA.sdiff (Set.finite_lt_nat m))
    exact ⟨hi.1, not_lt.mp hi.2⟩
  let k := Nat.nth (fun i ↦ i ∈ A ∧ m ≤ i) (m + 1)
  have hk : Nat.count (fun i ↦ i ∈ A ∧ m ≤ i) k = m + 1 := Nat.count_nth_of_infinite hinf _
  have hf : (constant A true m k ∪ constant A false m k).Finite :=
    (List.finite_length_eq Bool k).subset fun s hs ↦ hs.elim (fun h ↦ h.1) fun h ↦ h.1
  refine ⟨hf.toFinset.toList, ⟨?_, by simp, fun q _ w ↦ by simp [fib]⟩, k, fun s hs ⟨b, h⟩ ↦ ?_⟩
  · have he : {s | s ∈ hf.toFinset.toList} = constant A true m k ∪ constant A false m k := by
      ext s
      simp
    change weight {s | s ∈ hf.toFinset.toList} ≤ _
    rw [he]
    refine (weight_union_le _ _).trans ((add_le_add (weight_constant_le A true m k)
      (weight_constant_le A false m k)).trans ?_)
    rw [hk, pow_succ, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
  · refine Finset.mem_toList.mpr (hf.mem_toFinset.mpr ?_)
    cases b
    exacts [.inr ⟨hs, h⟩, .inl ⟨hs, h⟩]

/-! ### Good submodels and splitting -/

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N r ι d : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The point of a good submodel is not constant on any final segment of an infinite set in the
submodel. -/
private theorem not_constant (hm : ArithModel W θ N) {a : ℕ → Bool} {Q : ℕ → Set ℕ}
    (hT : (valueTests V a Q d).A ∈ N) (hG : GoodR (valueTests V a Q d) rates N) {A : Set ℕ}
    (hA : A ∈ reals N) (hAi : A.Infinite) (b : Bool) (n : ℕ) : ∃ i ∈ A, n ≤ i ∧ a i ≠ b := by
  have h𝒩 := hm.arithClosed
  have hAa : Ar (reals N) fun i : ℕ ↦ i ∈ A := by simpa [Ar] using hA
  obtain ⟨Q', hQ', hQe⟩ : ∃ Q : ℕ × ℕ × Test → Prop, Ar (reals N) Q ∧
    ∀ e m t, Small e m t ↔ Q (e, m, t) := ⟨_, ar_small h𝒩, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨f, hf, hfs⟩ := exists_fun h𝒩 (α := ℕ) (β := Test) (R := fun m t ↦ Small 0 m t ∧
    ∃ k : ℕ, ∀ s : Str, s.length = k →
      (∃ b : Bool, ∀ i : ℕ, i ∈ A → m ≤ i → i < k → s[i]? = some b) → s ∈ t.1)
    (by simp only [hQe]; arith h𝒩 [hAa, hQ']) fun m ↦ by
      obtain ⟨t, h1, h2⟩ := exists_test hAi m
      exact ⟨(t, []), h1, h2⟩
  obtain ⟨g, hg, hgf, hgv⟩ := exists_double_mem hm hT (natSet_subset _)
    (a := fun _ m ↦ encode (f m)) (by
      have : Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ ∃ t : Test, encode t = p.2 ∧ f p.1.2 = t := by
        obtain ⟨R, hR, hRe⟩ : ∃ R : ℕ × Test → Prop, Ar (reals N) R ∧
          ∀ m t, f m = t ↔ R (m, t) := ⟨_, hf, fun _ _ ↦ Iff.rfl⟩
        simp only [hRe]
        arith h𝒩 [hR]
      exact this.of_iff fun p ↦ by simp) fun i m ↦ mem_valueTests_A.mpr ⟨_, rfl⟩
  obtain ⟨k, hk⟩ := hG.avoid (rate 0) (mem_rates.mpr ⟨0, rfl⟩) g hg hgf fun i m ↦ by
    rw [hgv]
    exact mem_rate.mpr (hfs m).1
  by_contra hc
  push Not at hc
  have h1 := hk k le_rfl (max k n) (le_max_left _ _)
  rw [hgv, mem_valueTests_bad] at h1
  obtain ⟨-, l, hl⟩ := hfs (max k n)
  refine h1 (.inl ⟨seg a l, hl _ (by simp) ⟨b, fun i hi hin hil ↦ ?_⟩, by simp⟩)
  simp [seg, hil, hc i hi ((le_max_right _ _).trans hin)]

/-- The set of the pairs of a countable stage and its set of natural numbers. -/
private theorem exists_points (h : IsBase V ι r U) : ∃ f ∈ V, ZFSet.IsFunc (aleph1In V)
    (powersetIn V ZFSet.omega) f ∧ ∀ δ ∈ aleph1In V, apply f δ = natSet (row (U δ) 0) := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hp := powersetIn_mem hω
  have hr := h.mem
  have h0 : zfNat.{u} 0 ∈ V := zfNat_mem 0
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hrow {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) : natSet (row (U δ) 0) ∈
      powersetIn V ZFSet.omega := (mem_powersetIn hω).mpr
    ⟨row_mem arithClosed_reals (h.real δ hδ).1 0, natSet_subset _⟩
  let R (δ x : ZFSet.{u}) : Prop := ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair δ w ∈ r ∧
    ∀ n ∈ ZFSet.omega.{u}, n ∈ x ↔ ∃ q ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (zfNat 0) n) q ∈ π ∧ q ∈ w
  have hR {δ x : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hx : x ⊆ ZFSet.omega) :
      R δ x ↔ x = natSet (row (U δ) 0) := by
    have hf := isFunction_of_isFunc h.func
    have hpr := pair_apply_mem hf ((dom_eq_of_isFunc h.func).symm ▸ hδ)
    rw [(h.real δ hδ).2] at hpr
    have hv (n : ℕ) : (∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair (zfNat 0) (zfNat n)) q ∈ π ∧
        q ∈ natSet (U δ)) ↔ n ∈ row (U δ) 0 := by
      simp [exists_mem_omega, hpi, row]
    constructor
    · rintro ⟨w, -, hw, hn⟩
      obtain rfl := hf.2 _ _ _ hw hpr
      ext z
      constructor
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hx hz)
        exact zfNat_mem_natSet.mpr ((hv n).mp ((hn _ (zfNat_mem_omega n)).mp hz))
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
        exact (hn _ (zfNat_mem_omega n)).mpr ((hv n).mpr (zfNat_mem_natSet.mp hz))
    · rintro rfl
      refine ⟨_, (ZFSet.pair_mem_prod.mp (h.func.1 hpr)).2, hpr, fun n hn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_natSet.trans (hv n).symm
  have hf := pairSep_mem (P := R) (M := V) (by unfold R; zfdef) h1 hp
  have hfm {δ x : ZFSet.{u}} : ZFSet.pair δ x ∈ ZFSet.pairSep R (aleph1In V)
      (powersetIn V ZFSet.omega) ↔ δ ∈ aleph1In V ∧ x = natSet (row (U δ) 0) := by
    rw [pair_mem_pairSep]
    constructor
    · rintro ⟨h2, h3, h4⟩
      exact ⟨h2, (hR h2 ((mem_powersetIn hω).mp h3).2).mp h4⟩
    · rintro ⟨h2, rfl⟩
      exact ⟨h2, hrow h2, (hR h2 (natSet_subset _)).mpr rfl⟩
  have hfun : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega)
      (ZFSet.pairSep R (aleph1In V) (powersetIn V ZFSet.omega)) := by
    refine ⟨fun z hz ↦ ?_, fun δ hδ ↦ ⟨_, hfm.mpr ⟨hδ, rfl⟩, fun x hx ↦ (hfm.mp hx).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  exact ⟨_, hf, hfun, fun δ hδ ↦ apply_eq_of_mem (isFunction_of_isFunc hfun) (hfm.mpr ⟨hδ, rfl⟩)⟩

/-- Infinite sets of natural numbers. -/
theorem infinite_iff {A : Set ℕ} : IsInfiniteSubOmega (natSet.{u} A) ↔ A.Infinite := by
  rw [Set.infinite_iff_exists_gt]
  refine ⟨fun h n ↦ ?_, fun h ↦ ⟨natSet_subset _, fun n hn ↦ ?_⟩⟩
  · obtain ⟨k, hk, hnk⟩ := h.2 _ (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
    exact ⟨k, zfNat_mem_natSet.mp hk, zfNat_mem_iff.mp hnk⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk, hnk⟩ := h n
    exact ⟨_, zfNat_mem_natSet.mpr hk, zfNat_mem_iff.mpr hnk⟩

/-- **The splitting number is `ℵ₁`** in each extension with good submodels for the tests with
values and all rates. -/
theorem splittingNumberEqAleph1In_of_suppliedR (h : IsBase V ι r U) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (hs : SuppliedR W (baseSystems V U) rates) :
    SplittingNumberEqAleph1In W := by
  obtain ⟨f, hf, hff, hfv⟩ := exists_points h
  have hω := omega_mem (M := W)
  have hfn := isFunction_of_isFunc hff
  have hfd := dom_eq_of_isFunc hff
  have hrV := ran_mem hf
  have hr := hVW hrV
  have hrm {x : ZFSet.{u}} : x ∈ ran f ↔ ∃ δ ∈ aleph1In V, x = natSet (row (U δ) 0) := by
    rw [mem_ran]
    constructor
    · rintro ⟨δ, hδ⟩
      have := (ZFSet.pair_mem_prod.mp (hff.1 hδ)).1
      exact ⟨δ, this, (apply_eq_of_mem hfn hδ).symm.trans (hfv δ this)⟩
    · rintro ⟨δ, hδ, rfl⟩
      exact ⟨δ, hfv δ hδ ▸ pair_apply_mem hfn (hfd.symm ▸ hδ)⟩
  have hinj : HasInjectionIn V (ran f) (aleph1In V) :=
    hasInjectionIn_of_hasSurjectionIn hrV aleph1In_mem ⟨f, hf, ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩, hff.2⟩, fun y hy ↦ by
        obtain ⟨a, ha⟩ := mem_ran.mp hy
        exact ⟨a, (ZFSet.pair_mem_prod.mp (hff.1 ha)).1, ha⟩⟩
  have hF : ZFSet.sep IsInfiniteSubOmega (ran f) ∈ W :=
    sep_mem_of_definable (P := fun x ↦ (∀ y ∈ x, y ∈ ZFSet.omega) ∧ ∀ n ∈ ZFSet.omega.{u},
      ∃ k ∈ x, n ∈ k) (by zfdef) hr
  refine ⟨_, hF, fun x hx ↦ (ZFSet.mem_sep.mp hx).2, ?_, fun A hA hAi ↦ ?_⟩
  · obtain ⟨j, hj, hji⟩ := hinj
    exact hasInjectionIn_trans hF hr aleph1In_mem (hasInjectionIn_of_subset hF ZFSet.sep_subset)
      ⟨j, hVW hj, h1 ▸ hji⟩
  obtain ⟨hAW, hAω⟩ := (mem_powersetIn hω).mp hA
  obtain ⟨A, rfl⟩ := exists_natSet hAω
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, hTN, -, hG⟩ :=
    hs (ZFSet.pair (natSet A) primSet) (pair_mem hAW primSet_mem)
  obtain ⟨hAN, hpN⟩ := elemSubmodel_pair_proj_mem hθ hθr hN.2.2 hxN
  have hm : ArithModel W θ N := ⟨⟨hθ, hθr, hθ1, hN⟩, hpN⟩
  have key (b : Bool) (n : ℕ) : ∃ i ∈ A, n ≤ i ∧ ptY (U δ) i ≠ b :=
    not_constant hm hTN.A hG hAN (infinite_iff.mp hAi) b n
  have hi1 : IsInfiniteSubOmega (natSet A ∩ natSet (row (U δ) 0)) := by
    refine ⟨fun z hz ↦ natSet_subset _ (ZFSet.mem_inter.mp hz).1, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, hni, h2⟩ := key false (n + 1)
    refine ⟨zfNat i, ZFSet.mem_inter.mpr ⟨zfNat_mem_natSet.mpr hi, zfNat_mem_natSet.mpr ?_⟩,
      zfNat_mem_iff.mpr hni⟩
    simpa [ptY, pt] using h2
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hrm.mpr ⟨δ, hδ, rfl⟩, natSet_subset _, fun n hn ↦ ?_⟩, hi1,
    fun z hz ↦ natSet_subset _ (ZFSet.mem_sdiff.mp hz).1, fun n hn ↦ ?_⟩
  · obtain ⟨k, hk, hnk⟩ := hi1.2 n hn
    exact ⟨k, (ZFSet.mem_inter.mp hk).2, hnk⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, hni, h2⟩ := key true (n + 1)
    refine ⟨zfNat i, ZFSet.mem_sdiff.mpr ⟨zfNat_mem_natSet.mpr hi, fun h3 ↦ ?_⟩,
      zfNat_mem_iff.mpr hni⟩
    have := zfNat_mem_natSet.mp h3
    simp [ptY, pt, this] at h2

end TopologyByExample.Forcing.SuppliedRates
