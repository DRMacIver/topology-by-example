/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.MillerModels.EventuallyDifferent
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.FSRandom.Real
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import all TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.RandomGuess.Weight

/-!
# Eventually different functions refute Miller approximation

If `𝔠 = ℵ₂` in a transitive model and for any `ℵ₁` functions there is an eventually different one
below a fixed function, then Miller approximation fails in the model. This is the internal form of
`SelectionPrinciples.not_millerApproximation_of_eventuallyDifferent`, with the same proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight Filter
open RandomGuess (primrec_two_pow)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The points of a set with images below an ordinal less than `ω₂` are at most `ℵ₁` many. -/
private theorem hasInjectionIn_below {X e δ : ZFSet.{u}} (hX : X ∈ M) (he : e ∈ M)
    (hei : IsInjection X (aleph2In M) e) (hδ : δ ∈ aleph2In M) :
    HasInjectionIn M (ZFSet.sep (fun x ↦ ∃ ξ ∈ insert δ δ, ZFSet.pair x ξ ∈ e) X)
      (aleph1In M) := by
  have hs := succ_mem_aleph2In hδ
  have hsM := trans aleph2In_mem hs
  have hY : ZFSet.sep (fun x ↦ ∃ ξ ∈ insert δ δ, ZFSet.pair x ξ ∈ e) X ∈ M :=
    sep_mem_of_definable (by zfdef) hX
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable
    (P := fun x ξ ↦ ZFSet.pair x ξ ∈ e) hY hsM (by zfdef) fun x hx ↦ (ZFSet.mem_sep.mp hx).2
  refine hasInjectionIn_trans hY hsM aleph1In_mem ⟨f, hf, hff, fun x hx y hy z _ h1 h2 ↦ ?_⟩
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hs)
  have h3 := apply_eq_of_mem (isFunction_of_isFunc hff) h1
  have h4 := apply_eq_of_mem (isFunction_of_isFunc hff) h2
  have h5 := h3 ▸ hfs x hx
  exact hei.2 x (ZFSet.sep_subset hx) y (ZFSet.sep_subset hy) z
    (ZFSet.pair_mem_prod.mp (hei.1.1 h5)).2 h5 (h4 ▸ hfs y hy)

/-- The functions which are constant for some time and then equal to `n ↦ pair n (2 ^ (n + 2))`. -/
private def tail (p n : ℕ) : ℕ :=
  if n < p.unpair.1 then p.unpair.2 else Nat.pair n (2 ^ (n + 2))

private theorem exists_tails : ∃ Γ ∈ M, Γ ⊆ omegaFunsIn M ∧ HasInjectionIn M Γ (aleph1In M) ∧
    ∀ p : ℕ, ∃ b ∈ Γ, ∀ n : ℕ, apply b (zfNat n) = zfNat (tail p n) := by
  have hω := omega_mem (M := M)
  have hΩ := omegaFunsIn_mem (M := M)
  have h𝒩 := arithClosed_reals (V := M)
  have h1M := aleph1In_mem (M := M)
  have hpow : Primrec fun n : ℕ ↦ 2 ^ n := primrec_two_pow
  obtain ⟨T, hT, hTg⟩ := MeasuredQSet.exists_rel (M := M) (R := fun p n v ↦ tail p n = v) (by
    have h1 : Primrec fun p : ℕ × ℕ × ℕ ↦ tail p.1 p.2.1 := by
      refine Primrec.ite (Primrec.nat_lt.comp (Primrec.fst.comp .snd)
        (Primrec.fst.comp (Primrec.unpair.comp .fst)))
        (Primrec.snd.comp (Primrec.unpair.comp .fst))
        (Primrec₂.natPair.comp (Primrec.fst.comp .snd)
          (hpow.comp (Primrec.nat_add.comp (Primrec.fst.comp .snd) (.const 2))))
    exact Ar.eq h𝒩 h1 (Primrec.snd.comp .snd))
  let Γ := ZFSet.sep (fun b ↦ ∃ p ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega,
    (ZFSet.pair n v ∈ b ↔ ZFSet.pair p (ZFSet.pair n v) ∈ T)) (omegaFunsIn M)
  have hΓ : Γ ∈ M := sep_mem_of_definable (by zfdef) hΩ
  have hΓ1 : HasInjectionIn M Γ (aleph1In M) := by
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable
      (P := fun b p ↦ ∀ n ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega,
        (ZFSet.pair n v ∈ b ↔ ZFSet.pair p (ZFSet.pair n v) ∈ T)) hΓ hω (by zfdef)
      fun b hb ↦ (ZFSet.mem_sep.mp hb).2
    refine hasInjectionIn_trans hΓ hω h1M ⟨f, hf, hff, fun x hx y hy z _ h1 h2 ↦ ?_⟩
      (hasInjectionIn_of_subset hω omega_subset_aleph1In)
    have h3 := apply_eq_of_mem (isFunction_of_isFunc hff) h1
    have h4 := apply_eq_of_mem (isFunction_of_isFunc hff) h2
    have h5 := h3 ▸ hfs x hx
    have h6 := h4 ▸ hfs y hy
    have hxf := (mem_omegaFunsIn.mp (ZFSet.sep_subset hx)).2.1
    have hyf := (mem_omegaFunsIn.mp (ZFSet.sep_subset hy)).2.1
    ext w
    constructor
    · intro hw
      obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hxf hw)
      exact (h6 n hn v hv).mpr ((h5 n hn v hv).mp hw)
    · intro hw
      obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hyf hw)
      exact (h5 n hn v hv).mpr ((h6 n hn v hv).mp hw)
  refine ⟨Γ, hΓ, ZFSet.sep_subset, hΓ1, fun p ↦ ?_⟩
  have hpM := trans hω (zfNat_mem_omega p)
  let b := ZFSet.sep (fun z ↦ ZFSet.pair (zfNat p) z ∈ T) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hb : b ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hω hω)
  have hbm (n v : ℕ) : ZFSet.pair (zfNat n) (zfNat v) ∈ b ↔ tail p n = v := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, zfNat_mem_omega v⟩), hTg]
  have hbf : ZFSet.IsFunc ZFSet.omega ZFSet.omega b := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, (hbm n _).mpr rfl, fun v hv ↦ ?_⟩
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hv)).2
    rw [(hbm n v).mp hv]
  refine ⟨b, ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hb, hbf⟩, _, zfNat_mem_omega p,
    fun n hn v hv ↦ ?_⟩, fun n ↦ apply_eq_of_mem (isFunction_of_isFunc hbf) ((hbm n _).mpr rfl)⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩)]

/-- **If `𝔠 = ℵ₂` and there are functions eventually different from `ℵ₁` given ones, Miller
approximation fails.** -/
theorem EventuallyDifferentIn.not_millerApproximationIn (h : EventuallyDifferentIn M)
    (hc : ContinuumEqAleph2In M) : ¬ MillerApproximationIn M := by
  intro hA
  have hω := omega_mem (M := M)
  have hPω := powersetIn_mem hω
  have hΩ := omegaFunsIn_mem (M := M)
  have h𝒩 := arithClosed_reals (V := M)
  have h1M := aleph1In_mem (M := M)
  have h2M := aleph2In_mem (M := M)
  let A := funsIn M ZFSet.omega (powersetIn M ZFSet.omega)
  have hAM : A ∈ M := funsIn_mem hω hPω
  obtain ⟨e, he, hei⟩ : HasInjectionIn M A (aleph2In M) :=
    hasInjectionIn_trans hAM (powersetIn_mem (prod_mem hω hω)) h2M
      hasInjectionIn_funsIn_omega_powerset_omega
      (hasInjectionIn_trans (powersetIn_mem (prod_mem hω hω)) hPω h2M
        (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hω hω) hω
          hasInjectionIn_omega_prod_omega) hc.2)
  obtain ⟨d, hd, hdi⟩ : HasInjectionIn M (omegaFunsIn M) (aleph2In M) :=
    hasInjectionIn_trans hΩ (powersetIn_mem (prod_mem hω hω)) h2M
      (hasInjectionIn_of_subset hΩ ZFSet.sep_subset)
      (hasInjectionIn_trans (powersetIn_mem (prod_mem hω hω)) hPω h2M
        (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hω hω) hω
          hasInjectionIn_omega_prod_omega) hc.2)
  obtain ⟨Γ, hΓ, hΓΩ, hΓ1, hgΓ⟩ := exists_tails (M := M)
  -- The family assigned to a sequence.
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun a c ↦ ∀ b ∈ omegaFunsIn M, (b ∈ c ↔ b ∈ Γ ∨ ∃ α ∈ aleph2In M, ∃ δ ∈ aleph2In M,
      ZFSet.pair a α ∈ e ∧ ZFSet.pair b δ ∈ d ∧ (δ ∈ α ∨ δ = α))) hAM (powersetIn_mem hΩ)
    (by zfdef) fun a ha ↦ by
      have h1 := pair_apply_mem (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ ha)
      have haM := trans hAM ha
      refine ⟨_, (mem_powersetIn hΩ).mpr ⟨sep_mem_of_definable (P := fun b ↦ b ∈ Γ ∨
        ∃ α ∈ aleph2In M, ∃ δ ∈ aleph2In M, ZFSet.pair a α ∈ e ∧ ZFSet.pair b δ ∈ d ∧
          (δ ∈ α ∨ δ = α)) (by zfdef) hΩ, ZFSet.sep_subset⟩, fun b hb ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hb]
  have hFm {a : ZFSet.{u}} (ha : a ∈ A) {b : ZFSet.{u}} (hb : b ∈ omegaFunsIn M) :
      b ∈ apply F a ↔ b ∈ Γ ∨ apply d b ∈ insert (apply e a) (apply e a) := by
    rw [hFs a ha b hb, ZFSet.mem_insert_iff]
    refine or_congr_right ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨α, -, δ, -, h1, h2, h3⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hei.1) h1,
        apply_eq_of_mem (isFunction_of_isFunc hdi.1) h2]
      exact h3.symm
    · exact ⟨_, apply_mem_codomain hei.1 ha, _, apply_mem_codomain hdi.1 hb,
        pair_apply_mem (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hdi.1) ((dom_eq_of_isFunc hdi.1).symm ▸ hb), h.symm⟩
  obtain ⟨c, hcΩ, hcF⟩ := hA F hF hFf fun a ha ↦ by
    have hα := apply_mem_codomain hei.1 ha
    have hsM := trans h2M (succ_mem_aleph2In hα)
    have hY : ZFSet.sep (fun x ↦ ∃ ξ ∈ insert (apply e a) (apply e a), ZFSet.pair x ξ ∈ d)
      (omegaFunsIn M) ∈ M := sep_mem_of_definable (by zfdef) hΩ
    refine hasInjectionIn_trans (trans (powersetIn_mem hΩ) (apply_mem_codomain hFf ha))
      (union_mem hΓ hY) h1M (hasInjectionIn_of_subset (trans (powersetIn_mem hΩ)
        (apply_mem_codomain hFf ha)) fun b hb ↦ ?_)
      (hasInjectionIn_union_aleph1 hΓ hY hΓ1 (hasInjectionIn_below hΩ hd hdi hα))
    have hbΩ := ((mem_powersetIn hΩ).mp (apply_mem_codomain hFf ha)).2 hb
    refine ZFSet.mem_union.mpr (((hFm ha hbΩ).mp hb).imp_right fun h ↦ ZFSet.mem_sep.mpr
      ⟨hbΩ, _, h, pair_apply_mem (isFunction_of_isFunc hdi.1)
        ((dom_eq_of_isFunc hdi.1).symm ▸ hbΩ)⟩)
  have hδ := apply_mem_codomain hdi.1 hcΩ
  have hcf := (mem_omegaFunsIn.mp hcΩ).2
  -- The set of the least selected numbers of a sequence of sets.
  obtain ⟨O, hO, hOi⟩ := MeasuredQSet.exists_rel (M := M) (R := fun q q' _ ↦
    q'.unpair.1 = q.unpair.1 ∧ q' < q) (by arith h𝒩 [Primrec.unpair])
  obtain ⟨L, hL, hLi⟩ := MeasuredQSet.exists_rel (M := M) (R := fun q n _ ↦ q.unpair.1 = n)
    (by arith h𝒩 [Primrec.unpair])
  obtain ⟨s, hs, hsf, hss⟩ := exists_selector_of_definable
    (P := fun a S ↦ ∀ q ∈ ZFSet.omega, (q ∈ S ↔ ∃ n ∈ ZFSet.omega,
      ∃ x ∈ powersetIn M ZFSet.omega, ZFSet.pair n x ∈ a ∧ ZFSet.pair q (ZFSet.pair n n) ∈ L ∧
        q ∈ x ∧ ∀ q' ∈ x, ZFSet.pair q (ZFSet.pair q' q') ∉ O)) hAM hPω (by zfdef) fun a ha ↦ by
      have haM := trans hAM ha
      refine ⟨_, (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (P := fun q ↦ ∃ n ∈ ZFSet.omega,
        ∃ x ∈ powersetIn M ZFSet.omega, ZFSet.pair n x ∈ a ∧ ZFSet.pair q (ZFSet.pair n n) ∈ L ∧
          q ∈ x ∧ ∀ q' ∈ x, ZFSet.pair q (ZFSet.pair q' q') ∉ O) (by zfdef) hω,
        ZFSet.sep_subset⟩, fun q hq ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hq]
  have hsm {a : ZFSet.{u}} (ha : a ∈ A) (q : ℕ) : zfNat q ∈ apply s a ↔
      zfNat q ∈ apply a (zfNat q.unpair.1) ∧ ∀ q' < q, q'.unpair.1 = q.unpair.1 →
        zfNat q' ∉ apply a (zfNat q.unpair.1) := by
    have haf := ((mem_funsIn hω hPω).mp ha).2
    rw [hss a ha _ (zfNat_mem_omega q)]
    constructor
    · rintro ⟨n, hn, x, hx, hnx, hqn, hqx, hq⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (hLi _ _ _).mp hqn
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc haf) hnx
      exact ⟨hqx, fun q' hq' h1 h2 ↦ hq _ h2 ((hOi _ _ _).mpr ⟨h1, hq'⟩)⟩
    · rintro ⟨h1, h2⟩
      have h3 := apply_mem_codomain haf (zfNat_mem_omega q.unpair.1)
      refine ⟨_, zfNat_mem_omega q.unpair.1, _, h3,
        pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸
          zfNat_mem_omega q.unpair.1), (hLi _ _ _).mpr rfl, h1, fun q' hq' h4 ↦ ?_⟩
      obtain ⟨q', rfl⟩ := mem_omega_iff.mp (((mem_powersetIn hω).mp h3).2 hq')
      obtain ⟨h5, h6⟩ := (hOi _ _ _).mp h4
      exact h2 q' h6 h5 hq'
  have hsel {a : ZFSet.{u}} (ha : a ∈ A) : Selects {q | zfNat q ∈ apply s a} := by
    intro n v _ w _ hv hw
    have h1 := (hsm ha _).mp hv
    have h2 := (hsm ha _).mp hw
    simp only [Nat.unpair_pair] at h1 h2
    rcases lt_trichotomy v w with h | h | h
    · exact (h2.2 _ (Nat.pair_lt_pair_right n h) (by simp) h1.1).elim
    · exact h
    · exact (h1.2 _ (Nat.pair_lt_pair_right n h) (by simp) h2.1).elim
  -- The sets which come from the sequences listed up to `c`.
  have hsM := trans h2M (succ_mem_aleph2In hδ)
  let Y := ZFSet.sep (fun x ↦ ∃ ξ ∈ insert (apply d c) (apply d c), ZFSet.pair x ξ ∈ e) A
  have hY : Y ∈ M := sep_mem_of_definable (by zfdef) hAM
  have hr : restrict s Y ∈ M := restrict_mem hs hY
  have hrf : ZFSet.IsFunc Y (powersetIn M ZFSet.omega) (restrict s Y) := by
    refine ⟨fun w hw ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨hw, x, hx, y, rfl⟩ := mem_restrict.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hsf.1 hw)).2⟩
    · obtain ⟨y, hy, h⟩ := hsf.2 x (ZFSet.sep_subset hx)
      exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩, fun y' hy' ↦ h y' (mem_restrict.mp hy').1⟩
  obtain ⟨z, hz, hzl, hzS⟩ := h (ran (restrict s Y)) (ran_mem hr) (fun S hS ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hS
      exact (ZFSet.pair_mem_prod.mp (hrf.1 ha)).2)
    (hasInjectionIn_trans (ran_mem hr) hY h1M (hasInjectionIn_ran_of_func hY hr hrf)
      (hasInjectionIn_below hAM he hei hδ))
  have hX : Ar (reals M) fun q : ℕ ↦ z q.unpair.1 = q.unpair.2 := MeasuredQSet.ar_mem hz
  obtain ⟨a, ha, haF⟩ := hcF (natSet {q | z q.unpair.1 = q.unpair.2})
    ((mem_powersetIn hω).mpr ⟨hz, natSet_subset _⟩)
  have hα := apply_mem_codomain hei.1 ha
  have key : apply d c ∈ insert (apply e a) (apply e a) ∨
      apply e a ∈ insert (apply d c) (apply d c) := by
    rcases (isOrdinal_aleph2In.mem hδ).mem_trichotomous (isOrdinal_aleph2In.mem hα) with
      h1 | h1 | h1
    · exact .inl (ZFSet.mem_insert_of_mem _ h1)
    · exact .inl (h1 ▸ ZFSet.mem_insert _ _)
    · exact .inr (ZFSet.mem_insert_of_mem _ h1)
  rcases key with h1 | h1
  · obtain ⟨n, -, hn, -⟩ := haF c ((hFm ha hcΩ).mpr (.inr h1))
    exact ZFSet.mem_irrefl _ hn
  · have hae := pair_apply_mem (isFunction_of_isFunc hei.1)
      ((dom_eq_of_isFunc hei.1).symm ▸ (show a ∈ A from ha))
    have haY : a ∈ Y := ZFSet.mem_sep.mpr ⟨ha, _, h1, hae⟩
    have has : ZFSet.pair a (apply s a) ∈ restrict s Y := mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ ha),
        a, haY, _, rfl⟩
    have hsω : natSet {q | zfNat q ∈ apply s a} = apply s a :=
      natSet_setOf_mem ((mem_powersetIn hω).mp (apply_mem_codomain hsf ha)).2
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (hzS {q | zfNat q ∈ apply s a} (hsω.symm ▸ mem_ran.mpr ⟨a, has⟩) (hsel ha))
    have hcn (n : ℕ) : ∃ m : ℕ, apply c (zfNat n) = zfNat m :=
      mem_omega_iff.mp (apply_mem_codomain hcf (zfNat_mem_omega n))
    choose m hm using hcn
    obtain ⟨B, hB⟩ := ((Set.finite_Iio N).image m).bddAbove
    obtain ⟨b, hb, hbg⟩ := hgΓ (Nat.pair N B)
    obtain ⟨n, hn, h2, h3⟩ := haF b ((hFm ha (hΓΩ hb)).mpr (.inl hb))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hbg, hm, zfNat_mem_iff] at h2
    rw [hbg] at h3
    by_cases hnN : n < N
    · simp only [tail, Nat.unpair_pair, hnN, ite_true] at h2
      exact (hB ⟨n, hnN, rfl⟩).not_gt h2
    · simp only [tail, Nat.unpair_pair, hnN, ite_false] at h3
      have hmem {k : ℕ} (hk : k < 2 ^ (n + 2)) :
          zfNat (Nat.pair n k) ∈ apply a (zfNat n) ↔ k = z n := by
        rw [← h3 _ (zfNat_mem_iff.mpr (Nat.pair_lt_pair_right n hk)), zfNat_mem_natSet,
          Set.mem_ofPred_eq, Nat.unpair_pair]
        exact eq_comm
      refine hN n (not_lt.mp hnN) ((hsm ha _).mpr ?_)
      rw [Nat.unpair_pair]
      refine ⟨(hmem (hzl n)).mpr rfl, fun q hq hqn hqa ↦ ?_⟩
      change q.unpair.1 = n at hqn
      rw [← Nat.pair_unpair q, hqn] at hq hqa
      have h4 : q.unpair.2 < z n := by
        by_contra! h5
        rcases h5.eq_or_lt with h5 | h5
        · exact hq.ne (h5 ▸ rfl)
        · exact (hq.trans (Nat.pair_lt_pair_right n h5)).false
      exact h4.ne ((hmem (h4.trans (hzl n))).mp hqa)

end TopologyByExample.Forcing
