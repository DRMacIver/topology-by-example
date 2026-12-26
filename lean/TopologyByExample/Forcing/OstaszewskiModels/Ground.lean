/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.OstaszewskiModels.Principle
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Proper.LaverDecision
import all TopologyByExample.Forcing.Constructible.Axioms

/-!
# The guessing principle for finite sets from diamond

Let `D` be a diamond sequence of a transitive model. Code the functions on the finite sets of
countable ordinals by sets of countable ordinals. If `D δ` codes a relation which gives values
`v ⊆ δ` to all finite subsets of `δ`, then choose an increasing sequence of finite sets with union
`δ` such that each of them contains the values at the previous one. A function `F` is guessed by `D`
at some `δ` which is closed under `F` and the coding, and then `F` is caught at all indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel PartitionPromise

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite sets of countable ordinals of a model. -/
theorem isFins_b3FinSubsetsIn {W : ZFSet.{u}} (hW : W ∈ M) : IsFins W (b3FinSubsetsIn M W) := by
  intro y
  rw [mem_b3FinSubsetsIn hW]
  refine ⟨fun h ↦ ⟨h.2.1, h.2.2.finite⟩, fun ⟨hs, hf⟩ ↦ ?_⟩
  have key (S : Set ZFSet.{u}) (hS : S.Finite) (hSW : ∀ x ∈ S, x ∈ W) :
      ∃ b ∈ M, ∀ x, x ∈ b ↔ x ∈ S := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact ⟨∅, empty_mem M, fun x ↦ iff_of_false (ZFSet.notMem_empty x) id⟩
    | @insert a S _ _ ih =>
      obtain ⟨b, hb, h⟩ := ih fun x hx ↦ hSW x (.inr hx)
      exact ⟨insert a b, insert_mem (trans hW (hSW a (.inl rfl))) hb, fun x ↦
        ZFSet.mem_insert_iff.trans (or_congr_right (h x))⟩
  obtain ⟨b, hb, h⟩ := key _ hf fun x hx ↦ hs hx
  obtain rfl : b = y := ZFSet.ext h
  exact ⟨hb, hs, isFiniteIn_of_finite hb hf⟩

/-- A function on the natural numbers which takes each value infinitely often. -/
private theorem exists_label : ∃ a ∈ M, (∀ n ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega,
    ZFSet.pair n l ∈ a ∧ ∀ l' ∈ ZFSet.omega, ZFSet.pair n l' ∈ a → l' = l) ∧
      ∀ l ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair n l ∈ a := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn (M := M) hww hw
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩)
    (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  let a := ZFSet.pairSep (fun n l ↦ ∃ k ∈ ZFSet.omega, Tr π n k l) ZFSet.omega ZFSet.omega
  have ha : a ∈ M := pairSep_mem (((PureDelta0.bex.{u} 2 (delta0_tr 4 1 0 2)).toDefinable2 (M := M)
    [ZFSet.omega, π] (by simp [hw, hπ])).of_iff fun _ _ ↦ Iff.rfl) hw hw
  have ham {n l : ZFSet.{u}} : ZFSet.pair n l ∈ a ↔
      n ∈ ZFSet.omega ∧ l ∈ ZFSet.omega ∧ ∃ k ∈ ZFSet.omega, Tr π n k l := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', hn, l', hl, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hl, h⟩
    · exact fun ⟨hn, hl, h⟩ ↦ ⟨n, hn, l, hl, rfl, h⟩
  refine ⟨a, ha, fun n hn ↦ ?_, fun l hl m hm ↦ ?_⟩
  · obtain ⟨p, hp, hu⟩ := hπf.2 n hn
    obtain ⟨k, hk, l, hl, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπf.1 hp)).2
    refine ⟨l, hl, ham.mpr ⟨hn, hl, k, hk, hp⟩, fun l' _ h ↦ ?_⟩
    obtain ⟨-, -, k', -, h⟩ := ham.mp h
    exact (ZFSet.pair_inj.mp (hu _ h)).2
  · have hex (k : ℕ) : ∃ n : ℕ, Tr π (zfNat n) (zfNat k) l := by
      obtain ⟨n, hn, h⟩ := hπs _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hl⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, h⟩
    choose f hf using hex
    have hfi : Function.Injective f := fun i j hij ↦ zfNat_injective
      (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπf).2 _ _ _ (hf i) (hij ▸ hf j))).1
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (Set.infinite_range_of_injective hfi).exists_gt m
    exact ⟨_, zfNat_mem_omega _, (zfNat_mem_zfNat_iff _ _).mpr hk,
      ham.mpr ⟨zfNat_mem_omega _, hl, _,
      zfNat_mem_omega k, hf k⟩⟩

/-- The set of countable ordinals of which a function of finite sets has only smaller values
contains a closed unbounded set. -/
private theorem exists_club {Φ h : ZFSet.{u}} (hΦ : Φ ∈ M) (hΦf : IsFins (aleph1In M) Φ)
    (hh : h ∈ M) (hhf : ZFSet.IsFunc Φ (aleph1In M) h) : ∃ C ∈ M, IsClubIn M C ∧
      ∀ δ ∈ C, ∀ y ∈ Φ, y ⊆ δ → apply h y ∈ δ := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hW := aleph1In_mem (M := M)
  have hWo := isOrdinal_aleph1In (M := M)
  have hin (x : ZFSet.{u}) (hx : x ∈ aleph1In M) : insert x x ∈ aleph1In M :=
    succ_mem_aleph1 hx
  let sub (γ : ZFSet.{u}) := ZFSet.sep (fun y ↦ ∀ x ∈ y, x ∈ γ ∨ x = γ) Φ
  have hsub {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) : sub γ ∈ M := sep_mem_of_definable
    (((PureDelta0.ball.{u} 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).toDefinable1 (M := M)
      [γ] (by simp [trans hW hγ])).of_iff fun _ _ ↦ Iff.rfl) hΦ
  have hsc {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) : IsCountableIn M (sub γ) := by
    have hγ' := hin γ hγ
    have hc := b3_hasInjectionIn_finSubsetsIn (M := M) (trans hW hγ') hw
      (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hγ')
    refine isCountableIn_of_subset (hsub hγ) (b3FinSubsetsIn_mem (trans hW hγ')) (fun y hy ↦ ?_) hc
    obtain ⟨hy, hs⟩ := ZFSet.mem_sep.mp hy
    exact (isFins_b3FinSubsetsIn (trans hW hγ') y).mpr ⟨fun x hx ↦
      ZFSet.mem_insert_iff.mpr (hs x hx).symm, ((hΦf y).mp hy).2⟩
  -- the values at the finite sets below `γ`, enumerated
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := M)
    (P := fun γ g ↦ ∀ y ∈ Φ, (∀ x ∈ y, x ∈ γ ∨ x = γ) → ∀ v ∈ aleph1In M, ZFSet.pair y v ∈ h →
      v ∈ ran g) hW (funsIn_mem hw hW) (((PureDelta0.ball 2 ((PureDelta0.ball 0
        ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).imp (PureDelta0.ball 4
          ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem_ran 0 3))))).toDefinable2 (M := M)
            [Φ, aleph1In M, h] (by simp [hΦ, hW, hh])).of_iff fun _ _ ↦ Iff.rfl) fun γ hγ ↦ by
      have h0 : ∅ ∈ sub γ := ZFSet.mem_sep.mpr ⟨(hΦf ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩,
        fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
      obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn (hsub hγ) hw h0 (hsc hγ)
      let k := ZFSet.pairSep (fun n v ↦ ∃ y ∈ Φ, ZFSet.pair n y ∈ g ∧ ZFSet.pair y v ∈ h)
        ZFSet.omega (aleph1In M)
      have hk : k ∈ M := pairSep_mem (((PureDelta0.bex.{u} 2 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := M) [Φ, g, h] (by
          simp [hΦ, hg, hh])).of_iff fun _ _ ↦ Iff.rfl) hw hW
      have hkm {n v : ZFSet.{u}} : ZFSet.pair n v ∈ k ↔ n ∈ ZFSet.omega ∧ v ∈ aleph1In M ∧
          ∃ y ∈ Φ, ZFSet.pair n y ∈ g ∧ ZFSet.pair y v ∈ h := by
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨n', hn, l', hl, he, h⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨hn, hl, h⟩
        · exact fun ⟨hn, hl, h⟩ ↦ ⟨n, hn, v, hl, rfl, h⟩
      refine ⟨k, (mem_funsIn hw hW).mpr ⟨hk, fun z hz ↦ ?_, fun n hn ↦ ?_⟩,
        fun y hy hyγ v hv hyv ↦ ?_⟩
      · obtain ⟨n, hn, v, hv, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩
      · obtain ⟨y, hy, hu⟩ := hgf.2 n hn
        have hyΦ := ZFSet.sep_subset (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2
        obtain ⟨v, hv, hu'⟩ := hhf.2 y hyΦ
        refine ⟨v, hkm.mpr ⟨hn, (ZFSet.pair_mem_prod.mp (hhf.1 hv)).2, y, hyΦ, hy, hv⟩,
          fun v' h' ↦ ?_⟩
        obtain ⟨-, -, y', -, h₁, h₂⟩ := hkm.mp h'
        obtain rfl := hu y' h₁
        exact hu' v' h₂
      · obtain ⟨n, hn, hny⟩ := hgs y (ZFSet.mem_sep.mpr ⟨hy, hyγ⟩)
        exact mem_ran.mpr ⟨n, hkm.mpr ⟨hn, hv, y, hy, hny, hyv⟩⟩
  have hei {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) :=
    ((mem_funsIn hw hW).mp (apply_mem_codomain hef hγ)).2
  have hep {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) : ZFSet.pair γ (apply e γ) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hγ)
  have hwW := prod_mem hw hW
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable (M := M)
    (P := fun p v ↦ ∃ n ∈ ZFSet.omega, ∃ γ ∈ aleph1In M, p = ZFSet.pair n γ ∧
      ∃ g ∈ ran e, ZFSet.pair γ g ∈ e ∧ ZFSet.pair n v ∈ g) hwW hW
      (((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex_ran 6
        ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.pair_mem 2 4 0)))))).toDefinable2 (M := M)
          [ZFSet.omega, aleph1In M, e] (by simp [hw, hW, he])).of_iff fun _ _ ↦ Iff.rfl)
      fun p hp ↦ by
        obtain ⟨n, hn, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ⟨_, apply_mem_codomain (hei hγ) hn, n, hn, γ, hγ, rfl, _, mem_ran.mpr ⟨γ, hep hγ⟩,
          hep hγ, pair_apply_mem (isFunction_of_isFunc (hei hγ))
            ((dom_eq_of_isFunc (hei hγ)).symm ▸ hn)⟩
  obtain ⟨hC, hCc⟩ := isClubIn_closedUnder_omega_prod hφ hφf
  obtain ⟨C, hCd⟩ : ∃ C, C = ZFSet.sep (fun α ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
    apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M) := ⟨_, rfl⟩
  change ZFSet.sep (fun α ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
    apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M) ∈ M at hC
  change IsClubIn M (ZFSet.sep (fun α ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
    apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)) at hCc
  rw [← hCd] at hC hCc
  have hC' : ZFSet.sep (fun δ ↦ δ ≠ ∅) C ∈ M := sep_mem_of_definable
    (((PureDelta0.isEmpty.{u} 0).not.toDefinable1 (M := M) [] (by simp)).of_iff
      fun _ _ ↦ Iff.rfl) hC
  refine ⟨_, hC', ⟨ZFSet.sep_subset.trans hCc.1,
      fun α hα ↦ ?_, fun α hα hne h ↦ ZFSet.mem_sep.mpr ⟨hCc.2.2 α hα hne fun β hβ ↦ ?_, hne⟩⟩,
        fun δ hδ y hy hyδ ↦ ?_⟩
  · obtain ⟨β, hβ, h⟩ := hCc.2.1 α hα
    exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, fun h0 ↦ ZFSet.notMem_empty _ (h0 ▸ h)⟩, h⟩
  · obtain ⟨γ, hγ, h⟩ := h β hβ
    exact ⟨γ, ZFSet.sep_subset hγ, h⟩
  obtain ⟨hδ, hne⟩ := ZFSet.mem_sep.mp hδ
  obtain ⟨hδW, hcl⟩ := ZFSet.mem_sep.mp (hCd ▸ hδ)
  have hδo := hWo.mem hδW
  -- an upper bound of the finite set
  obtain ⟨γ, hγ, hyγ⟩ : ∃ γ ∈ δ, ∀ x ∈ y, x ∈ γ ∨ x = γ := by
    have hf := ((hΦf y).mp hy).2
    have hs : ∀ x ∈ {x | x ∈ y}, x ∈ δ := fun x hx ↦ hyδ hx
    suffices ∃ γ ∈ δ, ∀ x ∈ {x | x ∈ y}, x ∈ γ ∨ x = γ from this
    generalize {x | x ∈ y} = X at hf hs
    induction X, hf using Set.Finite.induction_on with
    | empty =>
      obtain ⟨γ, hγ⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hne
      exact ⟨γ, hγ, fun x hx ↦ hx.elim⟩
    | @insert a X _ _ ih =>
      obtain ⟨γ, hγ, h⟩ := ih fun x hx ↦ hs x (.inr hx)
      have ha := hs a (.inl rfl)
      rcases (hδo.mem ha).mem_trichotomous (hδo.mem hγ) with h' | h' | h'
      · exact ⟨γ, hγ, fun x hx ↦ hx.elim (fun e ↦ .inl (e ▸ h')) (h x)⟩
      · exact ⟨γ, hγ, fun x hx ↦ hx.elim (fun e ↦ .inr (e.trans h')) (h x)⟩
      · refine ⟨a, ha, fun x hx ↦ hx.elim .inr fun hx ↦ .inl ?_⟩
        rcases h x hx with h'' | rfl
        exacts [(hδo.mem ha).isTransitive.mem_trans h'' h', h']
  have hγW := hWo.isTransitive.mem_trans hγ hδW
  have hyh := pair_apply_mem (isFunction_of_isFunc hhf) ((dom_eq_of_isFunc hhf).symm ▸ hy)
  obtain ⟨n, hn⟩ := mem_ran.mp (hes γ hγW y hy hyγ _ (apply_mem_codomain hhf hy) hyh)
  have hnω := (ZFSet.pair_mem_prod.mp ((hei hγW).1 hn)).1
  have h := hcl n hnω γ hγ
  obtain ⟨n', -, γ', -, hp, g, -, hg, hng⟩ := hφs _ (ZFSet.pair_mem_prod.mpr ⟨hnω, hγW⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hg
  rwa [(isFunction_of_isFunc (hei hγW)).2 _ _ _ hn hng]

private theorem delta0_consec (w Φ s : ℕ) {L : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop}
    (hL : PureDelta0 fun ρ ↦ L (fun i ↦ ρ (i + 4)) (ρ 1) (ρ 0)) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ w, ∀ n' ∈ ρ w, n' = insert n n → ∀ y ∈ ρ Φ,
      ∀ z ∈ ρ Φ, ZFSet.pair n y ∈ ρ s → ZFSet.pair n' z ∈ ρ s → L ρ y z) :=
  PureDelta0.ball w (PureDelta0.ball (w + 1) ((PureDelta0.isSucc 1 0).imp (PureDelta0.ball (Φ + 2)
    (PureDelta0.ball (Φ + 3) ((PureDelta0.pair_mem 3 1 (s + 4)).imp
      ((PureDelta0.pair_mem 2 0 (s + 4)).imp hL))))))

/-- The value `v` at `y` is coded by a member of `d`. -/
private def Code (κ d y v : ZFSet.{u}) : Prop := ∃ ξ ∈ d, Tr κ ξ y v

private theorem delta0_code (κ d y v : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Code (ρ κ) (ρ d) (ρ y) (ρ v)) :=
  PureDelta0.bex d (delta0_tr (κ + 1) 0 (y + 1) (v + 1))

/-- The values coded by `d` at a finite subset of `δ` are contained in a finite subset of `δ`. -/
private def Closed (w Φ κ δ d : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, n ∈ δ) ∧ ∀ y ∈ Φ, y ⊆ δ → ∃ v ∈ Φ, v ⊆ δ ∧ ∀ v' ∈ Φ, Code κ d y v' → v' ⊆ v

/-- The sequence `s` of finite sets increases, and if `δ` is closed, then it exhausts `δ` and each
term contains the values at the previous one. -/
private def Good (w Φ κ δ d s : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ∀ n' ∈ w, n' = insert n n → ∀ y ∈ Φ, ∀ z ∈ Φ, ZFSet.pair n y ∈ s →
    ZFSet.pair n' z ∈ s → y ⊆ z) ∧
  (Closed w Φ κ δ d → (∀ n ∈ w, ∀ y ∈ Φ, ZFSet.pair n y ∈ s → y ⊆ δ) ∧
    (∀ x ∈ δ, ∃ n ∈ w, ∃ y ∈ Φ, ZFSet.pair n y ∈ s ∧ x ∈ y) ∧
    ∀ n ∈ w, ∀ n' ∈ w, n' = insert n n → ∀ y ∈ Φ, ∀ z ∈ Φ, ZFSet.pair n y ∈ s →
      ZFSet.pair n' z ∈ s → ∀ v ∈ Φ, Code κ d y v → v ⊆ z)

private theorem delta0_good (w Φ κ δ d s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Good (ρ w) (ρ Φ) (ρ κ) (ρ δ) (ρ d) (ρ s)) :=
  (delta0_consec w Φ s (L := fun _ y z ↦ y ⊆ z) (PureDelta0.subset 1 0)).and
    (((PureDelta0.ball w (PureDelta0.mem 0 (δ + 1))).and (PureDelta0.ball Φ
      ((PureDelta0.subset 0 (δ + 1)).imp (PureDelta0.bex (Φ + 1) ((PureDelta0.subset 0 (δ + 2)).and
        (PureDelta0.ball (Φ + 2) ((delta0_code (κ + 3) (d + 3) 2 0).imp
          (PureDelta0.subset 0 1)))))))).imp
    ((PureDelta0.ball w (PureDelta0.ball (Φ + 1) ((PureDelta0.pair_mem 1 0 (s + 2)).imp
      (PureDelta0.subset 0 (δ + 2))))).and ((PureDelta0.ball δ (PureDelta0.bex (w + 1)
        (PureDelta0.bex (Φ + 2) ((PureDelta0.pair_mem 1 0 (s + 3)).and
          (PureDelta0.mem 2 0))))).and
      (delta0_consec w Φ s (L := fun ρ y z ↦ ∀ v ∈ ρ Φ, Code (ρ κ) (ρ d) y v → v ⊆ z)
        (PureDelta0.ball (Φ + 4) ((delta0_code (κ + 5) (d + 5) 2 0).imp
          (PureDelta0.subset 0 1)))))))

private theorem exists_good {Φ κ δ d : ZFSet.{u}} (hΦ : Φ ∈ M) (hΦf : IsFins (aleph1In M) Φ)
    (hκ : κ ∈ M) (hδ : δ ∈ aleph1In M) (hd : d ∈ M) :
    ∃ s ∈ funsIn M ZFSet.omega Φ, Good ZFSet.omega Φ κ δ d s := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hδM := trans aleph1In_mem hδ
  have hδs := isOrdinal_aleph1In.isTransitive _ hδ
  have h0Φ : ∅ ∈ Φ := (hΦf ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩
  by_cases hc : Closed ZFSet.omega Φ κ δ d
  swap
  · have h0 : ({∅} : ZFSet.{u}) ∈ M := singleton_mem (empty_mem M)
    refine ⟨ZFSet.prod ZFSet.omega {∅}, (mem_funsIn hw hΦ).mpr ⟨prod_mem hw h0, fun z hz ↦ ?_,
      fun n hn ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩, fun n _ n' _ _ y _ z _ hny _ ↦ ?_,
          fun h ↦ (hc h).elim⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hy ▸ h0Φ⟩
    · rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hny).2]
      exact ZFSet.empty_subset _
  obtain ⟨hωδ, hcl⟩ := hc
  obtain ⟨h, hh, hhf, hhs⟩ := hasSurjectionIn_of_hasInjectionIn hδM hw (hωδ _ ZFSet.omega_zero)
    (isCountableIn_of_mem_aleph1In hδ)
  let A := ZFSet.sep (fun y ↦ y ⊆ δ) Φ
  have hA : A ∈ M := sep_mem_of_definable (((PureDelta0.subset.{u} 0 1).toDefinable1 (M := M) [δ]
    (by simp [hδM])).of_iff fun _ _ ↦ Iff.rfl) hΦ
  obtain ⟨f, hf, hff, -, hfR⟩ := exists_sequence_of_definable (M := M) (a := ∅) hA
    (ZFSet.mem_sep.mpr ⟨h0Φ, ZFSet.empty_subset _⟩)
    (R := fun k x y ↦ x ⊆ y ∧ (∀ v ∈ Φ, Code κ d x v → v ⊆ y) ∧ ∀ ξ ∈ δ, ZFSet.pair k ξ ∈ h → ξ ∈ y)
    ((((PureDelta0.subset 1 2).and ((PureDelta0.ball 3 ((delta0_code 6 5 2 0).imp
      (PureDelta0.subset 0 3))).and (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
        (PureDelta0.mem 0 3))))).toDefinable3 (M := M) [Φ, d, κ, δ, h] (by
          simp [hΦ, hd, hκ, hδM, hh])).of_iff fun _ _ ↦ Iff.rfl) fun k hk x hx ↦ by
      obtain ⟨hx, hxδ⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨v, hv, hvδ, hvm⟩ := hcl x hx hxδ
      obtain ⟨ξ, hξ, hu⟩ := hhf.2 k hk
      have hξδ := (ZFSet.pair_mem_prod.mp (hhf.1 hξ)).2
      have hs : ∀ z ∈ insert ξ ({z | z ∈ x} ∪ {z | z ∈ v}), z ∈ δ := by
        rintro z (rfl | hz | hz)
        exacts [hξδ, hxδ hz, hvδ hz]
      obtain ⟨y, hy, hyS⟩ := hΦf.exists_eq (S := insert ξ ({z | z ∈ x} ∪ {z | z ∈ v}))
        ((((hΦf x).mp hx).2.union ((hΦf v).mp hv).2).insert ξ) fun z hz ↦ hδs (hs z hz)
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, fun z hz ↦ hs z ((hyS z).mp hz)⟩,
        fun z hz ↦ (hyS z).mpr (.inr (.inl hz)),
        fun v' hv' h' z hz ↦ (hyS z).mpr (.inr (.inr (hvm v' hv' h' hz))),
        fun ξ' _ h' ↦ (hyS ξ').mpr (.inl (hu ξ' h'))⟩
  have hfF := isFunction_of_isFunc hff
  have hfm {n y : ZFSet.{u}} (h : ZFSet.pair n y ∈ f) : y ∈ Φ ∧ y ⊆ δ :=
    ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hff.1 h)).2
  have hR {n n' y z : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (he : n' = insert n n)
      (hy : ZFSet.pair n y ∈ f) (hz : ZFSet.pair n' z ∈ f) := by
    have h := hfR n hn
    rw [← he, apply_eq_of_mem hfF hy, apply_eq_of_mem hfF hz] at h
    exact h
  refine ⟨f, (mem_funsIn hw hΦ).mpr ⟨hf, fun z hz ↦ ?_, hff.2⟩,
    fun n hn n' _ he y _ z _ hy hz ↦ (hR hn he hy hz).1, fun _ ↦ ⟨fun n _ y _ h ↦ (hfm h).2,
      fun x hx ↦ ?_, fun n hn n' _ he y _ z _ hy hz ↦ (hR hn he hy hz).2.1⟩⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hy⟩
  · obtain ⟨n, hnω, hn⟩ := hhs x hx
    have hn' := ZFSet.omega_succ hnω
    obtain ⟨y, hy, -⟩ := hff.2 n hnω
    obtain ⟨z, hz, -⟩ := hff.2 _ hn'
    exact ⟨_, hn', z, (hfm hz).1, hz, (hR hnω rfl hy hz).2.2 x hx hn⟩

/-- **Diamond gives the guessing principle.** -/
theorem existsGuessIn_of_diamondIn (hD : DiamondIn M) : ExistsGuessIn M := by
  obtain ⟨D, hD, hDf, -, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hW := aleph1In_mem (M := M)
  have hWo := isOrdinal_aleph1In (M := M)
  have hPW := powersetIn_mem hW
  obtain ⟨Φ, hΦd⟩ : ∃ Φ, Φ = b3FinSubsetsIn M (aleph1In M) := ⟨_, rfl⟩
  have hΦ : Φ ∈ M := hΦd ▸ b3FinSubsetsIn_mem hW
  have hΦf : IsFins (aleph1In M) Φ := hΦd ▸ isFins_b3FinSubsetsIn hW
  have hΦc : HasInjectionIn M Φ (aleph1In M) := hΦd ▸ b3_hasInjectionIn_finSubsetsIn hW hW
    isCardinalIn_aleph1In omega_subset_aleph1In (hasInjectionIn_refl hW)
  obtain ⟨ι, hι, hιf, hιi⟩ := hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
    omega_subset_aleph1In hΦ hΦ hΦc hΦc
  have hI := prod_mem hΦ hΦ
  let κ := ZFSet.pairSep (fun ξ p ↦ ZFSet.pair p ξ ∈ ι) (aleph1In M) (ZFSet.prod Φ Φ)
  have hκ : κ ∈ M := pairSep_mem (((PureDelta0.pair_mem.{u} 1 0 2).toDefinable2 (M := M) [ι] (by
    simp [hι])).of_iff fun _ _ ↦ Iff.rfl) hW hI
  have hκm {ξ y v : ZFSet.{u}} : Tr κ ξ y v ↔ ZFSet.pair (ZFSet.pair y v) ξ ∈ ι := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨ξ', -, p, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · obtain ⟨hp, hξ⟩ := ZFSet.pair_mem_prod.mp (hιf.1 h)
      exact ⟨ξ, hξ, _, hp, rfl, h⟩
  have hDp {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) : ZFSet.pair δ (apply D δ) ∈ D :=
    pair_apply_mem (isFunction_of_isFunc hDf) ((dom_eq_of_isFunc hDf).symm ▸ hδ)
  obtain ⟨σ, hσ, hσf, hσg⟩ := exists_selector_of_definable (M := M)
    (P := fun δ s ↦ ∃ d ∈ ran D, ZFSet.pair δ d ∈ D ∧ Good ZFSet.omega Φ κ δ d s) hW
    (funsIn_mem hw hΦ) (((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
      (delta0_good 4 5 6 1 0 2))).toDefinable2 (M := M) [D, ZFSet.omega, Φ, κ] (by
        simp [hD, hw, hΦ, hκ])).of_iff fun _ _ ↦ Iff.rfl) fun δ hδ ↦ by
      obtain ⟨s, hs, h⟩ := exists_good hΦ hΦf hκ hδ
        (trans hPW (apply_mem_codomain hDf hδ))
      exact ⟨s, hs, _, mem_ran.mpr ⟨δ, hDp hδ⟩, hDp hδ, h⟩
  have hσG {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) :
      Good ZFSet.omega Φ κ δ (apply D δ) (apply σ δ) := by
    obtain ⟨d, -, hd, h⟩ := hσg δ hδ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hDf) hd]
  have hσδ {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) :=
    ((mem_funsIn hw hΦ).mp (apply_mem_codomain hσf hδ)).2
  have hσp {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) : ZFSet.pair δ (apply σ δ) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hδ)
  let S := ZFSet.sep (fun q ↦ ∃ δ ∈ aleph1In M, ∃ p ∈ ZFSet.prod ZFSet.omega Φ, q = ZFSet.pair δ p ∧
    ∃ s ∈ ran σ, ZFSet.pair δ s ∈ σ ∧ p ∈ s) (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega Φ))
  have hwΦ := prod_mem hw hΦ
  have hS : S ∈ M := sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
    ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
      (PureDelta0.mem 1 0)))))).toDefinable1 (M := M) [aleph1In M, ZFSet.prod ZFSet.omega Φ, σ] (by
        simp [hW, hwΦ, hσ])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hW hwΦ)
  have hSm {δ n y : ZFSet.{u}} (hδ : δ ∈ aleph1In M) :
      Tr S δ n y ↔ ZFSet.pair n y ∈ apply σ δ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, δ', -, p, -, he, s, -, hs, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem (isFunction_of_isFunc hσf) hs]
    · have hp := (hσδ hδ).1 h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hp⟩, δ, hδ, _, hp, rfl, _, mem_ran.mpr ⟨δ, hσp hδ⟩,
        hσp hδ, h⟩
  obtain ⟨a, ha, hal, hai⟩ := exists_label (M := M)
  refine ⟨Φ, hΦ, S, hS, a, ha, hΦf, ⟨fun δ hδ n hn ↦ ?_, fun δ hδ n hn n' hn' he y hy z hz h h' ↦
    (hσG hδ).1 n hn n' hn' he y hy z hz ((hSm hδ).mp h) ((hSm hδ).mp h'), hal⟩, fun F hF hFf ↦ ?_⟩
  · obtain ⟨y, hy, hu⟩ := (hσδ hδ).2 n hn
    exact ⟨y, (ZFSet.pair_mem_prod.mp ((hσδ hδ).1 hy)).2, (hSm hδ).mpr hy,
      fun y' _ h ↦ hu y' ((hSm hδ).mp h)⟩
  have hFF := isFunction_of_isFunc hFf
  have hFp {y : ZFSet.{u}} (hy : y ∈ Φ) : ZFSet.pair y (apply F y) ∈ F :=
    pair_apply_mem hFF ((dom_eq_of_isFunc hFf).symm ▸ hy)
  -- ordinals which bound the values and their codes
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable (M := M)
    (P := fun y γ ↦ (∀ n ∈ ZFSet.omega, n ∈ γ) ∧ ∃ v ∈ Φ, ZFSet.pair y v ∈ F ∧ v ⊆ γ ∧
      Code κ γ y v) hΦ hW ((((PureDelta0.ball 2 (PureDelta0.mem 0 2)).and (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and ((PureDelta0.subset 0 2).and
          (delta0_code 6 2 1 0))))).toDefinable2 (M := M) [ZFSet.omega, Φ, F, κ] (by
            simp [hw, hΦ, hF, hκ])).of_iff fun _ _ ↦ Iff.rfl) fun y hy ↦ by
      have hv := apply_mem_codomain hFf hy
      have hvM := trans hΦ hv
      obtain ⟨hvW, hvf⟩ := (hΦf _).mp hv
      obtain ⟨ξ, hξ, -⟩ := hιf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hy, hv⟩)
      have hξW := (ZFSet.pair_mem_prod.mp (hιf.1 hξ)).2
      have h1 := singleton_mem (trans hW hξW)
      have h2 := union_mem h1 hvM
      obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := M)
        (A := ({ξ} ∪ apply F y) ∪ ZFSet.omega) (union_mem h2 hw) (fun x hx ↦ by
          rcases ZFSet.mem_union.mp hx with hx | hx
          · rcases ZFSet.mem_union.mp hx with hx | hx
            exacts [ZFSet.mem_singleton.mp hx ▸ hξW, hvW hx]
          · exact omega_subset_aleph1In hx)
        (isCountableIn_union h2 hw (isCountableIn_union h1 hvM
          (isCountableIn_of_isFiniteIn h1 (isFiniteIn_of_finite h1 (by simp)))
          (isCountableIn_of_isFiniteIn hvM (isFiniteIn_of_finite hvM hvf))) isCountableIn_omega)
      refine ⟨γ, hγ, fun n hn ↦ hb n (ZFSet.mem_union.mpr (.inr hn)), _, hv, hFp hy,
        fun x hx ↦ hb x (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hx)))), ξ,
          hb ξ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_singleton.mpr rfl))))), hκm.mpr hξ⟩
  obtain ⟨C, hC, hCc, hCh⟩ := exists_club hΦ hΦf hh hhf
  let X := ZFSet.sep (fun ξ ↦ ∃ y ∈ Φ, ∃ v ∈ Φ, ZFSet.pair y v ∈ F ∧ Tr κ ξ y v) (aleph1In M)
  have hX : X ∈ M := sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 2
    ((PureDelta0.pair_mem 1 0 4).and (delta0_tr 5 2 1 0)))).toDefinable1 (M := M) [Φ, F, κ] (by
      simp [hΦ, hF, hκ])).of_iff fun _ _ ↦ Iff.rfl) hW
  obtain ⟨δ, hδ, hδC⟩ := (hDg X ((mem_powersetIn hW).mpr ⟨hX, ZFSet.sep_subset⟩)).2 C hC hCc
  obtain ⟨hδW, hDδ⟩ := ZFSet.mem_sep.mp hδ
  have hδo := hWo.mem hδW
  have hbd {y : ZFSet.{u}} (hy : y ∈ Φ) (hyδ : y ⊆ δ) : (∀ n ∈ ZFSet.omega, n ∈ δ) ∧
      apply F y ⊆ δ ∧ Code κ (apply D δ) y (apply F y) := by
    have hγ := hCh δ hδC y hy hyδ
    have hγδ := hδo.isTransitive _ hγ
    obtain ⟨h₁, v, hv, hyv, h₂, ξ, hξ, h₃⟩ := hhs y hy
    obtain rfl := apply_eq_of_mem hFF hyv
    refine ⟨fun n hn ↦ hγδ (h₁ n hn), fun x hx ↦ hγδ (h₂ hx), ξ, ?_, h₃⟩
    rw [hDδ]
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hWo.isTransitive _ hδW (hγδ hξ), y, hy, _, hv,
      hyv, h₃⟩, hγδ hξ⟩
  have hcode {y v : ZFSet.{u}} (h : Code κ (apply D δ) y v) : v = apply F y := by
    obtain ⟨ξ, hξ, h⟩ := h
    rw [hDδ] at hξ
    obtain ⟨-, y', -, v', -, hyv, h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hξ).1
    have hp := ZFSet.pair_mem_prod.mp (hιf.1 (hκm.mp h))
    have hp' := ZFSet.pair_mem_prod.mp (hιf.1 (hκm.mp h'))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      (hιi _ hp.1 _ hp'.1 _ hp.2 (hκm.mp h) (hκm.mp h'))
    exact (apply_eq_of_mem hFF hyv).symm
  have h0Φ : ∅ ∈ Φ := (hΦf ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩
  have hω := (hbd h0Φ (ZFSet.empty_subset _)).1
  obtain ⟨h₁, h₂, h₃⟩ := (hσG hδW).2 ⟨hω, fun y hy hyδ ↦ ⟨_, apply_mem_codomain hFf hy,
    (hbd hy hyδ).2.1, fun v' _ h ↦ hcode h ▸ fun _ h ↦ h⟩⟩
  refine ⟨δ, hδW, hω, fun n hn y hy h x hx ↦ h₁ n hn y hy ((hSm hδW).mp h) hx, fun x hx ↦ ?_,
    fun l hl m hm ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, h, hxy⟩ := h₂ x hx
    exact ⟨n, hn, y, hy, (hSm hδW).mpr h, hxy⟩
  · obtain ⟨n, hn, hmn, hnl⟩ := hai l hl m hm
    have hn' := ZFSet.omega_succ hn
    obtain ⟨y, hy, -⟩ := (hσδ hδW).2 n hn
    obtain ⟨z, hz, -⟩ := (hσδ hδW).2 _ hn'
    have hyΦ := (ZFSet.pair_mem_prod.mp ((hσδ hδW).1 hy)).2
    have hzΦ := (ZFSet.pair_mem_prod.mp ((hσδ hδW).1 hz)).2
    have hv := apply_mem_codomain hFf hyΦ
    exact ⟨n, hn, hmn, hnl, y, hyΦ, z, hzΦ, (hSm hδW).mpr hy, ⟨_, hn', rfl, (hSm hδW).mpr hz⟩, _,
      hv, hFp hyΦ, h₃ n hn _ hn' rfl y hyΦ z hzΦ hy hz _ hv (hbd hyΦ (h₁ n hn y hyΦ hy)).2.2⟩

end TopologyByExample.Forcing.Runs
