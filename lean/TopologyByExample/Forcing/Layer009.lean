/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer008

/-!
# `TopologyByExample.Forcing.Layer009`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Internal.Axioms
section _Consolidated_001

/-!
# Internal Set-Theoretic Axioms inside a Transitive Model `M`

This file defines higher alephs (`alephNatIn`, `aleph3In`, `alephOmegaIn`) and internal
formulations of all 12 set-theoretic axioms used across `TopologyByExample` inside any
`[TransitiveModel M]`:

* Cardinal arithmetic: `CHIn` (from `Cardinals.lean`), `GCHIn`, `ContinuumEqAleph2In`,
  `ContinuumGtAleph2In`, `ContinuumGeAlephOmegaIn`, `PowerContinuumGeAlephOmegaIn`,
  `PowerAleph1EqContinuumIn`.
* Cardinal characteristics of the continuum: `BoundingNumberEqAleph1In` (`𝔟 = ℵ₁`),
  `TowerNumberEqAleph1In` (`𝔱 = ℵ₁`), `TowerNumberEqContinuumIn` (`𝔱 = 𝔠`).
* Combinatorial principles on `ω₁`: `IsClubIn`, `IsStationaryIn`, `DiamondIn` (`♢`),
  `DiamondStarIn` (`♢*`), `ClubGuessingStarIn` (`♣*`), `ExistsBinarySouslinTreeIn`.

It also proves the elementary ZFC implications between these predicates inside any
`[TransitiveModel M]` (e.g., `GCH` implies `CH` and the negations of the large-continuum
axioms; `CH` implies `𝔟 = ℵ₁` and `𝔱 = 𝔠`; `♢` implies `CH`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Characterization of Cardinal Successors and Higher Alephs -/

/-- Uniqueness characterization of `cardSuccIn M a`: the unique ordinal `κ` that does not inject
into `a` in `M`, while every `α ∈ κ` injects into `a` in `M`. -/
theorem eq_cardSuccIn_of_char {a κ : ZFSet.{u}} (ha : a ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hno : ¬ HasInjectionIn M κ a) (hmem : ∀ α ∈ κ, HasInjectionIn M α a) :
    κ = cardSuccIn M a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
  · exact (hno (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
  · exact heq
  · exact (not_hasInjectionIn_cardSuccIn ha (hmem _ hgt)).elim

/-- Definability of the cardinal successor operation `κ = cardSuccIn M a`. -/
theorem definable2_cardSuccIn :
    Definable2 M (fun a κ => κ = cardSuccIn M a) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hInj : Definable2 M (fun x y => HasInjectionIn M x y) :=
    DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 1 2 0).toDefinable
  have hChar : Definable2 M (fun a κ =>
      ZFSet.IsOrdinal κ ∧ ¬ HasInjectionIn M κ a ∧ ∀ α ∈ κ, HasInjectionIn M α a) :=
    ((Delta0Pred.isOrdinal hTrans hNe 1).toDefinable.and
      ((hInj.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not.and
        (DefinablePred.ball hTrans 1
          (hInj.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hChar.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨hord, hno, hmem⟩
    exact eq_cardSuccIn_of_char (hρ 0) hord hno hmem
  · intro heq
    rw [heq]
    exact ⟨isOrdinal_cardSuccIn (hρ 0), not_hasInjectionIn_cardSuccIn (hρ 0),
      fun _ hα => hasInjectionIn_of_mem_cardSuccIn (hρ 0) hα⟩

/-- The `n`-th infinite aleph `ℵ_n^M` inside `M`, defined by meta-level recursion on `n : ℕ`. -/
def alephNatIn (M : Set ZFSet.{u}) [TransitiveModel M] : ℕ → ZFSet.{u}
  | 0 => ZFSet.omega
  | n + 1 => cardSuccIn M (alephNatIn M n)

theorem alephNatIn_zero : alephNatIn M 0 = ZFSet.omega := rfl
theorem alephNatIn_one : alephNatIn M 1 = aleph1In M := rfl
theorem alephNatIn_two : alephNatIn M 2 = aleph2In M := rfl

/-- `ω₃^M`: the cardinal successor of `ω₂^M` inside `M`. -/
def aleph3In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  alephNatIn M 3

theorem alephNatIn_mem (n : ℕ) : alephNatIn M n ∈ M := by
  induction n with
  | zero => exact TransitiveModel.omega_mem
  | succ n ih => exact cardSuccIn_mem ih

theorem isOrdinal_alephNatIn (n : ℕ) : ZFSet.IsOrdinal (alephNatIn M n) := by
  induction n with
  | zero => exact isOrdinal_omega
  | succ n _ => exact isOrdinal_cardSuccIn (alephNatIn_mem n)

theorem isCardinalIn_alephNatIn (n : ℕ) : IsCardinalIn M (alephNatIn M n) := by
  induction n with
  | zero =>
    refine ⟨isOrdinal_omega, fun α hα ⟨f, _, hfinj⟩ => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hα
    -- `zfNat (k + 1) ⊆ ω` injects into `zfNat k`, impossible by `Fin` pigeonhole!
    have hsub : zfNat.{u} (k + 1) ⊆ ZFSet.omega := fun z hz =>
      isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega (k + 1))
    have hmap : ∀ i : Fin (k + 1), ∃ j : Fin k,
        apply f (zfNat.{u} i.val) = zfNat.{u} j.val := by
      intro i
      have hi : zfNat.{u} i.val ∈ ZFSet.omega := zfNat_mem_omega i.val
      have hmem : apply f (zfNat.{u} i.val) ∈ zfNat.{u} k := apply_mem_codomain hfinj.1 hi
      obtain ⟨m, hm⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmem (zfNat_mem_omega k))
      exact ⟨⟨m, zfNat_mem_iff.mp (hm ▸ hmem)⟩, hm⟩
    let φ : Fin (k + 1) → Fin k := fun i => Classical.choose (hmap i)
    have hφ : Function.Injective φ := fun i₁ i₂ heq => by
      have h1 := Classical.choose_spec (hmap i₁)
      have h2 := Classical.choose_spec (hmap i₂)
      have happ : apply f (zfNat.{u} i₁.val) = apply f (zfNat.{u} i₂.val) := by
        rw [h1, h2]; change zfNat.{u} (φ i₁).val = zfNat.{u} (φ i₂).val; rw [heq]
      exact Fin.ext (zfNat_injective (hfinj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) happ))
    have hcard := Fintype.card_le_of_injective φ hφ
    simp only [Fintype.card_fin] at hcard
    omega
  | succ n _ => exact isCardinalIn_cardSuccIn (alephNatIn_mem n)

theorem alephNatIn_mem_succ (n : ℕ) : alephNatIn M n ∈ alephNatIn M (n + 1) :=
  mem_cardSuccIn_of_isOrdinal (alephNatIn_mem n) (isOrdinal_alephNatIn n)

theorem alephNatIn_mem_of_lt {m n : ℕ} (h : m < n) : alephNatIn M m ∈ alephNatIn M n := by
  induction n with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
    · exact (isOrdinal_alephNatIn (k + 1)).isTransitive.mem_trans (ih hlt) (alephNatIn_mem_succ k)
    · exact alephNatIn_mem_succ m

theorem omega_subset_alephNatIn (n : ℕ) : ZFSet.omega.{u} ⊆ alephNatIn M n := by
  cases n with
  | zero => exact fun _ h => h
  | succ n =>
    exact (isOrdinal_alephNatIn (n + 1)).isTransitive _
      (alephNatIn_mem_of_lt (m := 0) (n := n + 1) (by omega))

theorem aleph3In_mem : aleph3In M ∈ M := alephNatIn_mem 3
theorem isOrdinal_aleph3In : ZFSet.IsOrdinal (aleph3In M) := isOrdinal_alephNatIn 3
theorem isCardinalIn_aleph3In : IsCardinalIn M (aleph3In M) := isCardinalIn_alephNatIn 3

/-- Recursive step defining the sequence `n ↦ ℵ_n^M` on `ω` via `wfRec`. -/
def alephSeqStep (M : Set ZFSet.{u}) [TransitiveModel M] (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then ZFSet.omega
  else if h : ∃ k ∈ n, n = insert k k then
    cardSuccIn M (apply r (Classical.choose h))
  else ∅

private theorem alephSeqStep_zero (r : ZFSet.{u}) : alephSeqStep M ∅ r = ZFSet.omega := by
  unfold alephSeqStep; simp only [↓reduceIte]

private theorem alephSeqStep_succ {k r : ZFSet.{u}} :
    alephSeqStep M (insert k k) r = cardSuccIn M (apply r k) := by
  have hne : insert k k ≠ (∅ : ZFSet.{u}) := fun h =>
    ZFSet.notMem_empty k (h ▸ ZFSet.mem_insert k k)
  have hex : ∃ k' ∈ insert k k, insert k k = insert k' k' := ⟨k, ZFSet.mem_insert k k, rfl⟩
  unfold alephSeqStep
  split_ifs with h1
  · exact (hne h1).elim
  · have hkeq : Classical.choose hex = k := by
      have hspec := (Classical.choose_spec hex).2
      have h1' : Classical.choose hex ∈ insert k k := (Classical.choose_spec hex).1
      have h2' : k ∈ insert (Classical.choose hex) (Classical.choose hex) :=
        hspec ▸ ZFSet.mem_insert k k
      rcases ZFSet.mem_insert_iff.mp h1' with heq | hlt1
      · exact heq
      · rcases ZFSet.mem_insert_iff.mp h2' with heq | hlt2
        · exact heq.symm
        · exact (ZFSet.mem_asymm hlt1 hlt2).elim
    rw [hkeq]

private theorem definable3_alephSeqStep :
    Definable3 M (fun n r y => y = alephSeqStep M n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSucc : Definable2 M (fun a κ => κ = cardSuccIn M a) := definable2_cardSuccIn
  have hC1 : DefinablePred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = ZFSet.omega) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).and
      ((Delta0Pred.eq hNe 3 0).spec hW)).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC3 : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧ ρ 2 = ∅) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.and
      ((Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)).not.and
        (Delta0Pred.isEmpty hTrans hNe 2))).toDefinable
  have hApp : Definable3 M (fun r k w => w = apply r k) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
        (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) := by
      have hA : Delta0Pred M (fun ρ =>
          ∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ y ∈ u, p = ZFSet.pair (ρ 1) y ∧ z ∈ y) :=
        Delta0Pred.ball hTrans 2 (Delta0Pred.bex hTrans 1 (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0 ((Delta0Pred.isPair hTrans hNe 5 0 2).and
            (Delta0Pred.mem hNe 3 0)))))
      have hB : Delta0Pred M (fun ρ =>
          ∀ p ∈ ρ 0, ∀ u ∈ p, ∀ y ∈ u, p = ZFSet.pair (ρ 1) y → ∀ z ∈ y, z ∈ ρ 2) :=
        Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
          ((Delta0Pred.isPair hTrans hNe 4 0 2).imp
            (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)))))
      exact (hA.and hB).of_iff fun ρ _ => by
        refine and_congr (forall_congr' fun z => imp_congr_right fun _ => ?_) ?_
        · constructor
          · rintro ⟨p, hpr, _, _, y, _, rfl, hzy⟩
            exact ⟨y, mem_ran.mpr ⟨ρ 1, hpr⟩, hpr, hzy⟩
          · rintro ⟨y, _, hky, hzy⟩
            exact ⟨ZFSet.pair (ρ 1) y, hky, {ρ 1, y}, ZFSet.mem_pair.mpr (Or.inr rfl), y,
              ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzy⟩
        · constructor
          · intro h y _ hky z hzy
            exact h (ZFSet.pair (ρ 1) y) hky {ρ 1, y} (ZFSet.mem_pair.mpr (Or.inr rfl)) y
              (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl z hzy
          · intro h p hpr _ _ y _ hpeq z hzy
            exact h y (mem_ran.mpr ⟨ρ 1, hpeq ▸ hpr⟩) (hpeq ▸ hpr) z hzy
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩
      ext z
      rw [apply, ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨y, hyran, hky, hzy⟩ := hf z hz
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyran, hky⟩, hzy⟩
      · rintro ⟨y, hysep, hzy⟩
        obtain ⟨hyran, hky⟩ := ZFSet.mem_sep.mp hysep
        exact hb y hyran hky z hzy
    · intro heq
      rw [heq]
      refine ⟨fun z hz => ?_, fun y hyran hky z hzy => ?_⟩
      · obtain ⟨y, hysep, hzy⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hyran, hky⟩ := ZFSet.mem_sep.mp hysep
        exact ⟨y, hyran, hky, hzy⟩
      · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyran, hky⟩, hzy⟩
  have hC2' : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        ∃ w ∈ M, w = apply (ρ 1) k ∧ ρ 2 = cardSuccIn M w) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.toDefinable.and
      (DefinablePred.bex hTrans 0
        ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and
          (DefinablePred.ex
            ((hApp.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).and
              (hSucc.reindex (fun | 0 => 0 | 1 => 4 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hC1.or (hC2'.or hC3)).of_iff fun ρ hρ => ?_
  unfold alephSeqStep
  dsimp only
  split_ifs with h0 hex
  · simp only [h0, true_and, ne_eq, not_true_eq_false, ZFSet.notMem_empty, ↓existsAndEq, false_and,
      exists_const, and_self, not_false_eq_true, or_self, or_false]
  · have huniq : ∀ k₁ k₂, k₁ ∈ ρ 0 → ρ 0 = insert k₁ k₁ →
        k₂ ∈ ρ 0 → ρ 0 = insert k₂ k₂ → k₁ = k₂ := by
      intro k₁ k₂ _ heq1 _ heq2
      have h12 : k₁ ∈ insert k₂ k₂ := heq2 ▸ (heq1 ▸ ZFSet.mem_insert k₁ k₁)
      have h21 : k₂ ∈ insert k₁ k₁ := heq1 ▸ (heq2 ▸ ZFSet.mem_insert k₂ k₂)
      rcases ZFSet.mem_insert_iff.mp h12 with h | h
      · exact h
      · rcases ZFSet.mem_insert_iff.mp h21 with h' | h'
        · exact h'.symm
        · exact (ZFSet.mem_asymm h h').elim
    constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, w, _, rfl, hy⟩ | ⟨_, hno, _⟩)
      · exact (h0 h0').elim
      · have hkc := huniq k (Classical.choose hex) hkn hkeq
          (Classical.choose_spec hex).1 (Classical.choose_spec hex).2
        rw [← hkc]; exact hy
      · exact (hno hex).elim
    · intro hy
      right; left
      refine ⟨h0, Classical.choose hex, (Classical.choose_spec hex).1,
        (Classical.choose_spec hex).2, apply (ρ 1) (Classical.choose hex),
        apply_mem (hρ 1) (hTrans (hρ 0) (Classical.choose_spec hex).1), rfl, hy⟩
  · constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, _⟩ | ⟨_, _, hy⟩)
      · exact (h0 h0').elim
      · exact (hex ⟨k, hkn, hkeq⟩).elim
      · exact hy
    · intro hy; exact Or.inr (Or.inr ⟨h0, hex, hy⟩)

/-- The internal sequence `n ↦ ℵ_n^M` on `ω`, constructed via `wfRecGraph` inside `M`. -/
def alephSeqIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  wfRecGraph (alephSeqStep M) ZFSet.omega

theorem alephSeqIn_mem : alephSeqIn M ∈ M := by
  have hGM : ∀ x ∈ M, ∀ r ∈ M, alephSeqStep M x r ∈ M := by
    intro n hn r hr
    unfold alephSeqStep
    split_ifs with h0 hex
    · exact TransitiveModel.omega_mem
    · exact cardSuccIn_mem (apply_mem hr (TransitiveModel.trans hn (Classical.choose_spec hex).1))
    · exact TransitiveModel.empty_mem M
  obtain ⟨f, hfM, haf, hdom⟩ :=
    exists_wfRecApprox_mem hGM definable3_alephSeqStep TransitiveModel.omega_mem
  have heq : alephSeqIn M = restrict f ZFSet.omega := by
    ext p
    rw [alephSeqIn, mem_wfRecGraph, mem_restrict]
    constructor
    · rintro ⟨n, hn, rfl⟩
      have hndom : n ∈ dom f := haf.2.1.mem_trans hn hdom
      exact ⟨haf.apply_eq hndom ▸ pair_apply_mem haf.1 hndom, n, hn, wfRec (alephSeqStep M) n, rfl⟩
    · rintro ⟨hpf, n, hn, w, rfl⟩
      have hndom : n ∈ dom f := haf.2.1.mem_trans hn hdom
      have hweq : w = wfRec (alephSeqStep M) n :=
        (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hndom)
      exact ⟨n, hn, hweq ▸ rfl⟩
  rw [heq]
  exact restrict_mem hfM TransitiveModel.omega_mem

theorem isFunction_alephSeqIn : IsFunction (alephSeqIn M) := by
  refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
  · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
  · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
    obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    rfl

theorem dom_alephSeqIn : dom (alephSeqIn M) = ZFSet.omega := by
  ext n; rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨n', hn', hpair⟩ := mem_wfRecGraph.mp hy
    exact (ZFSet.pair_inj.mp hpair).1 ▸ hn'
  · intro hn
    exact ⟨wfRec (alephSeqStep M) n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩

theorem apply_alephSeqIn_zfNat (n : ℕ) :
    apply (alephSeqIn M) (zfNat.{u} n) = alephNatIn M n := by
  have happ : ∀ k : ℕ, apply (alephSeqIn M) (zfNat.{u} k) = wfRec (alephSeqStep M) (zfNat.{u} k) :=
    fun k => apply_eq_of_mem isFunction_alephSeqIn
      (mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, rfl⟩)
  rw [happ n]
  induction n with
  | zero =>
    change wfRec (alephSeqStep M) ∅ = ZFSet.omega
    rw [wfRec_eq, alephSeqStep_zero]
  | succ n ih =>
    have hsn : zfNat.{u} (n + 1) = insert (zfNat.{u} n) (zfNat.{u} n) := rfl
    rw [hsn, wfRec_eq, alephSeqStep_succ]
    have hFn : IsFunction (wfRecGraph (alephSeqStep M) (insert (zfNat.{u} n) (zfNat.{u} n))) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨x, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨x, _, rfl⟩
      · obtain ⟨x₁, _, h1⟩ := mem_wfRecGraph.mp h1
        obtain ⟨x₂, _, h2⟩ := mem_wfRecGraph.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    have hval : apply (wfRecGraph (alephSeqStep M) (insert (zfNat.{u} n) (zfNat.{u} n)))
        (zfNat.{u} n) = wfRec (alephSeqStep M) (zfNat.{u} n) :=
      apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, ZFSet.mem_insert _ _, rfl⟩)
    rw [hval, ih]
    rfl

/-- `ℵ_ω^M = ⋃_{n ∈ ω} ℵ_n^M`: the supremum of the finite alephs inside `M`. -/
def alephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sUnion (ran (alephSeqIn M))

theorem alephOmegaIn_mem : alephOmegaIn M ∈ M :=
  TransitiveModel.sUnion_mem (ran_mem alephSeqIn_mem)

theorem mem_alephOmegaIn_iff {x : ZFSet.{u}} :
    x ∈ alephOmegaIn M ↔ ∃ n : ℕ, x ∈ alephNatIn M n := by
  unfold alephOmegaIn
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨κ, hκran, hxκ⟩
    obtain ⟨w, hwκ⟩ := mem_ran.mp hκran
    have hww : w ∈ ZFSet.omega := dom_alephSeqIn (M := M) ▸ mem_dom.mpr ⟨κ, hwκ⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hww
    have hκeq : κ = alephNatIn M n :=
      (apply_eq_of_mem isFunction_alephSeqIn hwκ).symm.trans (apply_alephSeqIn_zfNat n)
    exact ⟨n, hκeq ▸ hxκ⟩
  · rintro ⟨n, hxn⟩
    refine ⟨alephNatIn M n, ?_, hxn⟩
    rw [← apply_alephSeqIn_zfNat n]
    exact mem_ran.mpr ⟨zfNat.{u} n,
      pair_apply_mem isFunction_alephSeqIn (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega n)⟩

theorem alephNatIn_subset_alephOmegaIn (n : ℕ) : alephNatIn M n ⊆ alephOmegaIn M :=
  fun _ hx => mem_alephOmegaIn_iff.mpr ⟨n, hx⟩

theorem alephNatIn_mem_alephOmegaIn (n : ℕ) : alephNatIn M n ∈ alephOmegaIn M :=
  mem_alephOmegaIn_iff.mpr ⟨n + 1, alephNatIn_mem_succ n⟩

theorem isOrdinal_alephOmegaIn : ZFSet.IsOrdinal (alephOmegaIn M) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
  · obtain ⟨n, hxn⟩ := mem_alephOmegaIn_iff.mp hx
    exact mem_alephOmegaIn_iff.mpr ⟨n, (isOrdinal_alephNatIn n).isTransitive.mem_trans hy hxn⟩
  · obtain ⟨n, hxn⟩ := mem_alephOmegaIn_iff.mp hx
    exact (isOrdinal_alephNatIn n).mem hxn

theorem isCardinalIn_alephOmegaIn : IsCardinalIn M (alephOmegaIn M) := by
  refine ⟨isOrdinal_alephOmegaIn, fun α hα hinj => ?_⟩
  obtain ⟨n, hαn⟩ := mem_alephOmegaIn_iff.mp hα
  have hsub : alephNatIn M (n + 1) ⊆ alephOmegaIn M := alephNatIn_subset_alephOmegaIn (n + 1)
  have hinj1 : HasInjectionIn M (alephNatIn M (n + 1)) (alephNatIn M n) :=
    hasInjectionIn_trans (alephNatIn_mem (n + 1)) (TransitiveModel.trans alephOmegaIn_mem hα)
      (alephNatIn_mem n)
      (hasInjectionIn_trans (alephNatIn_mem (n + 1)) alephOmegaIn_mem
        (TransitiveModel.trans alephOmegaIn_mem hα)
        (hasInjectionIn_of_subset (alephNatIn_mem (n + 1)) hsub) hinj)
      (hasInjectionIn_of_subset (TransitiveModel.trans alephOmegaIn_mem hα)
        ((isOrdinal_alephNatIn n).isTransitive _ hαn))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem n) hinj1

/-! ### Cardinal Arithmetic Axioms inside `M` -/

/-- The Generalized Continuum Hypothesis inside `M`: for every infinite cardinal `κ ∈ M`,
`𝒫^M(κ)` injects into `(κ^+)^M`. -/
def GCHIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ⊆ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M κ) (cardSuccIn M κ)

/-- `𝔠 = ℵ₂` inside `M`: `ω₂^M` and `𝒫^M(ω)` inject into each other inside `M`. -/
def ContinuumEqAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ₂ < 𝔠` inside `M`: `𝒫^M(ω)` does not inject into `ω₂^M` inside `M` (equivalently,
`ω₃^M` injects into `𝒫^M(ω)`). -/
def ContinuumGtAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ_ω ≤ 𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(ω)` inside `M`. -/
def ContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M ZFSet.omega)

/-- `ℵ_ω ≤ 2^𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(𝒫^M(ω))` inside `M`. -/
def PowerContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M)
    (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))

/-- `2^{ℵ₁} = 𝔠` inside `M`: `𝒫^M(ω₁^M)` injects into `𝒫^M(ω)` inside `M` (the reverse injection
always holds in ZFC since `ω ⊆ ω₁^M`). -/
def PowerAleph1EqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M))
    (TransitiveModel.powersetIn M ZFSet.omega)

/-! ### Cardinal Characteristics `𝔟` and `𝔱` inside `M` -/

/-- The space `ω^ω` of functions `ω → ω` inside `M`. -/
def omegaFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_omegaFunsIn {f : ZFSet.{u}} :
    f ∈ omegaFunsIn M ↔ f ∈ M ∧ ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
  unfold omegaFunsIn
  rw [ZFSet.mem_sep,
    TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)]
  exact ⟨fun ⟨⟨hfM, _⟩, hf⟩ => ⟨hfM, hf⟩, fun ⟨hfM, hf⟩ => ⟨⟨hfM, hf.1⟩, hf⟩⟩

theorem omegaFunsIn_mem : omegaFunsIn M ∈ M := by
  unfold omegaFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP : Definable1 M (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :=
    (((Delta0Pred.isFunc hTrans hNe 1 0 2).spec hW).spec hW).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW hW))

/-- Eventual domination `f ≤* g` on `ω^ω`: there exists `N ∈ ω` such that `f(n) ≤ g(n)` (i.e.,
`f(n) ⊆ g(n)`) for all `n ∈ ω` with `N ⊆ n`. -/
def EventuallyLe (f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → apply f n ⊆ apply g n

/-- `F` is an unbounded family in `(ω^ω, ≤*)` inside `M`. -/
def IsUnboundedIn (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  F ⊆ omegaFunsIn M ∧ ∀ g ∈ omegaFunsIn M, ∃ f ∈ F, ¬ EventuallyLe f g

/-- `𝔟 = ℵ₁` inside `M`: there is an unbounded family in `ω^ω` of size `≤ ℵ₁` (since `ℵ₁ ≤ 𝔟`
always holds in ZFC). -/
def BoundingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧ IsUnboundedIn M F

/-- `a ⊆ ω` is infinite (cofinal in `ω`). -/
def IsInfiniteSubOmega (a : ZFSet.{u}) : Prop :=
  a ⊆ ZFSet.omega ∧ ∀ N ∈ ZFSet.omega, ∃ n ∈ a, N ∈ n

/-- Almost containment `a ⊆* b` for subsets of `ω`: `a \ b` is bounded in `ω`. -/
def AlmostSubset (a b : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ a, N ∈ n → n ∈ b

/-- `T` is a tower of ordinal length `κ` inside `M`: a strictly almost-decreasing `κ`-indexed
family of infinite subsets of `ω` with no infinite pseudo-intersection in `M`. -/
def IsTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ T : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧
  ZFSet.IsFunc κ (TransitiveModel.powersetIn M ZFSet.omega) T ∧
  (∀ α ∈ κ, IsInfiniteSubOmega (apply T α)) ∧
  (∀ α ∈ κ, ∀ β ∈ κ, α ∈ β →
    AlmostSubset (apply T β) (apply T α) ∧ ¬ AlmostSubset (apply T α) (apply T β)) ∧
  (∀ S ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega S →
    ∃ α ∈ κ, ¬ AlmostSubset S (apply T α))

/-- `𝔱 = ℵ₁` inside `M`: there exists a tower of length `ω₁^M` in `M` (since every tower has
uncountable length in ZFC). -/
def TowerNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsTowerIn M (aleph1In M) T

/-- `𝔱 = 𝔠` inside `M`: every tower in `M` has length at least `|𝒫^M(ω)|` (since `𝔱 ≤ 𝔠` always
holds in ZFC). -/
def TowerNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ → (∃ T ∈ M, IsTowerIn M κ T) →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ

/-! ### Combinatorial Principles on `ω₁` inside `M` -/

/-- `C` is a closed unbounded (club) subset of `ω₁^M`. -/
def IsClubIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : Prop :=
  C ⊆ aleph1In M ∧
  (∀ α ∈ aleph1In M, ∃ β ∈ C, α ∈ β) ∧
  (∀ α ∈ aleph1In M, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C)

/-- `S` is a stationary subset of `ω₁^M` inside `M`. -/
def IsStationaryIn (M : Set ZFSet.{u}) [TransitiveModel M] (S : ZFSet.{u}) : Prop :=
  S ⊆ aleph1In M ∧ ∀ C ∈ M, IsClubIn M C → ∃ α ∈ S, α ∈ C

/-- Jensen's diamond principle `♢` on `ω₁^M` inside `M`. -/
def DiamondIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D ∧
    (∀ α ∈ aleph1In M, apply D α ⊆ α) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M),
      IsStationaryIn M (ZFSet.sep (fun α => apply D α = A ∩ α) (aleph1In M))

/-- Jensen's `♢*` principle on `ω₁^M` inside `M`: countable guessing families catching every
subset of `ω₁^M` on a club. -/
def DiamondStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M,
    ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A ∧
    (∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α) ∧
    ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, X ∩ α ∈ apply A α

/-- `L` is a strictly increasing cofinal `ω`-ladder into the nonzero limit ordinal `α`. -/
def IsLadder (α L : ZFSet.{u}) : Prop :=
  IsLimitOrdinal α ∧
  ZFSet.IsFunc ZFSet.omega α L ∧
  (∀ n ∈ ZFSet.omega, apply L n ∈ apply L (insert n n)) ∧
  (∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply L n)

/-- Good's club-guessing-star principle `♣*` on `ω₁^M` inside `M`: a ladder system hitting every
uncountable subset of `ω₁^M` cofinally on a club of limit stages. -/
def ClubGuessingStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ L ∈ M,
    (∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α)) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M), ¬ IsCountableIn M A →
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C,
        IsLimitOrdinal α ∧
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧ apply (apply L α) n ∈ A

/-- `T` is a normal binary Souslin tree of height `ω₁^M` inside `M`: a nonempty set of binary
sequences `t : α → 2` (`α < ω₁^M`) closed under initial segments, with binary splitting,
normality (extending to every higher countable level), and no uncountable antichains in `M`. -/
def IsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) ∧
  T ≠ ∅ ∧
  (∀ t ∈ T, ∀ β ∈ dom t,
    ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t ∈ T) ∧
  (∀ t ∈ T, ∀ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ T) ∧
  (∀ t ∈ T, ∀ β ∈ aleph1In M, dom t ⊆ β → ∃ s ∈ T, dom s = β ∧ t ⊆ s) ∧
  (∀ A ∈ M, A ⊆ T → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) → IsCountableIn M A)

/-- Existence of a normal binary Souslin tree inside `M`. -/
def ExistsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsBinarySouslinTreeIn M T

/-! ### Elementary ZFC Implications inside `[TransitiveModel M]` -/

/-- `GCH` implies `CH`. -/
theorem gchIn_implies_chIn (h : GCHIn M) : CHIn M :=
  h ZFSet.omega TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0) (fun _ hx => hx)

/-- `CH` implies `¬ (𝔠 = ℵ₂)`. -/
theorem chIn_implies_not_continuumEqAleph2In (hCH : CHIn M) : ¬ ContinuumEqAleph2In M := by
  rintro ⟨hinj, _⟩
  exact not_hasInjectionIn_aleph2In_aleph1In
    (hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem hinj hCH)

/-- `CH` implies `¬ (ℵ₂ < 𝔠)`. -/
theorem chIn_implies_not_continuumGtAleph2In (hCH : CHIn M) : ¬ ContinuumGtAleph2In M := by
  intro hgt
  exact hgt (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem aleph2In_mem hCH
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))

/-- `CH` implies `¬ (ℵ_ω ≤ 𝔠)`. -/
theorem chIn_implies_not_continuumGeAlephOmegaIn (hCH : CHIn M) : ¬ ContinuumGeAlephOmegaIn M := by
  intro hge
  have h1 : HasInjectionIn M (aleph2In M) (aleph1In M) :=
    hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph2In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 2))) hge)
      hCH
  exact not_hasInjectionIn_aleph2In_aleph1In h1

/-- `CH` implies `¬ (2^{ℵ₁} = 𝔠)` by Cantor's theorem (`|𝒫(ω₁)| > ℵ₁ = 𝔠`). -/
theorem chIn_implies_not_powerAleph1EqContinuumIn (hCH : CHIn M) :
    ¬ PowerAleph1EqContinuumIn M := by
  intro heq
  have hinj : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem heq hCH
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  exact not_hasSurjectionIn_powersetIn aleph1In_mem
    (hasSurjectionIn_of_hasInjectionIn (TransitiveModel.powersetIn_mem aleph1In_mem)
      aleph1In_mem
      ((TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩)
      hinj)

/-- `GCH` implies `¬ (ℵ_ω ≤ 2^𝔠)` (since `𝔠 = ℵ₁` and `2^𝔠 = 2^{ℵ₁} = ℵ₂ < ℵ_ω`). -/
theorem gchIn_implies_not_powerContinuumGeAlephOmegaIn (hGCH : GCHIn M) :
    ¬ PowerContinuumGeAlephOmegaIn M := by
  intro hge
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  -- `CH` gives an injection `f : 𝒫(ω) ↪ ω₁`, which induces an injection `𝒫(𝒫(ω)) ↪ 𝒫(ω₁)`.
  obtain ⟨f, hfM, hfInj⟩ := gchIn_implies_chIn hGCH
  let imgOf : ZFSet.{u} → ZFSet.{u} := fun X =>
    ZFSet.sep (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) (aleph1In M)
  have hImgMem : ∀ X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega),
      imgOf X ∈ M := by
    intro X hX
    have hXM := hTrans hPowPowW hX
    have hP : Definable1 M (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) :=
      (Delta0Pred.bex_const hTrans hXM (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hImgDef : Definable2 M (fun X Y => Y = imgOf X) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ α ∈ ρ 1, α ∈ aleph1In M ∧ ∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) ∧
        (∀ α ∈ aleph1In M, (∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) → α ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const aleph1In_mem 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)))).and
      (Delta0Pred.ball_const hTrans aleph1In_mem
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext α; rw [ZFSet.mem_sep]
      exact ⟨hf α, fun ⟨h1, h2⟩ => hb α h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun α hα => ZFSet.mem_sep.mp hα, fun α h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hPowPowW hImgMem hImgDef
  have hgInj : HasInjectionIn M
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))
      (TransitiveModel.powersetIn M (aleph1In M)) := by
    refine ⟨g, hgM, ⟨fun p hp => ?_, fun X hX => ?_⟩, fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
    · obtain ⟨X, Y, rfl⟩ := hgFn.1 p hp
      have hX : X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) :=
        hgdom ▸ mem_dom.mpr ⟨Y, hp⟩
      have hY : Y = imgOf X := (apply_eq_of_mem hgFn hp).symm.trans (hgapp X hX)
      exact ZFSet.pair_mem_prod.mpr ⟨hX,
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hY ▸ hImgMem X hX, hY ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨Y, hY⟩ := mem_dom.mp (hgdom.symm ▸ hX)
      exact ⟨Y, hY, fun Y' hY' => hgFn.2 X Y' Y hY' hY⟩
    · have hY1 : Y = imgOf X₁ := (apply_eq_of_mem hgFn h1).symm.trans (hgapp X₁ hX₁)
      have hY2 : Y = imgOf X₂ := (apply_eq_of_mem hgFn h2).symm.trans (hgapp X₂ hX₂)
      have hEq : imgOf X₁ = imgOf X₂ := hY1.symm.trans hY2
      have hX₁sub : X₁ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₁).2
      have hX₂sub : X₂ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₂).2
      ext x
      constructor
      · intro hx1
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₁sub hx1
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₁ := ZFSet.mem_sep.mpr ⟨hα1, x, hx1, hxα⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'2, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₂sub hx'2) α hα1 hxα hx'α) ▸ hx'2
      · intro hx2
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₂sub hx2
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₂ := ZFSet.mem_sep.mpr ⟨hα1, x, hx2, hxα⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'1, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₁sub hx'1) α hα1 hxα hx'α) ▸ hx'1
  -- By GCH at `ω₁`, `𝒫(ω₁) ↪ ω₂`, so `ω₃ ⊆ ℵ_ω ↪ 𝒫(𝒫(ω)) ↪ 𝒫(ω₁) ↪ ω₂`, contradiction!
  have hG1 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M) :=
    hGCH (aleph1In M) aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem hPow1 aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem hPowPowW hPow1
        (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem hPowPowW
          (hasInjectionIn_of_subset aleph3In_mem
            (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) hge)
        hgInj)
      hG1
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ₂ < 𝔠`. -/
theorem continuumGeAlephOmegaIn_implies_continuumGtAleph2In (h : ContinuumGeAlephOmegaIn M) :
    ContinuumGtAleph2In M := by
  intro hle
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph3In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) h)
      hle
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ_ω ≤ 2^𝔠` (via singleton embedding `x ↦ {x}`). -/
theorem continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn
    (h : ContinuumGeAlephOmegaIn M) : PowerContinuumGeAlephOmegaIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  have hSingDef : Definable2 M (fun x y => y = ({x} : ZFSet.{u})) :=
    (Delta0Pred.isUPair hTrans hNe 0 0 1).toDefinable.of_iff fun _ _ => by
      simp only [ZFSet.pair_eq_singleton]
  obtain ⟨s, hsM, hsFn, hsdom, hsapp⟩ :=
    mkFuncIn_mem hPowW (fun x hx => TransitiveModel.singleton_mem (hTrans hPowW hx)) hSingDef
  have hsInj : HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega)) := by
    refine ⟨s, hsM, ⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    · obtain ⟨x, y, rfl⟩ := hsFn.1 p hp
      have hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hsdom ▸ mem_dom.mpr ⟨y, hp⟩
      have hy : y = {x} := (apply_eq_of_mem hsFn hp).symm.trans (hsapp x hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (TransitiveModel.mem_powersetIn hPowW).mpr
        ⟨hy ▸ TransitiveModel.singleton_mem (hTrans hPowW hx),
         fun z hz => by rw [hy, ZFSet.mem_singleton] at hz; exact hz ▸ hx⟩⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp (hsdom.symm ▸ hx)
      exact ⟨y, hy, fun y' hy' => hsFn.2 x y' y hy' hy⟩
    · have hy1 : y = {x₁} := (apply_eq_of_mem hsFn h1).symm.trans (hsapp x₁ hx₁)
      have hy2 : y = {x₂} := (apply_eq_of_mem hsFn h2).symm.trans (hsapp x₂ hx₂)
      have hmem : x₁ ∈ ({x₂} : ZFSet.{u}) := (hy1.symm.trans hy2) ▸ ZFSet.mem_singleton.mpr rfl
      exact ZFSet.mem_singleton.mp hmem
  exact hasInjectionIn_trans alephOmegaIn_mem hPowW hPowPowW h hsInj

/-- `CH` implies `𝔟 = ℵ₁` (because `ω^ω` itself has size `ℵ₁` and is unbounded). -/
theorem chIn_implies_boundingNumberEqAleph1In (hCH : CHIn M) : BoundingNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  -- Embed `ω^ω` into `𝒫^M(ω)` using `pairNat : ω × ω ↪ ω`.
  obtain ⟨p, hpM, hpInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let codeOf : ZFSet.{u} → ZFSet.{u} := fun f =>
    ZFSet.sep (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) ZFSet.omega
  have hCodeMem : ∀ f ∈ omegaFunsIn M, codeOf f ∈ M := fun f hf => by
    have hfM := hTrans omegaFunsIn_mem hf
    have hP : Definable1 M (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) :=
      (Delta0Pred.bex_const hTrans hfM (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hW
  have hCodeDef : Definable2 M (fun f c => c = codeOf f) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ k ∈ ρ 1, k ∈ ZFSet.omega ∧ ∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) ∧
        (∀ k ∈ ZFSet.omega, (∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) → k ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hW 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)))).and
      (Delta0Pred.ball_const hTrans hW
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext k; rw [ZFSet.mem_sep]
      exact ⟨hf k, fun ⟨h1, h2⟩ => hb k h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun k hk => ZFSet.mem_sep.mp hk, fun k h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨e, heM, heFn, hedom, heapp⟩ := mkFuncIn_mem omegaFunsIn_mem hCodeMem hCodeDef
  have hFunsInj : HasInjectionIn M (omegaFunsIn M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    refine ⟨e, heM, ⟨fun z hz => ?_, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ c _ h1 h2 => ?_⟩
    · obtain ⟨f, c, rfl⟩ := heFn.1 z hz
      have hf : f ∈ omegaFunsIn M := hedom ▸ mem_dom.mpr ⟨c, hz⟩
      have hc : c = codeOf f := (apply_eq_of_mem heFn hz).symm.trans (heapp f hf)
      exact ZFSet.pair_mem_prod.mpr ⟨hf, (TransitiveModel.mem_powersetIn hW).mpr
        ⟨hc ▸ hCodeMem f hf, hc ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨c, hc⟩ := mem_dom.mp (hedom.symm ▸ hf)
      exact ⟨c, hc, fun c' hc' => heFn.2 f c' c hc' hc⟩
    · have hc1 : c = codeOf f₁ := (apply_eq_of_mem heFn h1).symm.trans (heapp f₁ hf₁)
      have hc2 : c = codeOf f₂ := (apply_eq_of_mem heFn h2).symm.trans (heapp f₂ hf₂)
      have hEq : codeOf f₁ = codeOf f₂ := hc1.symm.trans hc2
      have hf1sub := (mem_omegaFunsIn.mp hf₁).2.1
      have hf2sub := (mem_omegaFunsIn.mp hf₂).2.1
      ext z
      constructor
      · intro hz1
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf1sub hz1
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₁ := ZFSet.mem_sep.mpr ⟨hkw, z, hz1, hzk⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'2, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf2sub hz'2) k hkw hzk hz'k) ▸ hz'2
      · intro hz2
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf2sub hz2
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₂ := ZFSet.mem_sep.mpr ⟨hkw, z, hz2, hzk⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'1, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf1sub hz'1) k hkw hzk hz'k) ▸ hz'1
  refine ⟨omegaFunsIn M, omegaFunsIn_mem,
    hasInjectionIn_trans omegaFunsIn_mem hPowW aleph1In_mem hFunsInj hCH, fun _ h => h,
    fun g hg => ?_⟩
  -- For any `g ∈ ω^ω`, `f(n) = g(n) + 1` is not eventually `≤ g`.
  obtain ⟨hgM, hgFunc⟩ := mem_omegaFunsIn.mp hg
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ ∃ s ∈ ZFSet.omega, s = insert m m ∧ pr = ZFSet.pair n s) :=
      (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex_const hTrans hW
        ((Delta0Pred.pair_mem_const hTrans hNe hgM 1 0).and
          (Delta0Pred.bex_const hTrans hW
            ((Delta0Pred.isSucc hTrans hNe 1 0).and
              (Delta0Pred.isPair hTrans hNe 2 0 3)))))).toDefinable
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm => and_congr_right fun _ => ?_
      exact ⟨fun ⟨s, _, hs, hp⟩ => hs ▸ hp, fun hp => ⟨insert m m, ZFSet.omega_succ hm, rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hW)
  have hfmem : ∀ n s, ZFSet.pair n s ∈ f ↔
      n ∈ ZFSet.omega ∧ s ∈ ZFSet.omega ∧
      ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ g ∧ s = insert m m := by
    intro n s; simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hn, hs⟩, n', _, m, hm, hnm, hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hn, hs, m, hm, hnm, rfl⟩
    · rintro ⟨hn, hs, m, hm, hnm, rfl⟩
      exact ⟨⟨hn, hs⟩, n, hn, m, hm, hnm, rfl⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨m, hnm, huniq⟩ := hgFunc.2 n hn
    have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnm)).2
    refine ⟨insert m m, (hfmem _ _).mpr ⟨hn, ZFSet.omega_succ hm, m, hm, hnm, rfl⟩, fun s hs => ?_⟩
    obtain ⟨_, _, m', _, hnm', rfl⟩ := (hfmem _ _).mp hs
    rw [huniq m' hnm']
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun ⟨N, hN, hle⟩ => ?_⟩
  have hsub := hle N hN (fun _ h => h)
  obtain ⟨m, hNm, _⟩ := hgFunc.2 N hN
  have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hNm)).2
  have hgN : apply g N = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hNm
  have hfN : apply f N = insert m m :=
    apply_eq_of_mem (isFunction_of_isFunc hfFunc)
      ((hfmem _ _).mpr ⟨hN, ZFSet.omega_succ hm, m, hm, hNm, rfl⟩)
  rw [hfN, hgN] at hsub
  exact ZFSet.mem_irrefl m (hsub (ZFSet.mem_insert m m))

/-- Helper for `not_isCountableIn_of_isTowerIn`: given an injection `e : κ ↪ ω` and a tower `T`
of length `κ`, for any `n, B ∈ ω` there exists `x ∈ ω` above `B` belonging to `T(α)` for all
`α ∈ κ` with `e(α) ⊆ n`. -/
private theorem tower_step_bound {κ T e : ZFSet.{u}}
    (hT : IsTowerIn M κ T) (heInj : IsInjection κ ZFSet.omega e)
    {n B : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hB : B ∈ ZFSet.omega) :
    ∃ x ∈ ZFSet.omega, B ∈ x ∧ ∀ α ∈ κ, apply e α ⊆ n → x ∈ apply T α := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hmax : ∀ m : ℕ, (∀ α ∈ κ, ¬ (apply e α ⊆ zfNat.{u} m)) ∨
      ∃ α₀ ∈ κ, apply e α₀ ⊆ zfNat.{u} m ∧
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → α = α₀ ∨ α ∈ α₀ := by
    intro m
    induction m with
    | zero =>
      by_cases hex : ∃ α ∈ κ, apply e α = ∅
      · right
        obtain ⟨α₀, hα₀, he₀⟩ := hex
        refine ⟨α₀, hα₀, he₀ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
        have heα : apply e α = ∅ := by
          ext z; simp only [ZFSet.notMem_empty, iff_false]
          exact fun h => ZFSet.notMem_empty _ (hsub h)
        exact heInj.apply_inj hα hα₀ (heα.trans he₀.symm)
      · left
        intro α hα hsub
        apply hex
        refine ⟨α, hα, ?_⟩
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        exact fun h => ZFSet.notMem_empty _ (hsub h)
    | succ m ih =>
      have hiff : ∀ α ∈ κ, apply e α ⊆ zfNat.{u} (m + 1) ↔
          apply e α ⊆ zfNat.{u} m ∨ apply e α = zfNat.{u} (m + 1) := by
        intro α hα
        have hmem : apply e α ∈ ZFSet.omega := apply_mem_codomain heInj.1 hα
        obtain ⟨j, hj⟩ := mem_omega_iff.mp hmem
        rw [hj]
        constructor
        · intro hsub
          have hle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hle with hlt | rfl
          · left; intro z hz
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
            exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
          · right; rfl
        · rintro (hsub | heq)
          · exact fun z hz => ZFSet.mem_insert_of_mem _ (hsub hz)
          · rw [heq]
      by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1)
      · right
        obtain ⟨α₁, hα₁, he₁⟩ := hex
        rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact (hnone α hα hprev).elim
          · exact heInj.apply_inj hα hα₁ (heq.trans he₁.symm)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα₀) (hT.1.mem hα₁) with
            hlt | rfl | hgt
          · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · rcases hmax₀ α hα hprev with rfl | hαlt
              · exact Or.inr hlt
              · exact Or.inr ((hT.1.mem hα₁).isTransitive.mem_trans hαlt hlt)
            · exact Or.inl (heInj.apply_inj hα hα₁ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · exact Or.inl (heInj.apply_inj hα hα₀ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · rw [heInj.apply_inj hα hα₁ (heq.trans he₁.symm)]; exact Or.inr hgt
      · rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · left; intro α hα hsub
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hnone α hα hprev
          · exact hex ⟨α, hα, heq⟩
        · right
          refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hmax₀ α hα hprev
          · exact (hex ⟨α, hα, heq⟩).elim
  rcases hmax k with hnone | ⟨α₀, hα₀, _, hmax₀⟩
  · exact ⟨insert B B, ZFSet.omega_succ hB, ZFSet.mem_insert B B,
      fun α hα hsub => (hnone α hα hsub).elim⟩
  · have hthresh : ∀ m : ℕ, ∃ N ∈ ZFSet.omega,
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → (α = α₀ ∨ α ∈ α₀) →
          ∀ x ∈ apply T α₀, N ∈ x → x ∈ apply T α := by
      intro m
      induction m with
      | zero =>
        by_cases hex : ∃ α ∈ κ, apply e α = ∅ ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          rcases hle with rfl | hlt
          · refine ⟨∅, ZFSet.omega_zero, fun α' hα' hsub _ x hx _ => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub h)
            rwa [heInj.apply_inj hα' hα (he'.trans heα.symm)]
          · obtain ⟨N, hN, hsub⟩ := (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
            refine ⟨N, hN, fun α' hα' hsub' _ x hx hNx => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub' h)
            rw [heInj.apply_inj hα' hα (he'.trans heα.symm)]
            exact hsub x hx hNx
        · refine ⟨∅, ZFSet.omega_zero, fun α hα hsub hle _ _ _ => ?_⟩
          have heα : apply e α = ∅ := by
            ext z; simp only [ZFSet.notMem_empty, iff_false]
            exact fun h => ZFSet.notMem_empty _ (hsub h)
          exact (hex ⟨α, hα, heα, hle⟩).elim
      | succ m ih =>
        obtain ⟨N₁, hN₁, h1⟩ := ih
        by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1) ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          have hN2 : ∃ N₂ ∈ ZFSet.omega, ∀ x ∈ apply T α₀, N₂ ∈ x → x ∈ apply T α := by
            rcases hle with rfl | hlt
            · exact ⟨∅, ZFSet.omega_zero, fun _ hx _ => hx⟩
            · exact (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
          obtain ⟨N₂, hN₂, h2⟩ := hN2
          obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
          obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
          refine ⟨zfNat.{u} (max n₁ n₂), zfNat_mem_omega _, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          obtain ⟨k', rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
          have hk'gt : max n₁ n₂ < k' := zfNat_mem_iff.mp hNx
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' _ hx (zfNat_mem_iff.mpr (by omega))
          · rw [heInj.apply_inj hα' hα (hj.trans heα.symm)]
            exact h2 _ hx (zfNat_mem_iff.mpr (by omega))
        · refine ⟨N₁, hN₁, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' x hx hNx
          · exact (hex ⟨α', hα', hj, hle'⟩).elim
    obtain ⟨N, hN, hNspec⟩ := hthresh k
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hB
    obtain ⟨x, hxT, hxx⟩ := (hT.2.2.1 α₀ hα₀).2 (zfNat.{u} (max n₁ b₁)) (zfNat_mem_omega _)
    have hxw : x ∈ ZFSet.omega := (hT.2.2.1 α₀ hα₀).1 hxT
    obtain ⟨xv, rfl⟩ := mem_omega_iff.mp hxw
    have hxv : max n₁ b₁ < xv := zfNat_mem_iff.mp hxx
    exact ⟨zfNat.{u} xv, hxw, zfNat_mem_iff.mpr (by omega), fun α hα hsub =>
      hNspec α hα hsub (hmax₀ α hα hsub) _ hxT (zfNat_mem_iff.mpr (by omega))⟩

private def towerPickStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ T e n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let P : ZFSet.{u} → Prop := fun x =>
    x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
    (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
      ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)
  if h : ∃ x, P x then
    let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ∅

private theorem definable3_towerPickStep {κ T e : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (heM : e ∈ M) :
    Definable3 M (fun n r x => x = towerPickStep M κ T e n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPpred : Delta0Pred M (fun ρ =>
      ρ 0 ∈ ZFSet.omega ∧
      (∀ p ∈ ρ 2, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 0) ∧
      (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 1 →
        ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 0 ∈ a)) :=
    (Delta0Pred.mem_const hW 0).and
      ((Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
        ((Delta0Pred.bex hTrans 2 (Delta0Pred.bex hTrans 0
          (Delta0Pred.isPair hTrans hNe 0 2 4))).imp (Delta0Pred.mem hNe 0 3))))).and
       (Delta0Pred.ball_const hTrans hκM (Delta0Pred.ball_const hTrans hW
         ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
           ((Delta0Pred.subset hTrans hNe 0 3).imp
             (Delta0Pred.ball_const hTrans hPowW
               ((Delta0Pred.pair_mem_const hTrans hNe hTM 2 0).imp
                 (Delta0Pred.mem hNe 3 0))))))))
  have hPpred_iff : ∀ n r x,
      (x ∈ ZFSet.omega ∧
       (∀ p ∈ r, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ↔
      (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) := by
    intro n r x
    refine and_congr_right fun _ => and_congr_left fun _ => ?_
    constructor
    · intro h y hy
      obtain ⟨k, hky⟩ := mem_ran.mp hy
      exact h (ZFSet.pair k y) hky {k, y} (ZFSet.mem_pair.mpr (Or.inr rfl)) y
        (ZFSet.mem_pair.mpr (Or.inr rfl))
        ⟨{k}, ZFSet.mem_pair.mpr (Or.inl rfl), k, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · intro h p hpr _ _ y _ ⟨_, _, k, _, hpeq⟩
      exact h y (mem_ran.mpr ⟨k, hpeq ▸ hpr⟩)
  have hMin : Delta0Pred M (fun ρ =>
      ((ρ 2 ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 2) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 2 ∈ a)) ∧
       ∀ z ∈ ρ 2, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∨
      ((∀ z ∈ ZFSet.omega, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∧
       ρ 2 = ∅)) :=
    (((hPpred.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).and
      (Delta0Pred.ball hTrans 2
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not)).or
     ((Delta0Pred.ball_const hTrans hW
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hMin.toDefinable.of_iff fun ρ _ => ?_
  simp only [hPpred_iff]
  unfold towerPickStep
  dsimp only
  split_ifs with h
  · let S : Set Ordinal.{u} :=
      { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (ρ 1), y ∈ x) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
        γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hmin_eq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
      rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
    rw [hmin_eq]
    constructor
    · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hP2.1)
          (isOrdinal_omega.mem hx₀P.1) with hlt | heq | hgt
        · exfalso
          exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)
        · exact heq
        · exact (hlt2 x₀ hgt hx₀P).elim
      · exact (hno x₀ hx₀P.1 hx₀P).elim
    · intro heq
      rw [heq]
      left
      refine ⟨hx₀P, fun z hz hPz => ?_⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨z, hPz, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hz)
  · constructor
    · rintro (⟨hP2, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hP2⟩).elim
      · exact heq
    · intro heq
      right
      exact ⟨fun z _ hPz => h ⟨z, hPz⟩, heq⟩

/-- Every tower in `M` has uncountable length: if `IsTowerIn M κ T`, then `¬ IsCountableIn M κ`. -/
theorem not_isCountableIn_of_isTowerIn {κ T : ZFSet.{u}} (hκM : κ ∈ M) (hTM : T ∈ M)
    (hT : IsTowerIn M κ T) : ¬ IsCountableIn M κ := by
  intro ⟨e, heM, heInj⟩
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let pickStep := towerPickStep M κ T e
  let seq := wfRecGraph pickStep ZFSet.omega
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pickStep n r ∈ M := by
    intro n _ r _
    dsimp only [pickStep, towerPickStep]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      change (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet ∈ M
      rw [hminEq]
      exact hTrans hW hx₀P.1
    · exact TransitiveModel.empty_mem M
  have hseqM : seq ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_towerPickStep hκM hTM heM) hW
    have heq : seq = restrict f ZFSet.omega := by
      ext p; dsimp only [seq]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pickStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        have hweq : w = wfRec pickStep n :=
          (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)
        exact ⟨n, hn, hweq ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hseqFn : IsFunction seq := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hseqDom : dom seq = ZFSet.omega := by
    ext n; rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hpair⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hpair).1 ▸ hn'
    · intro hn; exact ⟨wfRec pickStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  have hseqApp : ∀ n : ℕ, apply seq (zfNat.{u} n) = wfRec pickStep (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩)
  have hseqProps : ∀ n : ℕ,
      apply seq (zfNat.{u} n) ∈ ZFSet.omega ∧
      (∀ k < n, apply seq (zfNat.{u} k) ∈ apply seq (zfNat.{u} n)) ∧
      (∀ α ∈ κ, apply e α ⊆ zfNat.{u} n → apply seq (zfNat.{u} n) ∈ apply T α) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ B := by
        cases n with
        | zero =>
          refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', _⟩ := mem_wfRecGraph.mp hky
          exact (ZFSet.notMem_empty _ hk').elim
        | succ m =>
          have hm := ih m (Nat.lt_succ_self m)
          refine ⟨insert (apply seq (zfNat.{u} m)) (apply seq (zfNat.{u} m)),
            ZFSet.omega_succ hm.1, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (m + 1)))
          rw [← hseqApp j]
          rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ (hm.2.1 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBw, hBgt⟩ := hB
      obtain ⟨x₀, hx₀w, hx₀B, hx₀T⟩ := tower_step_bound hT heInj (zfNat_mem_omega n) hBw
      have hex : ∃ x, x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a) := by
        refine ⟨x₀, hx₀w, fun y hy =>
            (isOrdinal_omega.mem hx₀w).isTransitive.mem_trans (hBgt y hy) hx₀B,
          fun α hα m _ hαm hmn a _ hαa => ?_⟩
        have hmeq : apply e α = m := apply_eq_of_mem (isFunction_of_isFunc heInj.1) hαm
        have haeq : apply T α = a := apply_eq_of_mem (isFunction_of_isFunc hT.2.1) hαa
        rw [← haeq]; exact hx₀T α hα (hmeq ▸ hmn)
      rw [hseqApp n, wfRec_eq]
      dsimp only [pickStep, towerPickStep]
      split_ifs with hcond
      swap
      · exact (hcond hex).elim
      let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x, hxP, hxr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x := by
        rw [hxr, (isOrdinal_omega.mem hxP.1).toZFSet_rank_eq]
      rw [hminEq]
      refine ⟨hxP.1, fun k hkn => ?_, fun α hα hsub => ?_⟩
      · rw [hseqApp k]
        exact hxP.2.1 _ (mem_ran.mpr ⟨zfNat.{u} k,
          mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_iff.mpr hkn, rfl⟩⟩)
      · exact hxP.2.2 α hα (apply e α) (apply_mem_codomain heInj.1 hα)
          (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hα))
          hsub (apply T α) (apply_mem_codomain hT.2.1 hα)
          (pair_apply_mem (isFunction_of_isFunc hT.2.1) ((dom_eq_of_isFunc hT.2.1).symm ▸ hα))
  have hranSub : ran seq ⊆ ZFSet.omega := by
    intro x hx
    obtain ⟨w, hwx⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
    rw [← apply_eq_of_mem hseqFn hwx]
    exact (hseqProps n).1
  have hranInf : IsInfiniteSubOmega (ran seq) := by
    refine ⟨hranSub, fun N hN => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    have hge : ∀ n : ℕ, zfNat.{u} n ⊆ apply seq (zfNat.{u} n) := by
      intro n
      induction n with
      | zero => exact ZFSet.empty_subset _
      | succ n ih =>
        intro z hz
        have hlt := (hseqProps (n + 1)).2.1 n (Nat.lt_succ_self n)
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
        · have hord := isOrdinal_omega.mem (hseqProps (n + 1)).1
          have hordn := isOrdinal_omega.mem (hseqProps n).1
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
            with h1 | heq | h2
          · exact hord.isTransitive.mem_trans h1 hlt
          · rwa [heq]
          · exact (ZFSet.mem_irrefl _ (ih h2)).elim
        · exact (isOrdinal_omega.mem (hseqProps (n + 1)).1).isTransitive.mem_trans (ih hzn) hlt
    refine ⟨apply seq (zfNat.{u} (k + 1)),
      mem_ran.mpr ⟨zfNat.{u} (k + 1), pair_apply_mem hseqFn (hseqDom ▸ zfNat_mem_omega (k + 1))⟩,
      hge (k + 1) (ZFSet.mem_insert _ _)⟩
  obtain ⟨α, hακ, hnotSub⟩ := hT.2.2.2.2 (ran seq)
    ((TransitiveModel.mem_powersetIn hW).mpr ⟨ran_mem hseqM, hranSub⟩) hranInf
  apply hnotSub
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hακ)
  refine ⟨apply seq (zfNat.{u} m), (hseqProps m).1, fun x hx hgt => ?_⟩
  obtain ⟨w, hwx⟩ := mem_ran.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
  have hxeq : x = apply seq (zfNat.{u} n) := (apply_eq_of_mem hseqFn hwx).symm
  rw [hxeq] at hgt ⊢
  have hmn : m < n := by
    by_contra hle
    rcases Nat.lt_or_eq_of_le (Nat.not_lt.mp hle) with hlt | rfl
    · exact ZFSet.mem_asymm hgt ((hseqProps m).2.1 n hlt)
    · exact ZFSet.mem_irrefl _ hgt
  refine (hseqProps n).2.2 α hακ ?_
  rw [hm]
  intro z hz
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega m))
  exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)

/-- `CH` implies `𝔱 = 𝔠` (every tower has length `≥ ω₁ = 𝔠`). -/
theorem chIn_implies_towerNumberEqContinuumIn (hCH : CHIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hunc : ¬ IsCountableIn M κ := not_isCountableIn_of_isTowerIn hκM hTM hT
  have h1sub : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hκOrd with hlt | rfl | hgt
    · exact hκOrd.isTransitive _ hlt
    · exact fun _ h => h
    · exact (hunc (isCountableIn_of_mem_aleph1In hgt)).elim
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem hκM hCH (hasInjectionIn_of_subset aleph1In_mem h1sub)

/-- `♢` implies `CH` (every subset of `ω` appears as `D_α` for some `α ∈ ω₁^M`). -/
theorem diamondIn_implies_chIn (hD : DiamondIn M) : CHIn M := by
  obtain ⟨D, hDM, hDFunc, _, hDstat⟩ := hD
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  -- Every `A ∈ 𝒫^M(ω)` is a subset of `ω ⊆ ω₁^M`, so `{ α ∈ ω₁ | D(α) = A ∩ α }` meets the club
  -- `{ α ∈ ω₁ | ω ∈ α }`, giving `α ∈ ω₁` with `D(α) = A ∩ α = A`!
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let Cw := ZFSet.sep (fun α => ZFSet.omega ∈ α) (aleph1In M)
  have hCwM : Cw ∈ M := by
    have hP : Definable1 M (fun α => ZFSet.omega ∈ α) :=
      ((Delta0Pred.mem hNe 0 1).spec hW).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hCwClub : IsClubIn M Cw := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_, fun α hα _ hlim => ?_⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα) isOrdinal_omega with
        hlt | rfl | hgt
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert_of_mem _ hlt⟩
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert _ _⟩
      · exact ⟨insert α α,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ hα, ZFSet.mem_insert_of_mem _ hgt⟩,
          ZFSet.mem_insert _ _⟩
    · obtain ⟨γ, hγC, _, hγα⟩ := hlim ∅ (by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (isOrdinal_aleph1In.mem hα)
          with h | heq | h
        · exact h
        · exact (‹α ≠ ∅› heq.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim)
      exact ZFSet.mem_sep.mpr ⟨hα,
        (isOrdinal_aleph1In.mem hα).isTransitive.mem_trans (ZFSet.mem_sep.mp hγC).2 hγα⟩
  -- So `D` restricted/adjusted to `𝒫^M(ω)` is a surjection `ω₁^M ↠ 𝒫^M(ω)`!
  have hsurj : HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    let D' := ZFSet.sep (fun pr =>
        ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
          pr = ZFSet.pair α y ∧
          ((ZFSet.pair α y ∈ D) ∨
            (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∉ D)))
      (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
    have hD'M : D' ∈ M := by
      have hP : Definable1 M (fun pr =>
          ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
            pr = ZFSet.pair α y ∧
            ((ZFSet.pair α y ∈ D) ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
              ZFSet.pair α a ∉ D))) :=
        (Delta0Pred.bex_const hTrans aleph1In_mem (Delta0Pred.bex_const hTrans hPowW
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hTrans hNe hDM 1 0).or
              ((Delta0Pred.isEmpty hTrans hNe 0).and
                (Delta0Pred.ball_const hTrans hPowW
                  (Delta0Pred.pair_mem_const hTrans hNe hDM 2 0).not)))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem aleph1In_mem hPowW)
    have hD'mem : ∀ α y, ZFSet.pair α y ∈ D' ↔
        α ∈ aleph1In M ∧ y ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
        (ZFSet.pair α y ∈ D ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
          ZFSet.pair α a ∉ D)) := by
      intro α y; simp only [D', ZFSet.mem_sep, ZFSet.pair_mem_prod]
      exact ⟨fun ⟨⟨hα, hy⟩, α', _, y', _, hp, h⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hα, hy, h⟩,
        fun ⟨hα, hy, h⟩ => ⟨⟨hα, hy⟩, α, hα, y, hy, rfl, h⟩⟩
    have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    refine ⟨D', hD'M, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun A hA => ?_⟩
    · by_cases hex : ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ D
      · obtain ⟨a, haP, hαa⟩ := hex
        refine ⟨a, (hD'mem _ _).mpr ⟨hα, haP, Or.inl hαa⟩, fun y hy => ?_⟩
        obtain ⟨_, _, h1 | ⟨_, hnone⟩⟩ := (hD'mem _ _).mp hy
        · exact (isFunction_of_isFunc hDFunc).2 α y a h1 hαa
        · exact (hnone a haP hαa).elim
      · push Not at hex
        refine ⟨∅, (hD'mem _ _).mpr ⟨hα, h0Pow, Or.inr ⟨rfl, hex⟩⟩, fun y hy => ?_⟩
        obtain ⟨_, hyP, h1 | ⟨rfl, _⟩⟩ := (hD'mem _ _).mp hy
        · exact (hex y hyP h1).elim
        · rfl
    · obtain ⟨hAM, hAsub⟩ := (TransitiveModel.mem_powersetIn hW).mp hA
      have hA1 : A ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hAM, fun z hz => omega_subset_aleph1In (hAsub hz)⟩
      obtain ⟨α, hαS, hαC⟩ := (hDstat A hA1).2 Cw hCwM hCwClub
      obtain ⟨hα1, hDα⟩ := ZFSet.mem_sep.mp hαS
      have hWα : ZFSet.omega ∈ α := (ZFSet.mem_sep.mp hαC).2
      have hAinter : A ∩ α = A := by
        ext z; rw [ZFSet.mem_inter]
        exact ⟨And.left, fun hz =>
          ⟨hz, (isOrdinal_aleph1In.mem hα1).isTransitive.mem_trans (hAsub hz) hWα⟩⟩
      rw [hAinter] at hDα
      have hαA : ZFSet.pair α A ∈ D :=
        hDα ▸ pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hα1)
      exact ⟨α, hα1, (hD'mem _ _).mpr ⟨hα1, hA, Or.inl hαA⟩⟩
  exact chIn_iff_hasSurjectionIn.mpr hsurj

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Names
section _Consolidated_002

/-!
# `P`-Names, Valuation, and Generic Extensions `M[G]`

This file defines the core name machinery for classic `M[G]` forcing:

* `IsName P τ`: `τ` is a `P`-name (hereditarily a set of pairs `⟨σ, p⟩` with `p ∈ P`), together
  with its definability inside `M` (`definable1_isName`).
* `check one x` (`x̌`): canonical check name for `x ∈ M`, proved `∈ M` and definable via `wfRec`.
* `gDot poset` (`Ġ`): canonical name for the generic filter `G`, proved `∈ M`.
* `val G τ` (`τ^G`): valuation of a `P`-name by `G`, and `genericExtension M P G` (`M[G]`).
* Basic structural theorems on `M[G]`: transitivity, countability, `M ⊆ M[G]`, `G ∈ M[G]`,
  and rank bound `(val G τ).rank ≤ τ.rank`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Rank Inequalities for Kuratowski Pairs -/

theorem rank_lt_of_pair_mem_left {σ p τ : ZFSet.{u}} (h : ZFSet.pair σ p ∈ τ) :
    σ.rank < τ.rank := by
  have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := ZFSet.mem_pair.mpr (Or.inl rfl)
  exact ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans (ZFSet.rank_lt_of_mem h)

theorem rank_lt_of_pair_mem_right {σ p τ : ZFSet.{u}} (h : ZFSet.pair σ p ∈ τ) :
    p.rank < τ.rank := by
  have h1 : p ∈ ({σ, p} : ZFSet.{u}) := ZFSet.mem_pair.mpr (Or.inr rfl)
  have h2 : ({σ, p} : ZFSet.{u}) ∈ ZFSet.pair σ p := ZFSet.mem_pair.mpr (Or.inr rfl)
  exact ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans (ZFSet.rank_lt_of_mem h)

theorem rank_lt_of_mem_dom {σ τ : ZFSet.{u}} (h : σ ∈ dom τ) : σ.rank < τ.rank :=
  let ⟨_, hp⟩ := mem_dom.mp h
  rank_lt_of_pair_mem_left hp

/-! ### `P`-Names and Their Definability inside `M` -/

/-- `IsName P τ` means `τ` is a `P`-name: every element of `τ` is a pair `⟨σ, p⟩` with `p ∈ P`
and `σ` a `P`-name. -/
def IsName (P : ZFSet.{u}) (τ : ZFSet.{u}) : Prop :=
  ∀ z ∈ τ, ∃ σ : dom τ, ∃ p ∈ P, z = ZFSet.pair σ.val p ∧ IsName P σ.val
termination_by τ.rank
decreasing_by exact rank_lt_of_mem_dom σ.property

theorem isName_iff {P τ : ZFSet.{u}} :
    IsName P τ ↔ ∀ z ∈ τ, ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ P ∧ IsName P σ := by
  rw [IsName]
  refine forall_congr' fun z => imp_congr_right fun hz => ?_
  constructor
  · rintro ⟨⟨σ, _⟩, p, hpP, rfl, hσ⟩
    exact ⟨σ, p, rfl, hpP, hσ⟩
  · rintro ⟨σ, p, rfl, hpP, hσ⟩
    exact ⟨⟨σ, mem_dom.mpr ⟨p, hz⟩⟩, p, hpP, rfl, hσ⟩

theorem IsName.of_pair_mem {P τ σ p : ZFSet.{u}} (hτ : IsName P τ) (h : ZFSet.pair σ p ∈ τ) :
    IsName P σ ∧ p ∈ P := by
  obtain ⟨σ', p', heq, hp', hσ'⟩ := isName_iff.mp hτ _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨hσ', hp'⟩

theorem isName_empty (P : ZFSet.{u}) : IsName P ∅ :=
  isName_iff.mpr fun _ h => (ZFSet.notMem_empty _ h).elim

/-- A `Δ₀` witness predicate for `IsName P`: a set `S` closed under passing from any `x ∈ S`
to the first coordinates of pairs in `x` (with second coordinates in `P`). -/
def IsNameSet (P S : ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ z ∈ x, ∃ σ ∈ S, ∃ p ∈ P, z = ZFSet.pair σ p

theorem IsNameSet.isName {P S : ZFSet.{u}} (hS : IsNameSet P S) {x : ZFSet.{u}} (hx : x ∈ S) :
    IsName P x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    rw [isName_iff]
    intro z hzx
    obtain ⟨σ, hσS, p, hpP, rfl⟩ := hS x hx z hzx
    exact ⟨σ, p, rfl, hpP, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hzx) hσS rfl⟩

theorem delta0_isNameSet {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hPM : P ∈ M) :
    Delta0Pred M (fun ρ => IsNameSet P (ρ 0)) :=
  Delta0Pred.ball TransitiveModel.trans 0
    (Delta0Pred.ball TransitiveModel.trans 0
      (Delta0Pred.bex TransitiveModel.trans 2
        (Delta0Pred.bex_const TransitiveModel.trans hPM
          (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))))

/-- Every `P`-name in `M` belongs to some `IsNameSet P S` with `S ∈ M`. -/
theorem IsName.exists_nameSet_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : ZFSet.{u}} (hPM : P ∈ M) {τ : ZFSet.{u}} (hτM : τ ∈ M) (hτ : IsName P τ) :
    ∃ S ∈ M, τ ∈ S ∧ IsNameSet P S := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNS : Definable1 M (IsNameSet P) := (delta0_isNameSet hPM).toDefinable
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    -- Collect name-sets for all pairs `z = ⟨σ, p⟩ ∈ τ`.
    let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
      fun z S => IsNameSet P S ∧ ∃ σ ∈ S, ∃ p ∈ P, z = ZFSet.pair σ p
    have hQDef : Definable2 M Q := by
      have h1 : DefinablePred M (fun ρ => IsNameSet P (ρ 1)) :=
        hNS.reindex (fun | 0 => 1 | n => n)
      have h2 : DefinablePred M (fun ρ =>
          ∃ σ ∈ ρ 1, ∃ p ∈ P, ρ 0 = ZFSet.pair σ p) :=
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex_const hTrans hPM
            (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2))).toDefinable
      exact h1.and h2
    have hex : ∀ z ∈ τ, ∃ S ∈ M, Q z S := by
      intro z hzt
      obtain ⟨σ, p, rfl, hpP, hσ⟩ := isName_iff.mp hτ z hzt
      have hσM : σ ∈ M :=
        hTrans (hTrans hτM hzt) (ZFSet.mem_pair.mpr (Or.inl rfl)) |>
          fun h => hTrans h (ZFSet.mem_singleton.mpr rfl)
      obtain ⟨S, hSM, hσS, hSns⟩ := ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hzt) hσM hσ rfl
      exact ⟨S, hSM, hSns, σ, hσS, p, hpP, rfl⟩
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hQDef hτM hex
    let B' := ZFSet.sep (IsNameSet P) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hNS hBM
    let S := insert τ (ZFSet.sUnion B')
    have hSM : S ∈ M := TransitiveModel.insert_mem hτM (TransitiveModel.sUnion_mem hB'M)
    refine ⟨S, hSM, ZFSet.mem_insert _ _, fun x hx z hzx => ?_⟩
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxU
    · obtain ⟨Si, hSiB, hSiNS, σ, hσSi, p, hpP, rfl⟩ := hB z hzx
      refine ⟨σ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr
        ⟨Si, ZFSet.mem_sep.mpr ⟨hSiB, hSiNS⟩, hσSi⟩), p, hpP, rfl⟩
    · obtain ⟨Si, hSiB', hxSi⟩ := ZFSet.mem_sUnion.mp hxU
      obtain ⟨σ, hσSi, p, hpP, rfl⟩ := (ZFSet.mem_sep.mp hSiB').2 x hxSi z hzx
      exact ⟨σ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr ⟨Si, hSiB', hσSi⟩), p, hpP, rfl⟩

/-- `IsName P` is definable (`Σ₁`) inside `M`. -/
theorem definable1_isName {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hPM : P ∈ M) :
    Definable1 M (IsName P) := by
  have hNS := (delta0_isNameSet hPM).toDefinable
  have hEx : DefinablePred M (fun ρ => ∃ S ∈ M, ρ 0 ∈ S ∧ IsNameSet P S) :=
    DefinablePred.ex ((DefinablePred.mem TransitiveModel.nonempty 1 0).and hNS)
  refine hEx.of_iff fun ρ hρ => ?_
  exact ⟨fun ⟨S, _, h0S, hS⟩ => hS.isName h0S, fun h => h.exists_nameSet_mem hPM (hρ 0)⟩

/-! ### Check Names `x̌` and Canonical Generic Name `Ġ` -/

/-- The step function for check names: given `r = { (y, y̌) | y ∈ x }`, return
`{ ⟨y̌, one⟩ | y ∈ x }`. -/
def checkStep (one : ZFSet.{u}) (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ran r) {one}

/-- Canonical check name `x̌` for a ground-model set `x`, using top condition `one`. -/
def check (one : ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (checkStep one) x

theorem mem_check {one x z : ZFSet.{u}} :
    z ∈ check one x ↔ ∃ y ∈ x, z = ZFSet.pair (check one y) one := by
  rw [check, wfRec_eq, checkStep, ZFSet.mem_prod]
  constructor
  · rintro ⟨a, ha, b, hb, rfl⟩
    rw [ZFSet.mem_singleton] at hb
    obtain ⟨y, hy⟩ := mem_ran.mp ha
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hb ▸ rfl⟩
  · rintro ⟨y, hyx, rfl⟩
    exact ⟨check one y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩,
      one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem isName_check {P one : ZFSet.{u}} (hone : one ∈ P) (x : ZFSet.{u}) :
    IsName P (check one x) := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨y, hyx, rfl⟩ := mem_check.mp hz
    exact ⟨check one y, one, rfl, hone, ih y hyx⟩

private theorem definable3_checkStep {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun x r y => y = checkStep one x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
        p = ZFSet.pair a b ∧ z = ZFSet.pair b one) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.isPair hTrans hNe 1 0 6).spec hone)))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
        p = ZFSet.pair a b → ZFSet.pair b one ∈ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.pair_mem hTrans hNe 1 0 8).spec hone))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold checkStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_prod]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl⟩ := hfwd z hzy
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · rintro ⟨b, hbr, c, hc, rfl⟩
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact hc ▸ hbwd (ZFSet.pair a b) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
        (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ b _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_prod] at hzy
      obtain ⟨b, hbr, c, hc, rfl⟩ := hzy
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact ⟨ZFSet.pair a b, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
        ZFSet.mem_singleton.mpr rfl, {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hc ▸ rfl⟩
    · rw [heq, ZFSet.mem_prod]
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem check_mem {M : Set ZFSet.{u}} [TransitiveModel M] {one x : ZFSet.{u}}
    (hone : one ∈ M) (hx : x ∈ M) : check one x ∈ M :=
  wfRec_mem
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone) hx

theorem definable2_check {M : Set ZFSet.{u}} [TransitiveModel M] {one : ZFSet.{u}}
    (hone : one ∈ M) : Definable2 M (fun x y => y = check one x) :=
  wfRec_definable
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone)

/-- Canonical name `Ġ = { ⟨p̌, p⟩ | p ∈ P }` for the generic filter `G`. -/
def gDot (P one : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun p : P => ZFSet.pair (check one p.val) p.val)

theorem mem_gDot {P one z : ZFSet.{u}} :
    z ∈ gDot P one ↔ ∃ p ∈ P, z = ZFSet.pair (check one p) p := by
  unfold gDot
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨p, hp⟩, h⟩ => ⟨p, hp, h.symm⟩, fun ⟨p, hp, h⟩ => ⟨⟨p, hp⟩, h.symm⟩⟩

theorem isName_gDot {P one : ZFSet.{u}} (hone : one ∈ P) : IsName P (gDot P one) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨p, hpP, rfl⟩ := mem_gDot.mp hz
  exact ⟨check one p, p, rfl, hpP, isName_check hone p⟩

theorem gDot_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    gDot poset.P poset.one ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun p z => z = ZFSet.pair (check poset.one p) p) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 0) ∧ ρ 1 = ZFSet.pair c (ρ 0)) :=
      DefinablePred.ex
        (((definable2_check poset.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (Delta0Pred.isPair hTrans hNe 0 1 2).toDefinable)
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨c, _, rfl, hz⟩
      exact hz
    · intro hz
      exact ⟨check poset.one (ρ 0), check_mem poset.one_mem (hρ 0), rfl, hz⟩
  have hfun : ∀ p ∈ poset.P, ∃! z, z ∈ M ∧ z = ZFSet.pair (check poset.one p) p := by
    intro p hp
    have hpM := hTrans poset.P_mem hp
    exact ⟨ZFSet.pair (check poset.one p) p,
      ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, rfl⟩,
      fun z ⟨_, hz⟩ => hz⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.replacement_of_definable hDef poset.P_mem hfun
  have heq : gDot poset.P poset.one = b := by
    ext z
    rw [mem_gDot, hb]
    constructor
    · rintro ⟨p, hpP, rfl⟩
      have hpM := hTrans poset.P_mem hpP
      exact ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, p, hpP, rfl⟩
    · rintro ⟨_, p, hpP, rfl⟩
      exact ⟨p, hpP, rfl⟩
  exact heq ▸ hbM

/-! ### Valuation `val G τ` and Generic Extension `M[G]` -/

/-- Auxiliary `Small` instance for the filtered set of pairs active under `G`. -/
instance small_val_sub (G : Set ZFSet.{u}) (τ : ZFSet.{u}) :
    Small.{u} { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } :=
  small_of_injective
    (f := fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
      (⟨z.val, z.property.1⟩ : τ))
    (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- Valuation `τ^G` of a `P`-name `τ` under a filter `G`. -/
def val (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
    val G (Classical.choose z.property.2))
termination_by τ.rank
decreasing_by
  obtain ⟨p, hpair, _⟩ := Classical.choose_spec z.property.2
  exact rank_lt_of_pair_mem_left (hpair ▸ z.property.1)

theorem mem_val {G : Set ZFSet.{u}} {τ x : ZFSet.{u}} :
    x ∈ val G τ ↔ ∃ σ p, ZFSet.pair σ p ∈ τ ∧ p ∈ G ∧ val G σ = x := by
  rw [val, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨z, hzτ, hex⟩, rfl⟩
    obtain ⟨p, hpair, hpG⟩ := Classical.choose_spec hex
    exact ⟨Classical.choose hex, p, hpair ▸ hzτ, hpG, rfl⟩
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    have hex : ∃ σ' p', ZFSet.pair σ p = ZFSet.pair σ' p' ∧ p' ∈ G := ⟨σ, p, rfl, hpG⟩
    refine ⟨⟨ZFSet.pair σ p, hmem, hex⟩, ?_⟩
    obtain ⟨p', hpair, _⟩ := Classical.choose_spec hex
    obtain ⟨hσeq, _⟩ := ZFSet.pair_inj.mp hpair
    exact congrArg (val G) hσeq.symm

theorem val_empty (G : Set ZFSet.{u}) : val G ∅ = ∅ := by
  ext x
  simp only [mem_val, ZFSet.notMem_empty, false_and, exists_const]

theorem val_check {G : Set ZFSet.{u}} {one : ZFSet.{u}} (hone : one ∈ G) (x : ZFSet.{u}) :
    val G (check one x) = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [mem_val]
    constructor
    · rintro ⟨σ, p, hmem, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hmem
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
      rwa [ih y hyx]
    · intro hzx
      exact ⟨check one z, one, mem_check.mpr ⟨z, hzx, rfl⟩, hone, ih z hzx⟩

theorem val_gDot {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    val G (gDot poset.P poset.one) = genericSet poset G := by
  ext x
  rw [mem_val, mem_genericSet hG.subset]
  constructor
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    obtain ⟨p', _, hpair⟩ := mem_gDot.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rwa [val_check hG.one_mem]
  · intro hxG
    exact ⟨check poset.one x, x, mem_gDot.mpr ⟨x, hG.subset hxG, rfl⟩, hxG,
      val_check hG.one_mem x⟩

/-- Rank never increases under valuation: `(val G τ).rank ≤ τ.rank`. -/
theorem rank_val_le (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : (val G τ).rank ≤ τ.rank := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [ZFSet.rank_le_iff]
    intro x hx
    obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hx
    have hlt : σ.rank < τ.rank := rank_lt_of_pair_mem_left hmem
    exact (ih σ.rank (hr ▸ hlt) σ rfl).trans_lt (hr ▸ hlt)

/-- The generic extension `M[G] = { τ^G | τ ∈ M, IsName P τ }`. -/
def genericExtension (M : Set ZFSet.{u}) (P : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x : ZFSet.{u} | ∃ τ ∈ M, IsName P τ ∧ val G τ = x }

/-- `M[G]` is a transitive class whenever `M` is transitive. -/
theorem isTransitiveClass_genericExtension {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    IsTransitiveClass (genericExtension M P G) := by
  rintro x y ⟨τ, hτM, hτName, rfl⟩ hyx
  obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hyx
  have hσM : σ ∈ M :=
    hM (hM (hM hτM hmem) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  exact ⟨σ, hσM, (hτName.of_pair_mem hmem).1, rfl⟩

/-- The ground model `M` is a subset of `M[G]`. -/
theorem subset_genericExtension {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {G : Set ZFSet.{u}} (hone : poset.one ∈ G) :
    M ⊆ genericExtension M poset.P G :=
  fun x hxM => ⟨check poset.one x, check_mem poset.one_mem hxM,
    isName_check poset.one_mem_P x, val_check hone x⟩

/-- The generic filter (as a `ZFSet`) belongs to `M[G]`. -/
theorem genericSet_mem_genericExtension {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    genericSet poset G ∈ genericExtension M poset.P G :=
  ⟨gDot poset.P poset.one, gDot_mem poset, isName_gDot poset.one_mem_P, val_gDot hG⟩

/-- If `M` is countable, then `M[G]` is countable. -/
theorem countable_genericExtension {M : Set ZFSet.{u}} (hM : M.Countable)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    (genericExtension M P G).Countable := by
  have hsub : genericExtension M P G ⊆ val G '' M := by
    rintro x ⟨τ, hτM, _, rfl⟩
    exact ⟨τ, hτM, rfl⟩
  exact (hM.image (val G)).mono hsub

/-- Simple name constructors used for Pairing and Union in `M[G]`. -/
def upairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair σ one, ZFSet.pair τ one}

theorem isName_upairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (upairName one σ τ) := by
  rw [isName_iff]
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ⟨σ, one, rfl, hone, hσ⟩
  · exact ⟨τ, one, rfl, hone, hτ⟩

theorem val_upairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (upairName one σ τ) = {val G σ, val G τ} := by
  ext x
  rw [mem_val, ZFSet.mem_pair]
  constructor
  · rintro ⟨η, p, hmem, _, rfl⟩
    rcases ZFSet.mem_pair.mp hmem with h | h <;>
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h
      simp
  · rintro (rfl | rfl)
    · exact ⟨σ, one, ZFSet.mem_pair.mpr (Or.inl rfl), hone, rfl⟩
    · exact ⟨τ, one, ZFSet.mem_pair.mpr (Or.inr rfl), hone, rfl⟩

/-- Union name `⋃̃ τ = { ⟨π, r⟩ | ∃ σ p q, ⟨σ, p⟩ ∈ τ ∧ ⟨π, q⟩ ∈ σ ∧ r ≤ p ∧ r ≤ q }`. -/
def unionName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun π r => ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
      ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q)
    (tc τ) poset.P

theorem unionName_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτM : τ ∈ M) : unionName poset τ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun π r =>
      ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
        ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q) :=
    (Delta0Pred.bex_const hTrans (dom_mem hτM)
      (Delta0Pred.bex_const hTrans poset.P_mem
        (Delta0Pred.bex_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hτM 2 1).and
            ((Delta0Pred.pair_mem hTrans hNe 3 0 2).and
              ((poset.delta0_le 4 1).and (poset.delta0_le 4 0))))))).toDefinable
  exact TransitiveModel.pairSep_mem hDef (tc_mem hτM) poset.P_mem

theorem isName_unionName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτ : IsName poset.P τ) : IsName poset.P (unionName poset τ) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨π, _, r, hrP, rfl, σ, _, p, _, q, _, hστ, hπσ, _, _⟩ := ZFSet.mem_pairSep.mp hz
  have hσ := (hτ.of_pair_mem hστ).1
  exact ⟨π, r, rfl, hrP, (hσ.of_pair_mem hπσ).1⟩

theorem val_unionName {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) {τ : ZFSet.{u}} :
    val G (unionName poset τ) = ZFSet.sUnion (val G τ) := by
  ext x
  rw [mem_val, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨π, r, hmem, hrG, rfl⟩
    obtain ⟨π', _, r', _, hpair, σ, _, p, hpP, q, hqP, hστ, hπσ, hrp, hrq⟩ :=
      ZFSet.mem_pairSep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    refine ⟨val G σ, mem_val.mpr ⟨σ, p, hστ, hG.upward hrG hpP hrp, rfl⟩,
      mem_val.mpr ⟨π, q, hπσ, hG.upward hrG hqP hrq, rfl⟩⟩
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨σ, p, hστ, hpG, rfl⟩ := mem_val.mp hy
    obtain ⟨π, q, hπσ, hqG, rfl⟩ := mem_val.mp hxy
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    have hπU : π ∈ tc τ := by
      have htc := isTransitive_tc τ
      have h1 : ZFSet.pair σ p ∈ tc τ := subset_tc τ hστ
      have h2 : ({σ} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h1
      have h3 : σ ∈ tc τ := htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h2
      have h4 : ZFSet.pair π q ∈ tc τ := htc.mem_trans hπσ h3
      have h5 : ({π} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h4
      exact htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h5
    refine ⟨π, r, ZFSet.mem_pairSep.mpr ⟨π, hπU, r, hG.subset hrG, rfl, σ, mem_dom.mpr ⟨p, hστ⟩,
      p, hG.subset hpG, q, hG.subset hqG, hστ, hπσ, hrp, hrq⟩, hrG, rfl⟩

end TopologyByExample.Forcing

end
end _Consolidated_002
