/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Extend
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Universe.Properties

/-!
# The tower in the ground model

Under CH there is a sequence of infinite sets of natural numbers of length `ω₁`, strictly
decreasing modulo finite sets, whose gaps grow faster than any given function. The successive
differences form an almost disjoint family. There is also a code which attaches different finite
binary sequences to different pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The rows with index in a set of finitely many predecessors have a common almost subset. -/
private theorem exists_below {α r f : ZFSet.{u}} (hα : ZFSet.IsOrdinal α)
    (hinj : ∀ β ∈ α, ∀ γ ∈ α, ∀ k, ZFSet.pair β k ∈ f → ZFSet.pair γ k ∈ f → β = γ)
    (hd : ∀ β ∈ α, ∀ γ ∈ β, ∀ᶠ k : ℕ in Filter.atTop, zfNat k ∈ apply r β → zfNat k ∈ apply r γ)
    (n : ℕ) : ∃ D, (D = ZFSet.omega ∨ ∃ β ∈ α, D = apply r β) ∧
      ∀ᶠ k : ℕ in Filter.atTop, zfNat k ∈ D → ∀ β ∈ α, ∀ i < n, ZFSet.pair β (zfNat i) ∈ f →
        zfNat k ∈ apply r β := by
  induction n with
  | zero => exact ⟨_, .inl rfl, .of_forall fun _ _ _ _ i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | succ n ih =>
    obtain ⟨D, hD, h⟩ := ih
    by_cases hex : ∃ γ ∈ α, ZFSet.pair γ (zfNat n) ∈ f
    · obtain ⟨γ, hγ, hγn⟩ := hex
      have key : ∃ D', (D' = ZFSet.omega ∨ ∃ β ∈ α, D' = apply r β) ∧
          (∀ᶠ k : ℕ in Filter.atTop, zfNat k ∈ D' → zfNat k ∈ D) ∧
          ∀ᶠ k : ℕ in Filter.atTop, zfNat k ∈ D' → zfNat k ∈ apply r γ := by
        rcases hD with rfl | ⟨β, hβ, rfl⟩
        · exact ⟨_, .inr ⟨γ, hγ, rfl⟩, .of_forall fun k _ ↦ zfNat_mem_omega k,
            .of_forall fun _ ↦ id⟩
        · rcases (hα.mem hβ).mem_trichotomous (hα.mem hγ) with hlt | rfl | hgt
          · exact ⟨_, .inr ⟨γ, hγ, rfl⟩, hd γ hγ β hlt, .of_forall fun _ ↦ id⟩
          · exact ⟨_, .inr ⟨β, hβ, rfl⟩, .of_forall fun _ ↦ id, .of_forall fun _ ↦ id⟩
          · exact ⟨_, .inr ⟨β, hβ, rfl⟩, .of_forall fun _ ↦ id, hd β hβ γ hgt⟩
      obtain ⟨D', hD', h₁, h₂⟩ := key
      refine ⟨D', hD', ?_⟩
      filter_upwards [h, h₁, h₂] with k h h₁ h₂ hk β hβ i hi hβi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact h (h₁ hk) β hβ i hi hβi
      · exact hinj β hβ γ hγ _ hβi hγn ▸ h₂ hk
    · refine ⟨D, hD, h.mono fun k h hk β hβ i hi hβi ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact h hk β hβ i hi hβi
      · exact (hex ⟨β, hβ, hβi⟩).elim

/-- The step of the recursion: `y` is infinite, has large gaps with respect to the function with
number `α`, and is almost contained in the previous terms but not conversely. -/
private def Step (P q α r y : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ y, m ⊆ k) ∧
  (∀ x ∈ y, ∀ z ∈ y, x ∈ z → ∀ w ∈ ZFSet.omega.{u},
    ZFSet.pair α (ZFSet.pair x w) ∈ q → w ∈ z) ∧
  ∀ β ∈ α, ∀ a ∈ P, ZFSet.pair β a ∈ r →
    (∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ y, m ⊆ k → k ∈ a) ∧
    ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ a, m ⊆ k ∧ k ∉ y

/-- The step is possible at countable stages. -/
private theorem exists_step {q α r : ZFSet.{u}} (hq : q ∈ V)
    (hqf : ∀ x ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∀ w ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair x w) ∈ q → w = v)
    (hαo : ZFSet.IsOrdinal α) (hα : α ∈ V) (hαc : IsCountableIn V α) (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (powersetIn V ZFSet.omega) r)
    (hprev : ∀ β ∈ α, Step (powersetIn V ZFSet.omega) q β (restrict r β) (apply r β)) :
    ∃ y ∈ powersetIn V ZFSet.omega.{u}, Step (powersetIn V ZFSet.omega) q α r y := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  obtain ⟨f, hf, hff, hinj⟩ := hαc
  have hrn := isFunction_of_isFunc hrf
  have hra {β} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
    pair_apply_mem hrn ((dom_eq_of_isFunc hrf).symm ▸ hβ)
  have hrω {β} (hβ : β ∈ α) : apply r β ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hrf hβ)).2
  have hd : ∀ β ∈ α, ∀ γ ∈ β, ∀ᶠ k : ℕ in Filter.atTop,
      zfNat k ∈ apply r β → zfNat k ∈ apply r γ := fun β hβ γ hγ ↦ by
    have hγα := hαo.isTransitive _ hβ hγ
    obtain ⟨⟨m, hm, h⟩, -⟩ := (hprev β hβ).2.2 γ hγ _ (apply_mem_codomain hrf hγα)
      (mem_restrict.mpr ⟨hra hγα, γ, hγ, _, rfl⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [Filter.eventually_ge_atTop m] with k hk hkβ
    exact h _ hkβ (zfNat_subset_iff.mpr hk)
  -- The number `x` belongs to the rows whose numbers are at most `n`.
  let In (n x : ZFSet.{u}) := ∀ β ∈ α, ∀ i ∈ ZFSet.omega.{u}, i ⊆ n → ZFSet.pair β i ∈ f →
    ∀ a ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair β a ∈ r → x ∈ a
  have hIn : Definable2 V In := by unfold In; zfdef
  have hmany (n m : ℕ) : ∃ k, m ≤ k ∧ In (zfNat n) (zfNat k) := by
    obtain ⟨D, hD, h⟩ := exists_below hαo (fun β hβ γ hγ k h h' ↦
      hinj β hβ γ hγ k (ZFSet.pair_mem_prod.mp (hff.1 h)).2 h h') hd (n+1)
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp h
    obtain ⟨k, hk, hkD⟩ : ∃ k, max a m ≤ k ∧ zfNat k ∈ D := by
      rcases hD with rfl | ⟨β, hβ, rfl⟩
      · exact ⟨_, le_rfl, zfNat_mem_omega _⟩
      · obtain ⟨k, hk, hmk⟩ := (hprev β hβ).1 _ (zfNat_mem_omega (max a m))
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hrω hβ hk)
        exact ⟨k, zfNat_subset_iff.mp hmk, hk⟩
    refine ⟨k, by omega, fun β hβ i hi hin hβi b _ hb ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have := ha k (by omega) hkD β hβ i (Nat.lt_succ_of_le (zfNat_subset_iff.mp hin)) hβi
    rwa [apply_eq_of_mem hrn hb] at this
  let R (n x y : ZFSet.{u}) := x ∈ y ∧ In n y ∧
    (∀ w ∈ ZFSet.omega.{u}, ZFSet.pair α (ZFSet.pair x w) ∈ q → w ∈ y) ∧
    ∃ z ∈ ZFSet.omega.{u}, x ∈ z ∧ z ∈ y ∧ In n z
  obtain ⟨s, hs, hsf, -, hstep⟩ := exists_sequence_of_definable hω ZFSet.omega_zero (R := R)
    (by unfold R; zfdef [hIn]) fun n hn x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨v, hv, hvq⟩ := hqf x hx
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
      obtain ⟨z, hz, hzI⟩ := hmany n (x+1)
      obtain ⟨y, hy, hyI⟩ := hmany n (max (z+1) (v+1))
      exact ⟨_, zfNat_mem_omega y, zfNat_mem_iff.mpr (by omega), hyI, fun w hw h ↦
        hvq w hw h ▸ zfNat_mem_iff.mpr (by omega), _, zfNat_mem_omega z,
        zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega), hzI⟩
  choose! t ht using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hsf (zfNat_mem_omega.{u} n))
  have hstep' (n : ℕ) : R (zfNat n) (zfNat (t n)) (zfNat (t (n+1))) := by
    have := hstep _ (zfNat_mem_omega n)
    rwa [ht n, show apply s (insert (zfNat n) (zfNat n)) = zfNat (t (n+1)) from ht (n+1)] at this
  have hmono : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ zfNat_mem_iff.mp (hstep' n).1
  have hran {x} : x ∈ ran s ↔ ∃ n, x = zfNat (t n) := by
    rw [mem_ran]
    constructor
    · rintro ⟨n, hn⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hsf.1 hn)).1
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hsf) hn).symm.trans (ht n)⟩
    · rintro ⟨n, rfl⟩
      exact ⟨zfNat n, ht n ▸ pair_apply_mem (isFunction_of_isFunc hsf)
        ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega n)⟩
  have hInm {n m : ℕ} {x} (h : n ≤ m) (hx : In (zfNat m) x) : In (zfNat n) x :=
    fun β hβ i hi hin ↦ hx β hβ i hi fun _ hz ↦ zfNat_subset_iff.mpr h (hin hz)
  refine ⟨ran s, (mem_powersetIn hω).mpr ⟨ran_mem hs, fun x hx ↦ ?_⟩, fun m hm ↦ ?_,
    fun x hx z hz hxz w hw hwq ↦ ?_, fun β hβ a ha hβa ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := hran.mp hx
    exact zfNat_mem_omega _
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hran.mpr ⟨m, rfl⟩, zfNat_subset_iff.mpr hmono.le_apply⟩
  · obtain ⟨m, rfl⟩ := hran.mp hx
    obtain ⟨n, rfl⟩ := hran.mp hz
    have hmn := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hxz)
    exact zfNat_subset_iff.mpr (hmono.monotone hmn) ((hstep' m).2.2.1 w hw hwq)
  · obtain ⟨i, hi, hβi⟩ : ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair β i ∈ f :=
      ⟨_, apply_mem_codomain hff hβ, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hβ)⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine ⟨⟨_, zfNat_mem_omega (t (i+1)), fun k hk hik ↦ ?_⟩, fun m hm ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := hran.mp hk
      have hn := hmono.le_iff_le.mp (zfNat_subset_iff.mp hik)
      obtain ⟨n, rfl⟩ : ∃ l, n = l + 1 := ⟨n - 1, by omega⟩
      exact (hstep' n).2.1 β hβ _ hi (zfNat_subset_iff.mpr (by omega)) hβi a ha hβa
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨z, hz, hxz, hzy, hzI⟩ := (hstep' (max i m)).2.2.2
      obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
      have h₁ := zfNat_mem_iff.mp hxz
      have h₂ := zfNat_mem_iff.mp hzy
      have h₃ : max i m ≤ t (max i m) := hmono.le_apply
      refine ⟨_, hzI β hβ _ hi (zfNat_subset_iff.mpr (by omega)) hβi a ha hβa,
        zfNat_subset_iff.mpr (by omega), fun h ↦ ?_⟩
      obtain ⟨n, hn⟩ := hran.mp h
      obtain rfl := zfNat_injective hn
      have h₁ := hmono.lt_iff_lt.mp h₁
      have h₂ := hmono.lt_iff_lt.mp h₂
      omega

/-- There is a code for pairs. -/
theorem exists_isCode : ∃ e ∈ V, IsCode e := by
  have hω := omega_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have hB := rndBinSeqs_mem (M := V)
  let R (k z : ZFSet.{u}) := ∃ b ∈ zfNat.{u} 2, ∃ s ∈ rndBinSeqs.{u}, z = ZFSet.pair b s ∧
    ∀ j ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ s ↔ j ∈ insert k k ∧ c = b
  have hR : Definable2 V R := by unfold R; zfdef
  let e := ZFSet.pairSep R ZFSet.omega (ZFSet.prod (zfNat.{u} 2) rndBinSeqs.{u})
  have hei {k b s} : ZFSet.pair k (ZFSet.pair b s) ∈ e ↔ k ∈ ZFSet.omega ∧ b ∈ zfNat.{u} 2 ∧
      s ∈ rndBinSeqs.{u} ∧ ∀ j ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
        ZFSet.pair j c ∈ s ↔ j ∈ insert k k ∧ c = b := by
    constructor
    · intro h
      obtain ⟨_, hk, _, -, he, b', hb, s', hs, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact ⟨hk, hb, hs, h⟩
    · rintro ⟨hk, hb, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨k, hk, _, ZFSet.pair_mem_prod.mpr ⟨hb, hs⟩, rfl,
        b, hb, s, hs, rfl, h⟩
  have hsub {s} (hs : s ∈ rndBinSeqs.{u}) {z} (hz : z ∈ s) :
      ∃ j ∈ ZFSet.omega.{u}, ∃ c ∈ zfNat.{u} 2, z = ZFSet.pair j c := by
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨j, hj, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ⟨j, isOrdinal_omega.isTransitive _ hn hj, c, hc, rfl⟩
  refine ⟨e, pairSep_mem hR hω (prod_mem h2 hB), fun k hk b hb ↦ ?_,
    fun k _ b hb l _ c _ s hs h h' ↦ ?_⟩
  · have hk' : insert k k ∈ ZFSet.omega := ZFSet.omega_succ hk
    have hs : ZFSet.prod (insert k k) {b} ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr ⟨_, hk', fun z hz ↦ ?_, fun j hj ↦ ⟨b, ZFSet.pair_mem_prod.mpr
        ⟨hj, ZFSet.mem_singleton.mpr rfl⟩, fun c hc ↦
          ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hc).2⟩⟩
      obtain ⟨j, hj, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_singleton.mp hc ▸ hb⟩
    have h : ∀ j ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
        ZFSet.pair j c ∈ ZFSet.prod (insert k k) {b} ↔ j ∈ insert k k ∧ c = b := fun j _ c _ ↦
      ZFSet.pair_mem_prod.trans (and_congr_right fun _ ↦ ZFSet.mem_singleton)
    refine ⟨_, hs, hei.mpr ⟨hk, hb, hs, h⟩, fun t ht hte ↦ ZFSet.ext fun z ↦ ?_⟩
    have ht' := (hei.mp hte).2.2.2
    constructor
    · intro hz
      obtain ⟨j, hj, c, hc, rfl⟩ := hsub ht hz
      exact (h j hj c hc).mpr ((ht' j hj c hc).mp hz)
    · intro hz
      obtain ⟨j, hj, c, hc, rfl⟩ := hsub hs hz
      exact (ht' j hj c hc).mpr ((h j hj c hc).mp hz)
  · obtain ⟨hk, -, -, h⟩ := hei.mp h
    obtain ⟨hl, -, -, h'⟩ := hei.mp h'
    have h₁ := (h' k hk b hb).mp ((h k hk b hb).mpr ⟨ZFSet.mem_insert _ _, rfl⟩)
    have h₂ := (h l hl b hb).mp ((h' l hl b hb).mpr ⟨ZFSet.mem_insert _ _, h₁.2⟩)
    refine ⟨?_, h₁.2⟩
    rcases ZFSet.mem_insert_iff.mp h₁.1 with h | h₃
    · exact h
    · rcases ZFSet.mem_insert_iff.mp h₂.1 with h | h₄
      · exact h.symm
      · exact (ZFSet.mem_asymm h₃ h₄).elim

/-- **Under CH there is a tower with arbitrarily large gaps.** -/
theorem exists_isTower (hCH : CHIn V) : ∃ B ∈ V, ∃ A ∈ V, IsTower V (aleph1In V) B A := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hF := omegaFunsIn_mem (M := V)
  have hid : ZFSet.prod ZFSet.omega.{u} {∅} ∈ omegaFunsIn V := by
    refine mem_omegaFunsIn.mpr ⟨prod_mem hω (singleton_mem (empty_mem V)), fun z hz ↦ ?_,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hF h1 hid
    (hasInjectionIn_trans hF hP h1 (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hCH)
  let q := ZFSet.pairSep (fun α z ↦ ∃ g ∈ omegaFunsIn V, ZFSet.pair α g ∈ φ ∧ z ∈ g)
    (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hq : q ∈ V := pairSep_mem (by zfdef) h1 (prod_mem hω hω)
  have hqi {α x w} : ZFSet.pair α (ZFSet.pair x w) ∈ q ↔ α ∈ aleph1In V ∧
      ZFSet.pair x w ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧
        ∃ g ∈ omegaFunsIn V, ZFSet.pair α g ∈ φ ∧ ZFSet.pair x w ∈ g := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hφn := isFunction_of_isFunc hφf
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step h1 ho hP
    ((mem_powersetIn hω).mpr ⟨hω, fun _ h ↦ h⟩) (Step := Step (powersetIn V ZFSet.omega) q)
    (by unfold Step; zfdef) fun α hα r hr hrf hprev ↦ exists_step hq (fun x hx ↦ by
      have hg := (mem_omegaFunsIn.mp (apply_mem_codomain hφf hα)).2
      refine ⟨_, apply_mem_codomain hg hx, fun w _ hw ↦ ?_⟩
      obtain ⟨-, -, g, -, hαg, hxw⟩ := hqi.mp hw
      rw [apply_eq_of_mem hφn hαg]
      rw [apply_eq_of_mem hφn hαg] at hg
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) hxw).symm)
      (ho.mem hα) (trans h1 hα) (isCountableIn_of_mem_aleph1In hα) hr hrf hprev
  obtain ⟨hTV, hTf⟩ := (mem_funsIn h1 hP).mp hT
  have hTn := isFunction_of_isFunc hTf
  have hTa {i} (hi : i ∈ aleph1In V) : ZFSet.pair i (apply T i) ∈ T :=
    pair_apply_mem hTn ((dom_eq_of_isFunc hTf).symm ▸ hi)
  let B := ZFSet.pairSep (fun i k ↦ ∃ a ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair i a ∈ T ∧ k ∈ a)
    (aleph1In V) ZFSet.omega
  have hB : B ∈ V := pairSep_mem (by zfdef) h1 hω
  have hBi {i k} (hi : i ∈ aleph1In V) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair i k ∈ B ↔ k ∈ apply T i := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, a, -, ha, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hTn ha).symm ▸ h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, hk, rfl, _, apply_mem_codomain hTf hi,
        hTa hi, h⟩
  let A := ZFSet.pairSep (fun i k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair (insert i i) k ∉ B)
    (aleph1In V) ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef) h1 hω
  have hAi {i k} (h : ZFSet.pair i k ∈ A) : i ∈ aleph1In V ∧ k ∈ ZFSet.omega ∧
      ZFSet.pair i k ∈ B ∧ ZFSet.pair (insert i i) k ∉ B := by
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  have hsucc {i} (hi : i ∈ aleph1In V) : insert i i ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 i hi
  have hω' {i} (hi : i ∈ aleph1In V) : apply T i ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hTf hi)).2
  have hprev {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) := (hstep i hi).2.2 j hj _
    (apply_mem_codomain hTf (ho.isTransitive _ hi hj))
    (mem_restrict.mpr ⟨hTa (ho.isTransitive _ hi hj), j, hj, _, rfl⟩)
  have hdec : ∀ i ∈ aleph1In V, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B := by
    intro i hi j hj
    obtain ⟨⟨m, hm, h⟩, -⟩ := hprev hi hj
    exact ⟨m, hm, fun k hk hmk hkB ↦ (hBi (ho.isTransitive _ hi hj) hk).mpr
      (h k ((hBi hi hk).mp hkB) hmk)⟩
  refine ⟨B, hB, A, hA, hdec, fun i hi ↦ ⟨∅, ZFSet.omega_zero, fun k _ _ h ↦ (hAi h).2.2.1⟩,
    fun i hi j hj ↦ ?_, fun i hi m hm ↦ ?_, fun g hg hgf ↦ ?_⟩
  · have hj1 := ho.isTransitive _ hi hj
    rcases (ho.mem (hsucc hj1)).mem_trichotomous (ho.mem hi) with h | h | h
    · obtain ⟨m, hm, h⟩ := hdec i hi _ h
      exact ⟨m, hm, fun k hk hmk hkA hkB ↦ (hAi hkA).2.2.2 (h k hk hmk hkB)⟩
    · exact ⟨∅, ZFSet.omega_zero, fun k _ _ hkA ↦ h ▸ (hAi hkA).2.2.2⟩
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact (ZFSet.mem_irrefl _ hj).elim
      · exact (ZFSet.mem_asymm hj h).elim
  · obtain ⟨k, hk, hmk, hkn⟩ := (hprev (hsucc hi) (ZFSet.mem_insert i i)).2 m hm
    have hkω := hω' hi hk
    exact ⟨k, hkω, hmk, ZFSet.mem_pairSep.mpr ⟨i, hi, k, hkω, rfl, (hBi hi hkω).mpr hk,
      fun h ↦ hkn ((hBi (hsucc hi) hkω).mp h)⟩⟩
  · have hgF : g ∈ omegaFunsIn V := mem_omegaFunsIn.mpr ⟨hg, hgf⟩
    obtain ⟨i, hi, hig⟩ := hφs g hgF
    refine ⟨i, hi, ∅, ZFSet.omega_zero, fun x hx _ hxB y hy hyB hxy z hz hxz ↦ ?_⟩
    exact (hstep i hi).2.1 x ((hBi hi hx).mp hxB) y ((hBi hi hy).mp hyB) hxy z hz
      (hqi.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, g, hgF, hig, hxz⟩)

/-- Under CH there are data for the coding forcing. -/
theorem exists_setting (hCH : CHIn V) : ∃ B A e, Setting V B A e ∅ := by
  obtain ⟨B, hB, A, hA, h⟩ := exists_isTower hCH
  obtain ⟨e, he, he'⟩ := exists_isCode (V := V)
  exact ⟨B, A, e, hB, hA, he, empty_mem V, he', h⟩

end TopologyByExample.Forcing.BoundedQSet
