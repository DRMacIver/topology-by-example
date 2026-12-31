/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.SmallSplitting.Diagonal
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.IndependentSplitting.Extension

/-!
# Towers and countable posets under diagonal choice

Diagonal choice for `ℵ₁` families (`DiagonalIn`) implies `𝔱 > ℵ₁` and `cov(ℳ) > ℵ₁`.

* `DiagonalIn.not_towerNumberEqAleph1In`: for a sequence of sets `T ξ` choose values `φ i > i` in
  the sets `T ξ`. The values form an infinite set almost contained in each `T ξ`.
* `DiagonalIn.exists_filter`: for a countable poset and `ℵ₁` dense sets choose for each pair of
  a number and a condition a stronger condition. Iterating this function gives a decreasing sequence
  which meets each of the dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FilterMiller CccPrecaliber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Diagonal choice implies `𝔱 > ℵ₁`. -/
theorem DiagonalIn.not_towerNumberEqAleph1In (h : DiagonalIn M) : ¬ TowerNumberEqAleph1In M := by
  rintro ⟨T, hT, -, hTf, hTi, hTd, hTn⟩
  have hO : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem (M := M) (omega_mem (M := M))
  have hTF := isFunction_of_isFunc hTf
  have hp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : ZFSet.pair ξ (apply T ξ) ∈ T :=
    pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ hξ)
  let A (ξ : ZFSet.{u}) : Set ℕ := {n | ∃ i v, n = Nat.pair i v ∧ i < v ∧
    ∃ b ∈ powersetIn M ZFSet.omega, ZFSet.pair ξ b ∈ T ∧ en v ∈ b}
  have hA {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (i v : ℕ) :
      Nat.pair i v ∈ A ξ ↔ i < v ∧ zfNat v ∈ apply T ξ := by
    constructor
    · rintro ⟨i', v', he, h1, b, -, hb, h2⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      exact ⟨h1, apply_eq_of_mem hTF hb ▸ h2⟩
    · exact fun ⟨h1, h2⟩ ↦ ⟨i, v, rfl, h1, _, apply_mem_codomain hTf hξ, hp hξ, h2⟩
  obtain ⟨φ, hφ, hφA⟩ := h A (by
    have h : DefinablePred M (fun ρ ↦ ∃ i v, de ℕ (ρ 1) = Nat.pair i v ∧ i < v ∧
        ∃ b ∈ powersetIn M ZFSet.omega, ZFSet.pair (ρ 0) b ∈ T ∧ en v ∈ b) := by
      have h1 : DefTerm M (fun ρ ↦ en (de ℕ (ρ 1))) := .en (.ofDef (.var 1))
      zfdef [h1]
    exact h) fun F hF i ↦ by
      have hFf := finite_of_mem_finSubsetsIn hO hF
      have hFs := ((mem_finSubsetsIn hO).mp hF).2.1
      obtain ⟨η, hη, hb⟩ := exists_aleph1In_above_finite hFf fun x hx ↦ hFs hx
      have hN (ξ : ZFSet.{u}) (hξ : ξ ∈ F) : ∃ m : ℕ, ∀ v, m < v → zfNat v ∈ apply T η →
          zfNat v ∈ apply T ξ := by
        obtain ⟨N, hN, h⟩ := (hTd ξ (hFs hξ) η hη (hb ξ hξ)).1
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
        exact ⟨m, fun v hv h' ↦ h _ h' (zfNat_mem_iff.mpr hv)⟩
      choose! m hm using hN
      obtain ⟨x, hx, hv⟩ := (hTi η hη).2 (zfNat (max i (hFf.toFinset.sup m))) (zfNat_mem_omega _)
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp ((hTi η hη).1 hx)
      have hv := zfNat_mem_iff.mp hv
      refine ⟨v, fun ξ hξ ↦ (hA (hFs hξ) i v).mpr ⟨(le_max_left _ _).trans_lt hv,
        hm ξ hξ v ?_ hx⟩⟩
      exact ((Finset.le_sup (hFf.mem_toFinset.mpr hξ)).trans (le_max_right _ _)).trans_lt hv
  let S : Set ℕ := {v | ∃ i, i < φ i ∧ v = φ i}
  have hS : st S ∈ M := by
    have hφt {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
        FilterMiller.Term M (fun ρ ↦ φ (a ρ)) :=
      Term.app1 (F := φ) ((hφ.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl) ha
    have h' : DefinablePred M (fun ρ ↦ ∃ i, i < φ i ∧ de ℕ (ρ 0) = φ i) := by zfdef [hφt]
    exact STerm.real h'
  obtain ⟨ξ, hξ, hn⟩ := hTn (st S) ((mem_powersetIn omega_mem).mpr ⟨hS, st_subset S⟩)
    ⟨st_subset S, fun N hN ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
      have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
      obtain ⟨i₀, hi₀⟩ := hφA _ h0
      have h1 := ((hA h0 _ _).mp (hi₀ (max m i₀) (le_max_right _ _))).1
      exact ⟨_, mem_st.mpr ⟨_, ⟨_, h1, rfl⟩, rfl⟩, zfNat_mem_iff.mpr
        ((le_max_left _ _).trans_lt h1)⟩⟩
  obtain ⟨i₀, hi₀⟩ := hφA ξ hξ
  refine hn ⟨zfNat ((Finset.range i₀).sup φ), zfNat_mem_omega _, fun x hx hv ↦ ?_⟩
  obtain ⟨_, ⟨i, -, rfl⟩, rfl⟩ := mem_st.mp hx
  have hv := zfNat_mem_iff.mp hv
  refine ((hA hξ _ _).mp (hi₀ i ?_)).2
  by_contra! hi
  exact (Finset.le_sup (f := φ) (Finset.mem_range.mpr hi)).not_gt hv

/-- Under diagonal choice there is, for each countable poset and at most `ℵ₁` dense sets, a filter
which meets the dense sets. -/
theorem DiagonalIn.exists_filter (h : DiagonalIn M) (P : ForcingPoset M)
    (hP : IsCountableIn M P.P) {D : ZFSet.{u}} (hD : D ∈ M)
    (hDi : HasInjectionIn M D (aleph1In M)) (hDd : ∀ d ∈ D, P.IsDense d) :
    ∃ H ∈ M, H ⊆ P.P ∧ P.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ P.P, P.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) ∧ ∀ d ∈ D, ∃ p ∈ H, p ∈ d := by
  obtain ⟨j, hj, hjf, hji⟩ := hP
  obtain ⟨e, he, hef, hei⟩ := hDi
  have hPM := P.P_mem
  have hle := P.le_mem
  have hO : aleph1In M ∈ M := aleph1In_mem
  have hjp (p : ZFSet.{u}) (hp : p ∈ P.P) : ∃ n : ℕ, ZFSet.pair p (en n) ∈ j := by
    obtain ⟨y, hy, -⟩ := hjf.2 p hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hjf.1 hy)).2
    exact ⟨n, hy⟩
  have hju {p q : ZFSet.{u}} {n : ℕ} (hp : ZFSet.pair p (en n) ∈ j) (hq : ZFSet.pair q (en n) ∈ j) :
      p = q := hji _ (ZFSet.pair_mem_prod.mp (hjf.1 hp)).1 _ (ZFSet.pair_mem_prod.mp (hjf.1 hq)).1 _
    (en_mem_omega n) hp hq
  have hen {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
      DefTerm M (fun ρ ↦ en (a ρ)) := .en ha
  let L (a b : ℕ) : Prop := ∃ p ∈ P.P, ∃ q ∈ P.P, ZFSet.pair p (en a) ∈ j ∧
    ZFSet.pair q (en b) ∈ j ∧ ZFSet.pair p q ∈ P.le
  have hL {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) (hb : FilterMiller.Term M b) :
      DefinablePred M (fun ρ ↦ L (a ρ) (b ρ)) := by
    refine rel2 (R := L) ?_ ha hb
    unfold L
    zfdef [hen]
  -- the values below a condition which belong to the lower set of a dense set
  let A (ξ : ZFSet.{u}) : Set ℕ := {n | ∀ k a v, n = Nat.pair (Nat.pair k a) v → ∀ p ∈ P.P,
    ZFSet.pair p (en a) ∈ j → ∃ q ∈ P.P, ZFSet.pair q (en v) ∈ j ∧ ZFSet.pair q p ∈ P.le ∧
      ∀ d ∈ D, ZFSet.pair d ξ ∈ e → ∃ r ∈ P.P, r ∈ d ∧ ZFSet.pair q r ∈ P.le}
  obtain ⟨φ, hφ, hφA⟩ := h A (by
    have h : DefinablePred M (fun ρ ↦ ∀ k a v, de ℕ (ρ 1) = Nat.pair (Nat.pair k a) v → ∀ p ∈ P.P,
        ZFSet.pair p (en a) ∈ j → ∃ q ∈ P.P, ZFSet.pair q (en v) ∈ j ∧ ZFSet.pair q p ∈ P.le ∧
          ∀ d ∈ D, ZFSet.pair d (ρ 0) ∈ e → ∃ r ∈ P.P, r ∈ d ∧ ZFSet.pair q r ∈ P.le) := by
      zfdef [hen]
    exact h) fun F hF n ↦ by
      by_cases hn : ∃ p, ZFSet.pair p (en (Nat.unpair n).2) ∈ j
      swap
      · refine ⟨0, fun ξ _ k a v he p _ hp ↦ (hn ⟨p, ?_⟩).elim⟩
        rwa [(Nat.pair_eq_pair.mp he).1, Nat.unpair_pair]
      obtain ⟨p, hp⟩ := hn
      have hpP := (ZFSet.pair_mem_prod.mp (hjf.1 hp)).1
      have hFf := finite_of_mem_finSubsetsIn hO hF
      have key : ∀ s : Set ZFSet.{u}, s.Finite → ∃ q, P.Le q p ∧ ∀ ξ ∈ s, ∀ d ∈ D,
          ZFSet.pair d ξ ∈ e → ∃ r ∈ P.P, r ∈ d ∧ P.Le q r := fun s hs ↦ by
        induction s, hs using Set.Finite.induction_on with
        | empty => exact ⟨p, P.le_refl p hpP, fun _ h ↦ h.elim⟩
        | @insert ξ s _ _ ih =>
          obtain ⟨q, hq, h⟩ := ih
          by_cases hd : ∃ d ∈ D, ZFSet.pair d ξ ∈ e
          swap
          · refine ⟨q, hq, fun ζ hζ d hdD hdζ ↦ ?_⟩
            rcases hζ with rfl | hζ
            exacts [(hd ⟨d, hdD, hdζ⟩).elim, h ζ hζ d hdD hdζ]
          obtain ⟨d, hdD, hdξ⟩ := hd
          obtain ⟨r, hrd, hrq⟩ := (hDd d hdD) q hq.mem_left
          refine ⟨r, hrq.trans hq, fun ζ hζ d' hd' hdζ ↦ ?_⟩
          rcases hζ with rfl | hζ
          · obtain rfl := hei _ hdD _ hd' _ (ZFSet.pair_mem_prod.mp (hef.1 hdξ)).2 hdξ hdζ
            exact ⟨r, hrq.mem_left, hrd, P.le_refl r hrq.mem_left⟩
          · obtain ⟨r', h1, h2, h3⟩ := h ζ hζ d' hd' hdζ
            exact ⟨r', h1, h2, hrq.trans h3⟩
      obtain ⟨q, hq, h⟩ := key _ hFf
      obtain ⟨v, hv⟩ := hjp q hq.mem_left
      refine ⟨v, fun ξ hξ k a w he p' _ hp' ↦ ?_⟩
      obtain ⟨h1, rfl⟩ := Nat.pair_eq_pair.mp he
      rw [h1, Nat.unpair_pair] at hp
      obtain rfl := hju hp hp'
      exact ⟨q, hq.mem_left, hv, hq, h ξ hξ⟩
  -- the decreasing sequence
  classical
  obtain ⟨o, ho⟩ := hjp _ P.one_mem_P
  let s (n : ℕ) : ℕ := Nat.rec (motive := fun _ ↦ ℕ) o
    (fun k v ↦ if L (φ (Nat.pair k v)) v then φ (Nat.pair k v) else v) n
  have hφt {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
      FilterMiller.Term M (fun ρ ↦ φ (a ρ)) :=
    Term.app1 (F := φ) ((hφ.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl) ha
  have hs {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
      FilterMiller.Term M (fun ρ ↦ s (a ρ)) := by
    have hv : FilterMiller.Term M (fun ρ : ℕ → ZFSet.{u} ↦
        φ (Nat.pair (de ℕ (ρ 0)) (de ℕ (ρ 1)))) :=
      hφt (.natPair (.ofDef (.var 0)) (.ofDef (.var 1)))
    exact Term.natRec (b := fun _ ↦ o) (s := fun k v _ ↦
      if L (φ (Nat.pair k v)) v then φ (Nat.pair k v) else v) (.const o)
      (.ite (hL hv (.ofDef (.var 1))) hv (.ofDef (.var 1))) ha
  have hsn (n : ℕ) : s (n + 1) = if L (φ (Nat.pair n (s n))) (s n) then φ (Nat.pair n (s n))
    else s n := rfl
  have hsP (n : ℕ) : ∃ p ∈ P.P, ZFSet.pair p (en (s n)) ∈ j := by
    induction n with
    | zero => exact ⟨_, P.one_mem_P, ho⟩
    | succ n ih =>
      rw [hsn]
      split_ifs with h
      · obtain ⟨p, hp, _, _, h1, _⟩ := h
        exact ⟨p, hp, h1⟩
      · exact ih
  choose p hpP hpj using hsP
  have hpn (n : ℕ) : P.Le (p (n + 1)) (p n) := by
    have h := hpj (n + 1)
    rw [hsn] at h
    split_ifs at h with h'
    · obtain ⟨x, -, y, -, h1, h2, h3⟩ := h'
      obtain rfl := hju h h1
      obtain rfl := hju (hpj n) h2
      exact h3
    · rw [hju h (hpj n)]
      exact P.le_refl _ (hpP n)
  have hmono {m n : ℕ} (hmn : m ≤ n) : P.Le (p n) (p m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact P.le_refl _ (hpP m)
    | succ n _ ih => exact (hpn n).trans ih
  have hH : ZFSet.sep (fun q ↦ ∃ n, ∃ x ∈ P.P, ZFSet.pair x (en (s n)) ∈ j ∧
      ZFSet.pair x q ∈ P.le) P.P ∈ M := sep_mem_of_definable (by zfdef [hen, hs]) hPM
  have hHm {q : ZFSet.{u}} : q ∈ ZFSet.sep (fun q ↦ ∃ n, ∃ x ∈ P.P, ZFSet.pair x (en (s n)) ∈ j ∧
      ZFSet.pair x q ∈ P.le) P.P ↔ ∃ n, P.Le (p n) q := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, x, _, h1, h2⟩ ↦ ⟨n, hju (hpj n) h1 ▸ h2⟩,
      fun ⟨n, h⟩ ↦ ⟨h.mem_right, n, p n, hpP n, hpj n, h⟩⟩
  refine ⟨_, hH, ZFSet.sep_subset, hHm.mpr ⟨0, P.le_one _ (hpP 0)⟩, fun x hx q _ h ↦ ?_,
    fun x hx y hy ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hHm.mp hx
    exact hHm.mpr ⟨n, hn.trans h⟩
  · obtain ⟨n, hn⟩ := hHm.mp hx
    obtain ⟨m, hm⟩ := hHm.mp hy
    exact ⟨p (max n m), hHm.mpr ⟨_, P.le_refl _ (hpP _)⟩, (hmono (le_max_left _ _)).trans hn,
      (hmono (le_max_right _ _)).trans hm⟩
  · obtain ⟨ξ, hξ, -⟩ := hef.2 d hd
    obtain ⟨n, hn⟩ := hφA ξ (ZFSet.pair_mem_prod.mp (hef.1 hξ)).2
    obtain ⟨q, hqP, h1, h2, h3⟩ := hn (Nat.pair n (s n)) (Nat.left_le_pair _ _) n (s n) _ rfl
      (p n) (hpP n) (hpj n)
    obtain ⟨r, -, hrd, hqr⟩ := h3 d hd hξ
    have h4 := hpj (n + 1)
    rw [hsn, ite_eq_left ⟨q, hqP, p n, hpP n, h1, hpj n, h2⟩] at h4
    obtain rfl := hju h4 h1
    exact ⟨r, hHm.mpr ⟨n + 1, hqr⟩, hrd⟩

/-- Diagonal choice implies `cov(ℳ) > ℵ₁`. -/
theorem DiagonalIn.not_meagreCoveringEqAleph1In (h : DiagonalIn M) :
    ¬ MeagreCoveringEqAleph1In M :=
  not_meagreCoveringEqAleph1In_of_countable_forcing fun P hP _ hD hDi hDd ↦
    h.exists_filter P hP hD hDi hDd

end TopologyByExample.Forcing
