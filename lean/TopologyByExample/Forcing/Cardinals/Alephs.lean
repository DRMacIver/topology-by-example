/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# The infinite cardinals `ℵ_n` and `ℵ_ω` of a model

The cardinals `ℵ_n` for natural numbers `n`, computed in a transitive model, the sequence of these
cardinals as an element of the model, and its supremum `ℵ_ω`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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

section Extension

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- If `M ⊆ N` and the cardinals `ℵ_n` of `M` with `n ≥ 1` are cardinals of `N`, then `ℵ_n` is the
same in both models. -/
theorem alephNatIn_eq_of_subset (hMN : M ⊆ N) (h : ∀ n, IsCardinalIn N (alephNatIn M (n + 1)))
    (n : ℕ) : alephNatIn N n = alephNatIn M n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [alephNatIn, ih]
    exact cardSuccIn_eq_of_subset hMN (alephNatIn_mem n) ((h n).2 _ (alephNatIn_mem_succ n))

/-- If `ℵ_n` is the same in two models for all `n`, then so is `ℵ_ω`. -/
theorem alephOmegaIn_eq_of_alephNatIn (h : ∀ n, alephNatIn N n = alephNatIn M n) :
    alephOmegaIn N = alephOmegaIn M := by
  ext x
  simp only [mem_alephOmegaIn_iff, h]

end Extension

end TopologyByExample.Forcing
