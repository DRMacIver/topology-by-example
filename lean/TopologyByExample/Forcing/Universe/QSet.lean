/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.Proper.LaverDecision
import all TopologyByExample.Forcing.Layer010
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Interval.Finset.Nat

/-!
# Uncountable `Q`-sets when the tower number is large

Let `𝔱 > ℵ₁` in a transitive model.

* `exists_pseudoIntersection_of_not_towerNumberEqAleph1In`: a family of `ℵ₁` infinite subsets of
  `ω` directed downwards under inclusion has an infinite pseudo-intersection. This is Rothberger's
  argument. Otherwise build a tower of length `ω₁` whose terms meet every set of the family in an
  infinite set. As `𝔟 > ℵ₁`, there is a function bounding, for all sets of the family at once,
  the first points of the finite intersections of a countable part of the tower. It gives the
  next term.
* `isQSetIn_of_not_towerNumberEqAleph1In`: every set `X` of at most `ℵ₁` points of Cantor space is
  a `Q`-set. For `A ⊆ X` and `x ∈ X` consider the codes of the clopen sets `C` such that
  `x ∈ C ↔ x ∈ A`. Finitely many of these sets of codes have an infinite intersection. If `S` is a
  pseudo-intersection, then `x ∈ A` if and only if `x` belongs to all but finitely many of the
  clopen sets coded in `S`, which is an `F_σ` condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel
open scoped Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {X Y a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R X Y ↔ a ∈ X ∧ b ∈ Y ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  refine ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

private theorem pair_apply {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-! ### Rothberger's argument -/

section Rothberger

variable {I Z : ZFSet.{u}}

/-- The set `A` meets every row of `Z` with index in `I` in an infinite set. -/
private def Positive (I Z A : ZFSet.{u}) : Prop :=
  ∀ J ∈ I, ∀ N ∈ ZFSet.omega, ∃ k ∈ A, N ∈ k ∧ ZFSet.pair J k ∈ Z

private theorem Positive.infinite {A : ZFSet.{u}} (hne : ∃ J, J ∈ I) (hA : A ⊆ ZFSet.omega)
    (h : Positive I Z A) : IsInfiniteSubOmega A :=
  let ⟨J, hJ⟩ := hne
  ⟨hA, fun N hN ↦ let ⟨k, hk, hNk, _⟩ := h J hJ N hN; ⟨k, hk, hNk⟩⟩

private theorem Positive.mono_almost {A B : ZFSet.{u}} (hA : A ⊆ ZFSet.omega)
    (h : Positive I Z A) (hAB : AlmostSubset A B) : Positive I Z B := by
  intro J hJ N hN
  obtain ⟨a, ha, ha'⟩ := hAB
  obtain ⟨c, hc, hd⟩ := omega_max ha hN
  obtain ⟨k, hk, hck, hZ⟩ := h J hJ c hc
  obtain ⟨hak, hNk⟩ := hd _ (hA hk) hck
  exact ⟨k, ha' k hk hak, hNk, hZ⟩

/-- The point `x` belongs to the terms of `r` with indices `g(0), …, g(n)`. -/
private def InFirst (B α g r n x : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, k ⊆ n → ∀ β ∈ α, ZFSet.pair k β ∈ g → ∀ a ∈ B, ZFSet.pair β a ∈ r → x ∈ a

/-- If `𝔟 > ℵ₁`, a countable almost decreasing sequence of positive sets has a positive
pseudo-intersection. -/
private theorem exists_positive_below (hb : ¬ BoundingNumberEqAleph1In M) (hI : I ∈ M)
    (hIc : HasInjectionIn M I (aleph1In M)) (hZ : Z ∈ M)
    (hω : Positive I Z ZFSet.omega) {α r : ZFSet.{u}} (hα : α ∈ aleph1In M) (hr : r ∈ M)
    (hrf : ZFSet.IsFunc α (powersetIn M ZFSet.omega) r)
    (hp : ∀ β ∈ α, Positive I Z (apply r β))
    (hd : ∀ β ∈ α, ∀ γ ∈ β, AlmostSubset (apply r β) (apply r γ)) :
    ∃ A ∈ powersetIn M ZFSet.omega, Positive I Z A ∧ ∀ β ∈ α, AlmostSubset A (apply r β) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : powersetIn M ZFSet.omega.{u} ∈ M := powersetIn_mem hW
  have hαM : α ∈ M := trans aleph1In_mem hα
  have hαo : ZFSet.IsOrdinal α := isOrdinal_aleph1In.mem hα
  have hsub (β : ZFSet.{u}) (hβ : β ∈ α) : apply r β ⊆ ZFSet.omega :=
    ((mem_powersetIn hW).mp (apply_mem_codomain hrf hβ)).2
  rcases (isCountableIn_iff_empty_or_surj hαM).mp (isCountableIn_of_mem_aleph1In hα) with
    rfl | ⟨g, hg, hgf, hgs⟩
  · exact ⟨_, (mem_powersetIn hW).mpr ⟨hW, fun _ h ↦ h⟩, hω,
      fun β hβ ↦ (ZFSet.notMem_empty β hβ).elim⟩
  let D := ZFSet.pairSep (InFirst (powersetIn M ZFSet.omega) α g r) ZFSet.omega ZFSet.omega
  have hD : D ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ k ∈ ρ 2, k ⊆ ρ 0 → ∀ β ∈ ρ 3,
        ZFSet.pair k β ∈ ρ 4 → ∀ a ∈ ρ 5, ZFSet.pair β a ∈ ρ 6 → ρ 1 ∈ a) :=
      PureDelta0.ball 2 ((PureDelta0.subset 0 1).imp (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.ball 7
          ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 4 0))))))
    exact pairSep_mem ((h.toDefinable2 (M := M) [ZFSet.omega, α, g, powersetIn M ZFSet.omega, r]
      (by simp [hW, hαM, hg, hB, hr])).of_iff fun _ _ ↦ Iff.rfl) hW hW
  have hDm {n x : ZFSet.{u}} (h : ZFSet.pair n x ∈ D) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega)
      (hkn : k ⊆ n) : x ∈ apply r (apply g k) :=
    (pair_mem_pairSep.mp h).2.2 k hk hkn _ (apply_mem_codomain hgf hk) (pair_apply hgf hk) _
      (apply_mem_codomain hrf (apply_mem_codomain hgf hk))
      (pair_apply hrf (apply_mem_codomain hgf hk))
  -- Some term of the sequence is almost contained in each finite intersection.
  have hfirst (n : ℕ) : ∃ β ∈ α, ∃ N ∈ ZFSet.omega, ∀ x ∈ apply r β, N ∈ x →
      ∀ k ≤ n, x ∈ apply r (apply g (zfNat k)) := by
    induction n with
    | zero =>
      refine ⟨_, apply_mem_codomain hgf (zfNat_mem_omega 0), _, ZFSet.omega_zero,
        fun x hx _ k hk ↦ ?_⟩
      obtain rfl := Nat.le_zero.mp hk
      exact hx
    | succ n ih =>
      obtain ⟨β, hβ, N, hN, h⟩ := ih
      let γ := apply g (zfNat (n + 1))
      have hγ : γ ∈ α := apply_mem_codomain hgf (zfNat_mem_omega _)
      have key : ∃ δ ∈ α, AlmostSubset (apply r δ) (apply r β) ∧
          AlmostSubset (apply r δ) (apply r γ) := by
        rcases (hαo.mem hβ).mem_trichotomous (hαo.mem hγ) with hlt | he | hgt
        · exact ⟨γ, hγ, hd γ hγ β hlt, .of_subset fun _ h ↦ h⟩
        · exact ⟨β, hβ, .of_subset fun _ h ↦ h, he ▸ .of_subset fun _ h ↦ h⟩
        · exact ⟨β, hβ, .of_subset fun _ h ↦ h, hd β hβ γ hgt⟩
      obtain ⟨δ, hδ, ⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩⟩ := key
      obtain ⟨c, hc, hc'⟩ := omega_max ha hb
      obtain ⟨e, he, he'⟩ := omega_max hc hN
      refine ⟨δ, hδ, e, he, fun x hx hex k hk ↦ ?_⟩
      have hxω := hsub δ hδ hx
      obtain ⟨hcx, hNx⟩ := he' x hxω hex
      obtain ⟨hax, hbx⟩ := hc' x hxω hcx
      rcases Nat.le_succ_iff.mp hk with hk | rfl
      · exact h x (ha' x hx hax) hNx k hk
      · exact hb' x hx hbx
  let R (J f : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ f →
    n ∈ x ∧ ZFSet.pair J x ∈ Z ∧ ZFSet.pair n x ∈ D
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, ∀ x ∈ ρ 2, ZFSet.pair n x ∈ ρ 1 →
        n ∈ x ∧ ZFSet.pair (ρ 0) x ∈ ρ 3 ∧ ZFSet.pair n x ∈ ρ 4) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 3).imp
        ((PureDelta0.mem 1 0).and ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.pair_mem 1 0 6)))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, Z, D] (by simp [hW, hZ, hD])).of_iff
      fun _ _ ↦ Iff.rfl
  have hex : ∀ J ∈ I, ∃ f ∈ omegaFunsIn M, R J f := by
    intro J hJ
    let P (n x : ZFSet.{u}) := n ∈ x ∧ ZFSet.pair J x ∈ Z ∧ ZFSet.pair n x ∈ D
    have hP : Definable2 M P := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (ρ 1) ∈ ρ 3 ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 4) :=
        (PureDelta0.mem 0 1).and ((PureDelta0.pair_mem 2 1 3).and (PureDelta0.pair_mem 0 1 4))
      exact (h.toDefinable2 (M := M) [J, Z, D] (by simp [trans hI hJ, hZ, hD])).of_iff
        fun _ _ ↦ Iff.rfl
    obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hW hW hP fun n hn ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨β, hβ, N, hN, h⟩ := hfirst m
      obtain ⟨c, hc, hc'⟩ := omega_max hN hn
      obtain ⟨x, hx, hcx, hxZ⟩ := hp β hβ J hJ c hc
      have hxω := hsub β hβ hx
      obtain ⟨hNx, hnx⟩ := hc' x hxω hcx
      refine ⟨x, hxω, hnx, hxZ, pair_mem_pairSep.mpr ⟨hn, hxω, fun k hk hkm δ _ hkδ a _ ha ↦ ?_⟩⟩
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
      have := h x hx hNx l (zfNat_subset_iff.mp hkm)
      rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hkδ,
        apply_eq_of_mem (isFunction_of_isFunc hrf) ha] at this
    refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun n hn x _ hx ↦ ?_⟩
    have := hfP n hn
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hx] at this
  obtain ⟨G, hG, hGf, hGR⟩ := exists_selector_of_definable hI omegaFunsIn_mem hR hex
  obtain ⟨b, hbω, hbd⟩ : ∃ b ∈ omegaFunsIn M, ∀ f ∈ ran G, EventuallyLe f b := by
    by_contra! hno
    exact hb ⟨ran G, ran_mem hG, hasInjectionIn_trans (ran_mem hG) hI aleph1In_mem
      (hasInjectionIn_ran_of_func hI hG hGf) hIc, fun f hf ↦
        let ⟨_, h⟩ := mem_ran.mp hf; (ZFSet.pair_mem_prod.mp (hGf.1 h)).2, hno⟩
  obtain ⟨hbM, hbf⟩ := mem_omegaFunsIn.mp hbω
  let A := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n x ∈ D ∧
    ∃ v ∈ ZFSet.omega, ZFSet.pair n v ∈ b ∧ x ⊆ v) ZFSet.omega
  have hA : A ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, ZFSet.pair n (ρ 0) ∈ ρ 2 ∧
        ∃ v ∈ ρ 1, ZFSet.pair n v ∈ ρ 3 ∧ ρ 0 ⊆ v) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 2
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.subset 2 0))))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [ZFSet.omega, D, b]
      (by simp [hW, hD, hbM])).of_iff fun _ _ ↦ Iff.rfl) hW
  refine ⟨A, (mem_powersetIn hW).mpr ⟨hA, ZFSet.sep_subset⟩, fun J hJ N hN ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨N₀, hN₀, hle⟩ := hbd _ (mem_ran.mpr ⟨J, pair_apply hGf hJ⟩)
    have hfω := (mem_omegaFunsIn.mp (apply_mem_codomain hGf hJ)).2
    obtain ⟨p, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hN₀
    have hn : zfNat.{u} (max p q) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
    have hxω := apply_mem_codomain hfω hn
    obtain ⟨hnx, hxZ, hxD⟩ := hGR J hJ _ hn _ hxω (pair_apply hfω hn)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hxω, _, hn, hxD, _, apply_mem_codomain hbf hn,
      pair_apply hbf hn, hle _ hn (zfNat_subset_iff.mpr (le_max_right _ _))⟩, ?_, hxZ⟩
    obtain ⟨x, hx⟩ := mem_omega_iff.mp hxω
    rw [hx] at hnx ⊢
    exact zfNat_mem_iff.mpr ((le_max_left _ _).trans_lt (zfNat_mem_iff.mp hnx))
  · obtain ⟨k, hk, hkβ⟩ := hgs β hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hbound (m : ℕ) : ∃ c : ℕ, ∀ n < m, apply b (zfNat n) ⊆ zfNat.{u} c := by
      induction m with
      | zero => exact ⟨0, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
      | succ m ih =>
        obtain ⟨c, hc⟩ := ih
        obtain ⟨d, hd⟩ := mem_omega_iff.mp (apply_mem_codomain hbf (zfNat_mem_omega m))
        refine ⟨max c d, fun n hn ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
        · exact fun _ h ↦ zfNat_subset_iff.mpr (le_max_left c d) (hc n hn h)
        · exact hd ▸ zfNat_subset_iff.mpr (le_max_right c d)
    obtain ⟨c, hc⟩ := hbound k
    refine ⟨_, zfNat_mem_omega c, fun x hx hcx ↦ ?_⟩
    obtain ⟨hxω, n, hn, hnD, v, -, hnv, hxv⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rcases lt_or_ge n k with hnk | hkn
    · have := hc n hnk
      rw [apply_eq_of_mem (isFunction_of_isFunc hbf) hnv] at this
      exact (ZFSet.mem_irrefl _ (this (hxv hcx))).elim
    · have := hDm hnD hk (zfNat_subset_iff.mpr hkn)
      rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hkβ] at this

/-- The step of the recursion: `y` is positive, almost contained in the previous terms but not
conversely, and contained in a prescribed row. -/
private def TowerStep (B I Z e α r y : ZFSet.{u}) : Prop :=
  Positive I Z y ∧ (∃ J ∈ I, ZFSet.pair α J ∈ e ∧ ∀ k ∈ y, ZFSet.pair J k ∈ Z) ∧
    ∀ β ∈ α, ∀ a ∈ B, ZFSet.pair β a ∈ r → AlmostSubset y a ∧ ¬ AlmostSubset a y

private theorem definable3_towerStep {B e : ZFSet.{u}} (hB : B ∈ M) (hI : I ∈ M) (hZ : Z ∈ M)
    (he : e ∈ M) : Definable3 M (TowerStep B I Z e) := by
  have h₁ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ J ∈ ρ 4, ∀ N ∈ ρ 7, ∃ k ∈ ρ 2, N ∈ k ∧ ZFSet.pair J k ∈ ρ 5) ∧
      (∃ J ∈ ρ 4, ZFSet.pair (ρ 0) J ∈ ρ 6 ∧ ∀ k ∈ ρ 2, ZFSet.pair J k ∈ ρ 5) ∧
      ∀ β ∈ ρ 0, ∀ a ∈ ρ 3, ZFSet.pair β a ∈ ρ 1 →
        (∃ N ∈ ρ 7, ∀ n ∈ ρ 2, N ∈ n → n ∈ a) ∧ ¬ ∃ N ∈ ρ 7, ∀ n ∈ a, N ∈ n → n ∈ ρ 2) :=
    (PureDelta0.ball 4 (PureDelta0.ball 8 (PureDelta0.bex 4 ((PureDelta0.mem 1 0).and
      (PureDelta0.pair_mem 2 0 8))))).and
    ((PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 7).and
      (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 7)))).and
    (PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
      ((PureDelta0.bex 9 (PureDelta0.ball 5 ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 2)))).and
      (PureDelta0.bex 9 (PureDelta0.ball 1 ((PureDelta0.mem 1 0).imp
        (PureDelta0.mem 0 6)))).not)))))
  exact (h₁.toDefinable3 (M := M) [B, I, Z, e, ZFSet.omega]
    (by simp [hB, hI, hZ, he, omega_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl

/-- **Rothberger's theorem at `ℵ₁`.** If `𝔱 > ℵ₁` in `M`, then a family of at most `ℵ₁` infinite
subsets of `ω`, directed downwards under inclusion, has an infinite pseudo-intersection. The
members of the family are the rows of `Z` with indices in `I`. -/
theorem exists_pseudoIntersection_of_not_towerNumberEqAleph1In
    (ht : ¬ TowerNumberEqAleph1In M) (hI : I ∈ M) (hIc : HasInjectionIn M I (aleph1In M))
    (hne : ∃ J, J ∈ I) (hZ : Z ∈ M)
    (hω : ∀ J ∈ I, ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ ZFSet.pair J k ∈ Z)
    (hdir : ∀ J ∈ I, ∀ K ∈ I, ∃ L ∈ I, ∀ k, ZFSet.pair L k ∈ Z →
      ZFSet.pair J k ∈ Z ∧ ZFSet.pair K k ∈ Z) :
    ∃ S ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega S ∧
      ∀ J ∈ I, ∃ N ∈ ZFSet.omega, ∀ k ∈ S, N ∈ k → ZFSet.pair J k ∈ Z := by
  by_contra! hno
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : powersetIn M ZFSet.omega.{u} ∈ M := powersetIn_mem hW
  have hWB : ZFSet.omega.{u} ∈ powersetIn M ZFSet.omega := (mem_powersetIn hW).mpr ⟨hW, fun _ h ↦ h⟩
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨J₀, hJ₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI h1 hJ₀ hIc
  have hrow {A J : ZFSet.{u}} (hA : A ∈ M) (hJ : J ∈ I) :
      ZFSet.sep (fun k ↦ ZFSet.pair J k ∈ Z) A ∈ M := by
    exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [J, Z]
      (by simp [trans hI hJ, hZ])).of_iff fun _ _ ↦ Iff.rfl) hA
  have hrowp {A J : ZFSet.{u}} (hA : Positive I Z A) (hJ : J ∈ I) :
      Positive I Z (ZFSet.sep (fun k ↦ ZFSet.pair J k ∈ Z) A) := by
    intro K hK N hN
    obtain ⟨L, hL, h⟩ := hdir J hJ K hK
    obtain ⟨k, hk, hNk, hLk⟩ := hA L hL N hN
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, (h k hLk).1⟩, hNk, (h k hLk).2⟩
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step h1 ho hB hWB
    (definable3_towerStep hB hI hZ he) fun α hα r hr hrf hprev ↦ by
      have hαo := ho.mem hα
      have hd : ∀ β ∈ α, ∀ γ ∈ β, AlmostSubset (apply r β) (apply r γ) := fun β hβ γ hγ ↦
        have hγα := hαo.isTransitive _ hβ hγ
        ((hprev β hβ).2.2 γ hγ _ (apply_mem_codomain hrf hγα)
          (mem_restrict.mpr ⟨pair_apply hrf hγα, γ, hγ, _, rfl⟩)).1
      obtain ⟨A, hA, hAp, hAr⟩ := exists_positive_below
        (fun h ↦ ht (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In h)) hI hIc hZ hω hα hr
        hrf (fun β hβ ↦ (hprev β hβ).1) hd
      obtain ⟨hAM, hAω⟩ := (mem_powersetIn hW).mp hA
      obtain ⟨J, hJ, hJA⟩ := hno A hA (hAp.infinite ⟨J₀, hJ₀⟩ hAω)
      have hK : apply e α ∈ I := apply_mem_codomain hef hα
      let A₁ := ZFSet.sep (fun k ↦ ZFSet.pair J k ∈ Z) A
      let A₂ := ZFSet.sep (fun k ↦ ZFSet.pair (apply e α) k ∈ Z) A₁
      have h₂₁ : A₂ ⊆ A := fun k hk ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hk).1).1
      refine ⟨A₂, (mem_powersetIn hW).mpr ⟨hrow (hrow hAM hJ) hK, fun k hk ↦ hAω (h₂₁ hk)⟩,
        hrowp (hrowp hAp hJ) hK, ⟨_, hK, pair_apply hef hα, fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩,
        fun β hβ a _ ha ↦ ?_⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hrf) ha
      refine ⟨AlmostSubset.trans (.of_subset h₂₁) (hAr β hβ) fun k hk ↦ hAω (h₂₁ hk), fun h ↦ ?_⟩
      obtain ⟨N, hN, h'⟩ := AlmostSubset.trans (hAr β hβ) h hAω
      obtain ⟨k, hk, hNk, hkZ⟩ := hJA N hN
      exact hkZ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (h' k hk hNk)).1).2
  obtain ⟨hTM, hTf⟩ := (mem_funsIn h1 hB).mp hT
  have hTω (α : ZFSet.{u}) (hα : α ∈ aleph1In M) : apply T α ⊆ ZFSet.omega :=
    ((mem_powersetIn hW).mp (apply_mem_codomain hTf hα)).2
  refine ht ⟨T, hTM, ho, hTf, fun α hα ↦ (hstep α hα).1.infinite ⟨J₀, hJ₀⟩ (hTω α hα),
    fun α hα β hβ hαβ ↦ (hstep β hβ).2.2 α hαβ _ (apply_mem_codomain hTf hα)
      (mem_restrict.mpr ⟨pair_apply hTf hα, α, hαβ, _, rfl⟩), fun S hS hSi ↦ ?_⟩
  obtain ⟨J, hJ, h⟩ := hno S hS hSi
  obtain ⟨α, hα, hαJ⟩ := hes J hJ
  refine ⟨α, hα, fun ⟨N, hN, h'⟩ ↦ ?_⟩
  obtain ⟨k, hk, hNk, hkZ⟩ := h N hN
  obtain ⟨-, ⟨K, -, hK, hKZ⟩, -⟩ := hstep α hα
  obtain rfl := (isFunction_of_isFunc hef).2 α J K hαJ hK
  exact hkZ (hKZ k (h' k hk hNk))

end Rothberger

/-! ### Clopen sets and `Q`-sets -/

/-- The point `x` belongs to the clopen set given by `w` and `m`: the code under `i` of the
restriction of `x` to `m` is a place at which `w` has the value `1`. -/
private def InClopen (i x w m : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs, s ⊆ x ∧ ZFSet.IsFunc m (zfNat 2) s ∧
    ∃ c ∈ ZFSet.omega, ZFSet.pair s c ∈ i ∧ ZFSet.pair c (zfNat 1) ∈ w

/-- The number `k` codes a clopen set that contains `x` if and only if `x` belongs to `A`. -/
private def Agrees (A i j x k : ZFSet.{u}) : Prop :=
  ∃ w ∈ rndBinSeqs, ∃ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair w m) k ∈ j ∧
    (x ∈ A ↔ InClopen i x w m)

private theorem eq_of_isFunc_of_subset {x s t m : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hs : ZFSet.IsFunc m (zfNat 2) s)
    (ht : ZFSet.IsFunc m (zfNat 2) t) (hsx : s ⊆ x) (htx : t ⊆ x) : s = t := by
  have key {s t : ZFSet.{u}} (hs : ZFSet.IsFunc m (zfNat 2) s)
      (ht : ZFSet.IsFunc m (zfNat 2) t) (hsx : s ⊆ x) (htx : t ⊆ x) : s ⊆ t := by
    intro p hp
    obtain ⟨n, hn, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hp)
    obtain ⟨c, hc, -⟩ := ht.2 n hn
    exact (isFunction_of_isFunc hx).2 n b c (hsx hp) (htx hc) ▸ hc
  exact ZFSet.ext fun p ↦ ⟨fun h ↦ key hs ht hsx htx h, fun h ↦ key ht hs htx hsx h⟩

private theorem isFunc_restrict {x : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (n : ℕ) : ZFSet.IsFunc (zfNat n) (zfNat 2) (restrict x (zfNat n)) :=
  (mem_rndLevel (zfNat_mem_omega n)).mp (restrict_mem_rndLevel_of_cantor hx n)

/-- Two different points have different restrictions to all large numbers. -/
private theorem eventually_separated {x y : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) :
    ∀ᶠ m : ℕ in Filter.atTop, ∀ s, ZFSet.IsFunc (zfNat m) (zfNat 2) s → s ⊆ x → s ⊆ y → x = y := by
  by_cases h : x ⊆ y
  · refine .of_forall fun m s _ _ _ ↦ ZFSet.ext fun p ↦ ⟨fun hp ↦ h hp, fun hp ↦ ?_⟩
    obtain ⟨n, hn, b, -, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hp)
    obtain ⟨c, hc, -⟩ := hx.2 n hn
    exact (isFunction_of_isFunc hy).2 n b c hp (h hc) ▸ hc
  · obtain ⟨p, hp, hpy⟩ : ∃ p ∈ x, p ∉ y := by
      by_contra! hno
      exact h fun p hp ↦ hno p hp
    obtain ⟨n, hn, b, -, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hp)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    filter_upwards [Filter.eventually_gt_atTop n] with m hm s hs hsx hsy
    obtain ⟨c, hc, -⟩ := hs.2 _ (zfNat_mem_iff.mpr hm)
    exact (hpy ((isFunction_of_isFunc hx).2 _ b c hp (hsx hc) ▸ hsy hc)).elim

/-- A finite binary sequence with prescribed ones. -/
private theorem exists_binSeq (C : Set ZFSet.{u}) (l : ℕ) : ∃ w ∈ rndBinSeqs.{u},
    ∀ c, ZFSet.pair c (zfNat 1) ∈ w ↔ c ∈ zfNat.{u} l ∧ c ∈ C := by
  have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 1 ≠ zfNat.{u} 0 := fun h ↦ by simpa using zfNat_injective h
  let w := ZFSet.sep (fun p ↦ ∃ c, (c ∈ C ∧ p = ZFSet.pair c (zfNat 1)) ∨
    (c ∉ C ∧ p = ZFSet.pair c (zfNat 0))) (ZFSet.prod (zfNat l) (zfNat 2))
  have hw (c b : ZFSet.{u}) : ZFSet.pair c b ∈ w ↔ c ∈ zfNat.{u} l ∧
      ((c ∈ C ∧ b = zfNat 1) ∨ (c ∉ C ∧ b = zfNat 0)) := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hc, -⟩, d, ⟨hd, h⟩ | ⟨hd, h⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨hc, .inl ⟨hd, rfl⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨hc, .inr ⟨hd, rfl⟩⟩
    · rintro ⟨hc, ⟨hd, rfl⟩ | ⟨hd, rfl⟩⟩
      · exact ⟨⟨hc, h1⟩, c, .inl ⟨hd, rfl⟩⟩
      · exact ⟨⟨hc, h0⟩, c, .inr ⟨hd, rfl⟩⟩
  refine ⟨w, mem_finSeqs.mpr ⟨_, zfNat_mem_omega l, ZFSet.sep_subset, fun c hc ↦ ?_⟩, fun c ↦ ?_⟩
  · by_cases h : c ∈ C
    · exact ⟨_, (hw _ _).mpr ⟨hc, .inl ⟨h, rfl⟩⟩, fun b hb ↦
        ((hw _ _).mp hb).2.elim And.right fun h' ↦ (h'.1 h).elim⟩
    · exact ⟨_, (hw _ _).mpr ⟨hc, .inr ⟨h, rfl⟩⟩, fun b hb ↦
        ((hw _ _).mp hb).2.elim (fun h' ↦ (h h'.1).elim) And.right⟩
  · rw [hw]
    exact and_congr_right fun _ ↦ ⟨fun h ↦ h.elim And.left fun h ↦ (h01 h.2).elim,
      fun h ↦ .inl ⟨h, rfl⟩⟩

/-- Finitely many points agree with infinitely many clopen sets. -/
private theorem exists_agrees {A i j J : ZFSet.{u}} (hJ : J.toSet.Finite)
    (hJC : ∀ x ∈ J, ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hi : IsInjection rndBinSeqs ZFSet.omega i)
    (hj : IsInjection (ZFSet.prod rndBinSeqs ZFSet.omega) ZFSet.omega j) (n : ℕ) :
    ∃ k ∈ ZFSet.omega, zfNat n ∈ k ∧ ∀ x ∈ J, Agrees A i j x k := by
  have hsep : ∀ᶠ m : ℕ in Filter.atTop, ∀ x ∈ J.toSet, ∀ y ∈ J.toSet, ∀ s,
      ZFSet.IsFunc (zfNat m) (zfNat 2) s → s ⊆ x → s ⊆ y → x = y :=
    (Filter.eventually_all_finite hJ).mpr fun x hx ↦ (Filter.eventually_all_finite hJ).mpr
      fun y hy ↦ eventually_separated (hJC x hx) (hJC y hy)
  obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp hsep
  -- For each large level there is a sequence describing the restrictions of the points in `A`.
  have hw (m : ℕ) (hm : m₀ ≤ m) : ∃ w ∈ rndBinSeqs.{u}, ∀ x ∈ J,
      (x ∈ A ↔ InClopen i x w (zfNat m)) := by
    let C : Set ZFSet.{u} := {c | ∃ x ∈ J, x ∈ A ∧ ZFSet.pair (restrict x (zfNat m)) c ∈ i}
    have hbound : ∀ᶠ l : ℕ in Filter.atTop, ∀ x ∈ J.toSet,
        apply i (restrict x (zfNat m)) ∈ zfNat.{u} l :=
      (Filter.eventually_all_finite hJ).mpr fun x hx ↦ by
        obtain ⟨c, hc⟩ := mem_omega_iff.mp (apply_mem_codomain hi.1
          (restrict_mem_rndBinSeqs_of_cantor (hJC x hx) m))
        filter_upwards [Filter.eventually_gt_atTop c] with l hl
        exact hc ▸ zfNat_mem_iff.mpr hl
    obtain ⟨l, hl⟩ := hbound.exists
    obtain ⟨w, hw, hwC⟩ := exists_binSeq C l
    refine ⟨w, hw, fun x hx ↦ ?_⟩
    have hs := restrict_mem_rndBinSeqs_of_cantor (hJC x hx) m
    have hsx : restrict x (zfNat m) ⊆ x := fun _ h ↦ (mem_restrict.mp h).1
    constructor
    · exact fun hxA ↦ ⟨_, hs, hsx, isFunc_restrict (hJC x hx) m, _, apply_mem_codomain hi.1 hs,
        pair_apply hi.1 hs, (hwC _).mpr ⟨hl x hx, x, hx, hxA, pair_apply hi.1 hs⟩⟩
    · rintro ⟨s, hsB, hsx, hsf, c, hc, hsc, hcw⟩
      obtain ⟨-, y, hy, hyA, hyc⟩ := (hwC c).mp hcw
      obtain rfl := hi.2 s hsB _ (restrict_mem_rndBinSeqs_of_cantor (hJC y hy) m) c hc hsc hyc
      exact hm₀ m hm x hx y hy _ hsf hsx (fun _ h ↦ (mem_restrict.mp h).1) ▸ hyA
  choose w hwB hwA using fun m ↦ hw (m₀ + m) (Nat.le_add_right _ _)
  have hp (m : ℕ) : ZFSet.pair (w m) (zfNat (m₀ + m)) ∈ ZFSet.prod rndBinSeqs ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hwB m, zfNat_mem_omega _⟩
  choose κ hκ using fun m ↦ mem_omega_iff.mp (apply_mem_codomain hj.1 (hp m))
  have hκj (m : ℕ) : ZFSet.pair (ZFSet.pair (w m) (zfNat (m₀ + m))) (zfNat (κ m)) ∈ j :=
    hκ m ▸ pair_apply hj.1 (hp m)
  have hinj : Function.Injective κ := fun a b h ↦ by
    have := hj.2 _ (hp a) _ (hp b) _ (zfNat_mem_omega (κ a)) (hκj a) (h ▸ hκj b)
    exact Nat.add_left_cancel (zfNat_injective (ZFSet.pair_inj.mp this).2)
  obtain ⟨_, ⟨m, rfl⟩, hm⟩ := Set.Infinite.exists_gt (Set.infinite_range_of_injective hinj) n
  exact ⟨_, zfNat_mem_omega (κ m), zfNat_mem_iff.mpr hm, fun x hx ↦
    ⟨w m, hwB m, _, zfNat_mem_omega _, hκj m, hwA m x hx⟩⟩

/-- The sequence `s` satisfies the conditions on its length coming from the clopen sets with codes
in `S` beyond `N`. -/
private def InTail (S i j N s : ZFSet.{u}) : Prop :=
  ∀ k ∈ S, N ∈ k → ∀ w ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair w m) k ∈ j → ZFSet.IsFunc m (zfNat 2) s →
      ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair s c ∈ i ∧ ZFSet.pair c (zfNat 1) ∈ w

/-- If `𝔱 > ℵ₁` in `M`, then every set of at most `ℵ₁` reals is a `Q`-set. -/
theorem isQSetIn_of_not_towerNumberEqAleph1In (ht : ¬ TowerNumberEqAleph1In M)
    {X : ZFSet.{u}} (hX : X ∈ M) (hXC : X ⊆ cantorRealsIn M)
    (hXc : HasInjectionIn M X (aleph1In M)) : IsQSetIn M X := by
  refine ⟨hXC, fun A hA hAX ↦ ?_⟩
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPB : powersetIn M rndBinSeqs.{u} ∈ M := powersetIn_mem hB
  have h1 : zfNat.{u} 1 ∈ M := trans hW (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ M := trans hW (zfNat_mem_omega 2)
  have hWB : ZFSet.prod rndBinSeqs.{u} ZFSet.omega ∈ M := prod_mem hB hW
  have hXf (x : ZFSet.{u}) (hx : x ∈ X) : ZFSet.IsFunc ZFSet.omega (zfNat 2) x :=
    (mem_cantorRealsIn.mp (hXC hx)).2
  obtain ⟨i, hi, hii⟩ := isCountableIn_rndBinSeqs (M := M)
  obtain ⟨j, hj, hji⟩ := isCountableIn_prod hB hW isCountableIn_rndBinSeqs isCountableIn_omega
  let I := nsvFinSubsetsIn M X
  have hI : I ∈ M := nsvFinSubsetsIn_mem hX
  have hIm (J : ZFSet.{u}) : J ∈ I ↔ J ∈ M ∧ J ⊆ X ∧ IsFiniteIn M J := mem_nsvFinSubsetsIn hX
  have hIc : HasInjectionIn M I (aleph1In M) :=
    hasInjectionIn_nsvFinSubsetsIn hX aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hXc
  let Z := ZFSet.pairSep (fun J k ↦ ∀ x ∈ J, Agrees A i j x k) I ZFSet.omega
  have hZ : Z ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 0, ∃ w ∈ ρ 2, ∃ m ∈ ρ 3,
        (∃ p ∈ ρ 9, p = ZFSet.pair w m ∧ ZFSet.pair p (ρ 1) ∈ ρ 4) ∧
        (x ∈ ρ 5 ↔ ∃ s ∈ ρ 2, s ⊆ x ∧ ZFSet.IsFunc m (ρ 6) s ∧
          ∃ c ∈ ρ 3, ZFSet.pair s c ∈ ρ 7 ∧ ZFSet.pair c (ρ 8) ∈ w)) :=
      PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 12 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 0 5 8))).and
        ((PureDelta0.mem 2 8).iff (PureDelta0.bex 5 ((PureDelta0.subset 0 3).and
          ((PureDelta0.isFunc 1 10 0).and (PureDelta0.bex 7
            ((PureDelta0.pair_mem 1 0 12).and (PureDelta0.pair_mem 0 13 3))))))))))
    refine pairSep_mem ((h.toDefinable2 (M := M)
      [rndBinSeqs, ZFSet.omega, j, A, zfNat 2, i, zfNat 1, ZFSet.prod rndBinSeqs ZFSet.omega]
      (by simp [hB, hW, hj, hA, h2, hi, h1, hWB])).of_iff fun ρ _ ↦ ?_) hI hW
    refine forall₂_congr fun x _ ↦ exists_congr fun w ↦ and_congr_right fun hw ↦
      exists_congr fun m ↦ and_congr_right fun hm ↦ and_congr_left fun _ ↦ ?_
    exact ⟨fun ⟨p, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, hm⟩, rfl, h⟩⟩
  obtain ⟨S, hS, hSi, hSJ⟩ := exists_pseudoIntersection_of_not_towerNumberEqAleph1In ht hI hIc
    ⟨∅, (hIm ∅).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩ hZ
    (fun J hJ N hN ↦ by
      obtain ⟨-, hJX, hJf⟩ := (hIm J).mp hJ
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨k, hk, hnk, h⟩ := exists_agrees (A := A) hJf.finite (fun x hx ↦ hXf x (hJX hx))
        hii hji n
      exact ⟨k, hk, hnk, pair_mem_pairSep.mpr ⟨hJ, hk, h⟩⟩)
    (fun J hJ K hK ↦ by
      obtain ⟨hJM, hJX, hJf⟩ := (hIm J).mp hJ
      obtain ⟨hKM, hKX, hKf⟩ := (hIm K).mp hK
      refine ⟨J ∪ K, (hIm _).mpr ⟨union_mem hJM hKM, fun x hx ↦
        (ZFSet.mem_union.mp hx).elim (fun h ↦ hJX h) fun h ↦ hKX h,
        isFiniteIn_union hJM hKM hJf hKf⟩, fun k hk ↦ ?_⟩
      obtain ⟨-, hk, h⟩ := pair_mem_pairSep.mp hk
      exact ⟨pair_mem_pairSep.mpr ⟨hJ, hk, fun x hx ↦ h x (ZFSet.mem_union.mpr (.inl hx))⟩,
        pair_mem_pairSep.mpr ⟨hK, hk, fun x hx ↦ h x (ZFSet.mem_union.mpr (.inr hx))⟩⟩)
  have hSM := ((mem_powersetIn hW).mp hS).1
  have hSx (x : ZFSet.{u}) (hx : x ∈ X) : ∃ N ∈ ZFSet.omega, ∀ k ∈ S, N ∈ k → Agrees A i j x k := by
    have hxM : x ∈ M := trans hX hx
    obtain ⟨N, hN, h⟩ := hSJ {x} ((hIm _).mpr ⟨singleton_mem hxM, fun y hy ↦
      ZFSet.mem_singleton.mp hy ▸ hx, by
        have := isFiniteIn_insert (M := M) hxM (empty_mem M) isFiniteIn_empty
        simpa using this⟩)
    exact ⟨N, hN, fun k hk hNk ↦
      (pair_mem_pairSep.mp (h k hk hNk)).2.2 x (ZFSet.mem_singleton.mpr rfl)⟩
  -- The closed sets, one for each `N`.
  let Q (N T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ InTail S i j N s
  have hTail : Definable2 M (InTail S i j) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ k ∈ ρ 2, ρ 0 ∈ k → ∀ w ∈ ρ 3, ∀ m ∈ ρ 4,
        (∃ p ∈ ρ 9, p = ZFSet.pair w m ∧ ZFSet.pair p k ∈ ρ 5) → ZFSet.IsFunc m (ρ 6) (ρ 1) →
          ∃ c ∈ ρ 4, ZFSet.pair (ρ 1) c ∈ ρ 7 ∧ ZFSet.pair c (ρ 8) ∈ w) :=
      PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 4 (PureDelta0.ball 6
        ((PureDelta0.bex 12 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 0 3 9))).imp
        ((PureDelta0.isFunc 0 9 4).imp (PureDelta0.bex 7
          ((PureDelta0.pair_mem 5 0 11).and (PureDelta0.pair_mem 0 12 2))))))))
    refine (h.toDefinable2 (M := M)
      [S, rndBinSeqs, ZFSet.omega, j, zfNat 2, i, zfNat 1, ZFSet.prod rndBinSeqs ZFSet.omega]
      (by simp [hSM, hB, hW, hj, h2, hi, h1, hWB])).of_iff fun ρ _ ↦ ?_
    refine forall₂_congr fun k _ ↦ forall_congr' fun _ ↦ forall₂_congr fun w hw ↦
      forall₂_congr fun m hm ↦ imp_congr_left ?_
    exact ⟨fun ⟨p, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, hm⟩, rfl, h⟩⟩
  have hQ : Definable2 M Q :=
    (DefinablePred.ball_const trans hB ((PureDelta0.mem 0 2).toDefinablePred.iff
      (hTail.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFQ⟩ := exists_selector_of_definable hW hPB hQ fun N hN ↦
    ⟨ZFSet.sep (InTail S i j N) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable ((hTail.spec (trans hW hN)).of_iff fun _ _ ↦ Iff.rfl) hB,
        ZFSet.sep_subset⟩, fun s hs ↦ by simp [ZFSet.mem_sep, hs]⟩
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran_of_func hW hF hFf, fun x hx ↦ ?_⟩
  obtain ⟨N, hN, hNx⟩ := hSx x hx
  constructor
  · intro hxA
    refine ⟨_, mem_ran.mpr ⟨N, pair_apply hFf hN⟩, fun s hs hsx ↦ (hFQ N hN s hs).mpr ?_⟩
    intro k hk hNk w hw m hm hwk hsf
    obtain ⟨w', hw', m', hm', hwk', hiff⟩ := hNx k hk hNk
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hji.2 _ (ZFSet.pair_mem_prod.mpr ⟨hw, hm⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hw', hm'⟩) k (hSi.1 hk) hwk hwk')
    obtain ⟨t, -, htx, htf, c, hc, htc, hcw⟩ := hiff.mp hxA
    obtain rfl := eq_of_isFunc_of_subset (hXf x hx) hsf htf hsx htx
    exact ⟨c, hc, htc, hcw⟩
  · rintro ⟨T, hT, hxT⟩
    obtain ⟨L, hL⟩ := mem_ran.mp hT
    have hLω := (ZFSet.pair_mem_prod.mp (hFf.1 hL)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hFf) hL
    obtain ⟨K, hK, hKmax⟩ := omega_max hN hLω
    obtain ⟨k, hk, hKk⟩ := hSi.2 K hK
    obtain ⟨hNk, hLk⟩ := hKmax k (hSi.1 hk) hKk
    obtain ⟨w, hw, m, hm, hwk, hiff⟩ := hNx k hk hNk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    have hs := restrict_mem_rndBinSeqs_of_cantor (hXf x hx) n
    have hsx : restrict x (zfNat n) ⊆ x := fun _ h ↦ (mem_restrict.mp h).1
    have hsf := isFunc_restrict (hXf x hx) n
    exact hiff.mpr ⟨_, hs, hsx, hsf,
      (hFQ L hLω _ hs).mp (hxT _ hs hsx) k hk hLk w hw _ hm hwk hsf⟩

/-! ### Existence -/

/-- Cantor space is uncountable in `M`. -/
private theorem not_isCountableIn_cantorRealsIn : ¬ IsCountableIn M (cantorRealsIn M) := by
  intro hc
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : zfNat.{u} 1 ∈ M := trans hW (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ M := trans hW (zfNat_mem_omega 2)
  have hP : powersetIn M ZFSet.omega.{u} ∈ M := powersetIn_mem hW
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 1 ≠ zfNat.{u} 0 := fun h ↦ by simpa using zfNat_injective h
  let R (a x : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, n ∈ a ↔ ZFSet.pair n (zfNat 1) ∈ x
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∀ n ∈ ρ 2, n ∈ ρ 0 ↔ ZFSet.pair n (ρ 3) ∈ ρ 1) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 0 4 2))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, zfNat 1] (by simp [hW, h1])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hP cantorRealsIn_mem hR fun a ha ↦ by
    have haM := ((mem_powersetIn hW).mp ha).1
    let S (n b : ZFSet.{u}) := n ∈ a ↔ b = zfNat 1
    have hS : Definable2 M S :=
      (((PureDelta0.mem 0 2).iff (PureDelta0.eq 1 3)).toDefinable2 (M := M) [a, zfNat 1]
        (by simp [haM, h1])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨x, hx, hxf, hxS⟩ := exists_selector_of_definable hW h2 hS fun n _ ↦ by
      by_cases h : n ∈ a
      · exact ⟨_, h12, by simp [S, h]⟩
      · exact ⟨_, h02, by simp [S, h, h01.symm]⟩
    refine ⟨x, mem_cantorRealsIn.mpr ⟨hx, hxf⟩, fun n hn ↦
      (hxS n hn).trans ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · exact h ▸ pair_apply hxf hn
    · exact apply_eq_of_mem (isFunction_of_isFunc hxf) h
  refine not_isCountableIn_powersetIn_omega (M := M)
    (isCountableIn_of_hasInjectionIn hP cantorRealsIn_mem ⟨F, hF, hFf, ?_⟩ hc)
  intro a ha b hb x _ hax hbx
  have hfa := hFR a ha
  have hfb := hFR b hb
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hax] at hfa
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hbx] at hfb
  have haω := ((mem_powersetIn hW).mp ha).2
  have hbω := ((mem_powersetIn hW).mp hb).2
  exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hfb n (haω h)).mpr ((hfa n (haω h)).mp h),
    fun h ↦ (hfa n (hbω h)).mpr ((hfb n (hbω h)).mp h)⟩

/-- If `𝔱 > ℵ₁` in `M`, then `M` has an uncountable `Q`-set of reals. -/
theorem existsQSetIn_of_not_towerNumberEqAleph1In (ht : ¬ TowerNumberEqAleph1In M) :
    ExistsQSetIn M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (cantorRealsIn_mem (M := M)) not_isCountableIn_cantorRealsIn
  have hsub : ran e ⊆ cantorRealsIn M := fun x hx ↦
    let ⟨_, h⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hef.1 h)).2
  refine ⟨ran e, ran_mem he, fun hc ↦ not_isCountableIn_aleph1In (M := M)
    (isCountableIn_of_hasInjectionIn h1 (ran_mem he) ⟨e, he, ⟨fun p hp ↦ ?_, hef.2⟩,
      fun a ha b hb x hx ↦ hei a ha b hb x (hsub hx)⟩ hc),
    isQSetIn_of_not_towerNumberEqAleph1In ht (ran_mem he) hsub
      (hasInjectionIn_ran_of_func h1 he hef)⟩
  obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hp⟩⟩

/-- `MA(ℵ₁)` gives an uncountable `Q`-set of reals. -/
theorem existsQSetIn_of_martinAxiomAleph1In (h : MartinAxiomAleph1In M) : ExistsQSetIn M :=
  existsQSetIn_of_not_towerNumberEqAleph1In
    (martinAxiomAleph1In_implies_not_towerNumberEqAleph1In h)

end TopologyByExample.Forcing
