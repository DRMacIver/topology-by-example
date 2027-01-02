/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Copies of Hechler forcing with fixed codes

A copy of Hechler forcing on `ω₁` codes the conditions by countable ordinals. Here the codes of
countably many simple conditions are prescribed in the ground model. The position of any other
code with respect to these codes determines its condition. So codes in two copies over the same
model can be compared, and the comparison does not depend on the way the copies were obtained.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {s t φ ψ : ZFSet.{u}}

/-- The function `φ` has the value `k` at `u` and the value `∅` at all other sequences. -/
@[expose] def IsDelta (u k φ : ZFSet.{u}) : Prop :=
  ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair v a ∈ φ ↔ (v = u ∧ a = k) ∨ (v ≠ u ∧ a = ∅)

/-- The triples of two finite sequences and a natural number. -/
noncomputable abbrev Triples : ZFSet.{u} := ZFSet.prod (ZFSet.prod natSeqs natSeqs) ZFSet.omega

/-- In the copy given by `e`, the value of `C` at a triple `(t, u, k)` codes the condition with
the stem `t` and the function with value `k` at `u` and `∅` elsewhere. -/
@[expose] def Coded (N : Set ZFSet.{u}) [TransitiveModel N] (O C e : ZFSet.{u}) : Prop :=
  ∀ t ∈ natSeqs.{u}, ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ n ∈ O,
    ZFSet.pair (ZFSet.pair (ZFSet.pair t u) k) n ∈ C → ∀ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
      IsDelta u k φ → ZFSet.pair n (ZFSet.pair t φ) ∈ e

/-- A function with a single prescribed value exists. -/
theorem exists_isDelta {N : Set ZFSet.{u}} [TransitiveModel N] {u k : ZFSet.{u}}
    (hu : u ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, IsDelta u k φ := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have huN := TransitiveModel.trans hFS hu
  have hkN := TransitiveModel.trans hW hk
  let φ := ZFSet.sep (fun z ↦ ∃ v ∈ natSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, z = ZFSet.pair v a ∧
    ((v = u ∧ a = k) ∨ (v ≠ u ∧ a = ∅))) (ZFSet.prod natSeqs ZFSet.omega)
  have hφ : φ ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hFS hW)
  have hd : IsDelta u k φ := by
    intro v hv a ha
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ha⟩, v, hv, a, ha,
      rfl, h⟩⟩
    rintro ⟨-, v', -, a', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨φ, (mem_funsIn hFS hW).mpr ⟨hφ, ZFSet.sep_subset, fun v hv ↦ ?_⟩, hd⟩
  have hm {a : ZFSet.{u}} (h : ZFSet.pair v a ∈ φ) :=
    (hd v hv a (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).2).mp h
  by_cases h : v = u
  · exact ⟨k, (hd v hv k hk).mpr (.inl ⟨h, rfl⟩), fun a ha ↦
      (hm ha).elim And.right fun h' ↦ (h'.1 h).elim⟩
  · exact ⟨∅, (hd v hv ∅ ZFSet.omega_zero).mpr (.inr ⟨h, rfl⟩), fun a ha ↦
      (hm ha).elim (fun h' ↦ (h h'.1).elim) And.right⟩

/-- The values of a function with one prescribed value. -/
theorem IsDelta.apply {u k φ : ZFSet.{u}} (h : IsDelta u k φ) (hk : k ∈ ZFSet.omega.{u})
    (hφ : ZFSet.IsFunc natSeqs.{u} ZFSet.omega φ) {v : ZFSet.{u}} (hv : v ∈ natSeqs.{u}) :
    (v = u → apply φ v = k) ∧ (v ≠ u → apply φ v = ∅) :=
  ⟨fun e ↦ ((pair_mem_iff_eq_apply hφ hv).mp ((h v hv k hk).mpr (.inl ⟨e, rfl⟩))).symm,
    fun e ↦ ((pair_mem_iff_eq_apply hφ hv).mp
      ((h v hv ∅ ZFSet.omega_zero).mpr (.inr ⟨e, rfl⟩))).symm⟩

private theorem delta0_triple (t u k n c : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (ρ t) (ρ u)) (ρ k)) (ρ n) ∈ ρ c) :=
  (PureDelta0.bex_pair_mem c ((PureDelta0.eq 0 (n + 2)).and (PureDelta0.bex_pair 1
    ((PureDelta0.eq 0 (k + 4)).and (PureDelta0.isPair (t + 4) (u + 4) 1))))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩
        exact h
      · exact fun h ↦ ⟨_, _, h, rfl, _, _, rfl, rfl, rfl⟩

private def Raw' (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ F ∈ T, ∃ c ∈ T, ρ 2 = ZFSet.pair F c ∧ ∃ e ∈ T,
    ((∀ ξ ∈ ρ 1, ∃ s ∈ F, ∃ φ ∈ T, ZFSet.IsFunc F w φ ∧ ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
    (∀ s ∈ F, ∀ φ ∈ T, ZFSet.IsFunc F w φ → ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
    (∃ z ∈ w, ∃ φ ∈ T, z = ∅ ∧ ZFSet.IsFunc F w φ ∧ (∀ u ∈ F, ZFSet.pair u z ∈ φ) ∧
      ZFSet.pair z (ZFSet.pair z φ) ∈ e) ∧
    ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ s ∈ F, ∀ t ∈ F, ∀ φ ∈ T, ∀ ψ ∈ T,
      ZFSet.IsFunc F w φ → ZFSet.IsFunc F w ψ → ZFSet.pair ξ (ZFSet.pair s φ) ∈ e →
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e → (ZFSet.pair ξ η ∈ ρ 0 ↔ t ⊆ s ∧
        (∀ u ∈ F, ∀ a ∈ w, ZFSet.pair u a ∈ ψ → ∀ b ∈ w, ZFSet.pair u b ∈ φ → a ⊆ b) ∧
        ∀ u ∈ F, ∀ k ∈ w, t ⊆ u → (∃ v ∈ F, v = snoc u k ∧ v ⊆ s) →
          ∀ a ∈ w, ZFSet.pair u a ∈ ψ → a ⊆ k)) ∧
    ∀ t ∈ F, ∀ u ∈ F, ∀ k ∈ w, ∀ n ∈ ρ 1, ZFSet.pair (ZFSet.pair (ZFSet.pair t u) k) n ∈ c →
      ∀ φ ∈ T, ZFSet.IsFunc F w φ → (∀ v ∈ F, ∀ a ∈ w, ZFSet.pair v a ∈ φ ↔
        (v = u ∧ a = k) ∨ (v ≠ u ∧ a = ∅)) → ZFSet.pair n (ZFSet.pair t φ) ∈ e

private theorem pureFormula_raw' : PureFormula Raw'.{u} := by
  have c (ξ s φ e : ℕ) := (pair_pair_mem.{u} ξ s φ e).toPureFormula
  have f (w φ p : ℕ) := (PureDelta0.isFunc.{u} p w φ).toPureFormula
  -- after the quantifiers the parameters are `e, c, F, w, R, O`
  have h1 := PureFormula.ball 5 (PureFormula.bex 3 (PureFormula.ex ((f 6 0 5).and (c 2 1 0 3))))
  have h2 := PureFormula.ball 2 (PureFormula.all ((f 5 0 4).imp (PureFormula.bex 7 (c 0 2 1 3))))
  have h3 := PureFormula.bex 3 (PureFormula.ex ((PureDelta0.isEmpty 1).toPureFormula.and
    ((f 5 0 4).and ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 1)).toPureFormula.and
      (c 1 1 0 2)))))
  have h4 := PureFormula.ball 5 (PureFormula.ball 6 (PureFormula.ball 4 (PureFormula.ball 5
    (PureFormula.all (PureFormula.all ((f 9 1 8).imp ((f 9 0 8).imp ((c 5 3 1 6).imp
      ((c 4 2 0 6).imp ((PureDelta0.pair_mem 5 4 10).iff
        (delta0_le 9 8 2 3 1 0)).toPureFormula)))))))))
  have h5 := PureFormula.ball 2 (PureFormula.ball 3 (PureFormula.ball 5 (PureFormula.ball 8
    ((delta0_triple 3 2 1 0 5).toPureFormula.imp (PureFormula.all ((f 8 0 7).imp
      ((PureDelta0.ball 7 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 2).iff
        (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 4)).or
          ((PureDelta0.eq 1 5).not.and (PureDelta0.isEmpty 0)))))).toPureFormula.imp
        (c 1 4 0 5))))))))
  exact PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex (PureFormula.ex ((PureDelta0.isPair 1 0 5).toPureFormula.and
      (PureFormula.ex ((h1.and (h2.and (h3.and h4))).and h5))))))

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem raw'_iff {R O C : ZFSet.{u}} (hC : C ∈ N) :
    Raw' N (FSBook.env R O (ZFSet.pair natSeqs C)) ↔ ∃ e ∈ N, IsCopy N R O e ∧ Coded N O C e := by
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) natSeqs_mem omega_mem
  have h1 : FSBook.env R O (ZFSet.pair natSeqs C) 1 = O := rfl
  have h2 : FSBook.env R O (ZFSet.pair natSeqs C) 2 = ZFSet.pair natSeqs C := rfl
  have h0 : FSBook.env R O (ZFSet.pair natSeqs C) 0 = R := rfl
  unfold Raw'
  rw [h0, h1, h2]
  constructor
  · rintro ⟨_, -, rfl, F, -, c, -, hp, e, he, ⟨ha, hb, ⟨_, hz, φ, hφ, rfl, hφf, hφz, hφe⟩, hd⟩, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ hb s hs φ (hF.mp hφ).1 (hF.mp hφ).2,
      ⟨φ, hF.mpr ⟨hφ, hφf⟩, fun u hu ↦ ((pair_mem_iff_eq_apply hφf hu).mp (hφz u hu)).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ h h' ↦ ?_⟩, fun t ht u hu k hk n hn h φ hφ hd ↦
        hc t ht u hu k hk n hn h φ (hF.mp hφ).1 (hF.mp hφ).2 hd⟩
    · obtain ⟨s, hs, φ, hφ, hf, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, hF.mpr ⟨hφ, hf⟩, h⟩
    · rw [hF] at hφ hψ
      rw [hd ξ hξ η hη s hs t ht φ hφ.1 ψ hψ.1 hφ.2 hψ.2 h h', raw_le_iff hφ.2 hψ.2]
  · rintro ⟨e, he, ⟨ha, hb, ⟨φ, hφ, hz, hφe⟩, hd⟩, hc⟩
    refine ⟨_, omega_mem, rfl, natSeqs, natSeqs_mem, C, hC, rfl, e, he, ⟨fun ξ hξ ↦ ?_,
      fun s hs φ h h' ↦ hb s hs φ (hF.mpr ⟨h, h'⟩),
      ⟨∅, ZFSet.omega_zero, φ, (hF.mp hφ).1, rfl, (hF.mp hφ).2, fun u hu ↦
        (pair_mem_iff_eq_apply (hF.mp hφ).2 hu).mpr (hz u hu).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ hφf hψf h h' ↦ ?_⟩,
      fun t ht u hu k hk n hn h φ hφ hφf hd ↦ hc t ht u hu k hk n hn h φ (hF.mpr ⟨hφ, hφf⟩) hd⟩
    · obtain ⟨s, hs, φ, hφ, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, (hF.mp hφ).1, (hF.mp hφ).2, h⟩
    · rw [raw_le_iff hφf hψf]
      exact hd ξ hξ η hη s hs t ht φ (hF.mpr ⟨hφ, hφf⟩) ψ (hF.mpr ⟨hψ, hψf⟩) h h'

/-- A surjection may be given prescribed values on a set of places that are not needed for the
other values. -/
private theorem exists_prescribed {A B P : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    {b : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) (hP : P ∈ N) (hb : b ∈ B)
    (hPl : ∀ y ∈ B, ∃ x ∈ A, ZFSet.pair y x ∈ P)
    (hPi : ∀ y ∈ B, ∀ z ∈ B, ∀ x, ZFSet.pair y x ∈ P → ZFSet.pair z x ∈ P → y = z)
    (hQ : Definable2 N Q) (hQu : ∀ x y z, Q x y → Q x z → y = z)
    (hPQ : ∀ x y z, ZFSet.pair y x ∈ P → ¬ Q x z) {a : ZFSet.{u}} (ha : a ∈ A)
    (haP : ∀ y, ZFSet.pair y a ∉ P) (haQ : ∀ y, ¬ Q a y) :
    ∃ e ∈ N, ZFSet.IsFunc A B e ∧ (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ZFSet.pair a b ∈ e ∧
      ∀ x ∈ A, ∀ y ∈ B, Q x y → ZFSet.pair x y ∈ e := by
  let D (x y : ZFSet.{u}) := ZFSet.pair y x ∈ P ∨ Q x y ∨
    (y = b ∧ ∀ z ∈ B, ZFSet.pair z x ∉ P ∧ ¬ Q x z)
  have hbN := TransitiveModel.trans hB hb
  let e := ZFSet.sep (fun p ↦ ∃ x ∈ A, ∃ y ∈ B, p = ZFSet.pair x y ∧ D x y) (ZFSet.prod A B)
  have he : e ∈ N := sep_mem_of_definable (by zfdef [hQ]) (prod_mem hA hB)
  have hm (x y : ZFSet.{u}) : ZFSet.pair x y ∈ e ↔ x ∈ A ∧ y ∈ B ∧ D x y := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, x, h1, y, h2, rfl, h3⟩⟩
    rintro ⟨-, x', h1, y', h2, h, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨h1, h2, h3⟩
  refine ⟨e, he, ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun y hy ↦ ?_, (hm _ _).mpr ⟨ha, hb,
    .inr (.inr ⟨rfl, fun z _ ↦ ⟨haP z, haQ z⟩⟩)⟩, fun x hx y hy h ↦
      (hm _ _).mpr ⟨hx, hy, .inr (.inl h)⟩⟩
  · have hu {y z : ZFSet.{u}} (hy : y ∈ B) (hz : z ∈ B) (h : D x y) (h' : D x z) : y = z := by
      rcases h with h | h | h <;> rcases h' with h' | h' | h'
      · exact hPi y hy z hz x h h'
      · exact (hPQ _ _ _ h h').elim
      · exact ((h'.2 y hy).1 h).elim
      · exact (hPQ _ _ _ h' h).elim
      · exact hQu x y z h h'
      · exact ((h'.2 y hy).2 h).elim
      · exact ((h.2 z hz).1 h').elim
      · exact ((h.2 z hz).2 h').elim
      · exact h.1.trans h'.1.symm
    obtain ⟨y, hy, h⟩ : ∃ y ∈ B, D x y := by
      by_cases h : ∃ y ∈ B, ZFSet.pair y x ∈ P ∨ Q x y
      · obtain ⟨y, hy, h⟩ := h
        exact ⟨y, hy, h.imp id .inl⟩
      · push Not at h
        exact ⟨b, hb, .inr (.inr ⟨rfl, h⟩)⟩
    exact ⟨y, (hm _ _).mpr ⟨hx, hy, h⟩, fun z hz ↦
      let ⟨_, hz, h'⟩ := (hm _ _).mp hz
      hu hz hy h' h⟩
  · obtain ⟨x, hx, h⟩ := hPl y hy
    exact ⟨x, hx, (hm _ _).mpr ⟨hx, hy, .inl h⟩⟩

/-- The code of a triple, given by an injection of pairs of a countable ordinal and a triple. -/
@[expose] noncomputable def codeMap (O J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ x ∈ Triples.{u}, ∃ m ∈ O, z = ZFSet.pair x (insert m m) ∧
    ZFSet.pair (ZFSet.pair ∅ x) m ∈ J) (ZFSet.prod Triples O)

theorem triples_mem : Triples.{u} ∈ N := prod_mem (prod_mem natSeqs_mem natSeqs_mem) omega_mem

/-- The map of codes belongs to the model. -/
theorem codeMap_mem {O J : ZFSet.{u}} (hO : O ∈ N) (hJ : J ∈ N) : codeMap O J ∈ N := by
  have hT := triples_mem (N := N)
  exact sep_mem_of_definable (by zfdef) (prod_mem hT hO)

theorem mem_codeMap {O J x n : ZFSet.{u}} : ZFSet.pair x n ∈ codeMap O J ↔
    x ∈ Triples ∧ n ∈ O ∧ ∃ m ∈ O, n = insert m m ∧ ZFSet.pair (ZFSet.pair ∅ x) m ∈ J := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, m, h3, h4, h5⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, x, h1, m, h3, h4 ▸ rfl, h5⟩⟩
  rintro ⟨hz, x', h1, m, h2, h, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, (ZFSet.pair_mem_prod.mp hz).2, m, h2, rfl, h3⟩

private theorem mem_of_pair {x y z : ZFSet.{u}} (hz : z ∈ N) (h : z = ZFSet.pair x y) :
    x ∈ N ∧ y ∈ N := by
  subst h
  have h1 : ({x, y} : ZFSet.{u}) ∈ N :=
    TransitiveModel.trans hz (ZFSet.mem_pair.mpr (Or.inr rfl))
  exact ⟨TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (Or.inl rfl)),
    TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

section Copy

variable {J : ZFSet.{u}}
  (hJi : IsInjection (ZFSet.prod (aleph1In N) Triples) (aleph1In N) J)
include hJi

/-- Every triple has a code. -/
theorem exists_code {x : ZFSet.{u}} (hx : x ∈ Triples) :
    ∃ n ∈ aleph1In N, ZFSet.pair x n ∈ codeMap (aleph1In N) J := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨m, hm, -⟩ := hJi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨h0, hx⟩)
  have hm1 := (ZFSet.pair_mem_prod.mp (hJi.1.1 hm)).2
  have hn := isLimitOrdinal_aleph1In.2.2 m hm1
  exact ⟨_, hn, mem_codeMap.mpr ⟨hx, hn, m, hm1, rfl, hm⟩⟩

private theorem exists_coded_map (hCH : CHIn N) (hJ : J ∈ N) {z : ZFSet.{u}}
    (hz : z ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) :
    ∃ e ∈ N, ZFSet.IsFunc (aleph1In N) (ZFSet.prod natSeqs (funsIn N natSeqs ZFSet.omega)) e ∧
      (∀ y ∈ ZFSet.prod natSeqs (funsIn N natSeqs ZFSet.omega),
        ∃ x ∈ aleph1In N, ZFSet.pair x y ∈ e) ∧
      ZFSet.pair ∅ (ZFSet.pair ∅ z) ∈ e ∧ Coded N (aleph1In N) (codeMap (aleph1In N) J) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hT := triples_mem (N := N)
  obtain ⟨F, hFd⟩ : ∃ F, F = funsIn N natSeqs.{u} ZFSet.omega.{u} := ⟨_, rfl⟩
  have hFM : F ∈ N := hFd ▸ funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} : φ ∈ F ↔ φ ∈ N ∧ ZFSet.IsFunc natSeqs ZFSet.omega φ :=
    hFd ▸ mem_funsIn (M := N) (f := φ) hFS hW
  have hFi : HasInjectionIn N F (aleph1In N) := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      fun f hf ↦ (mem_powersetIn hp).mpr ⟨(hF.mp hf).1, (hF.mp hf).2.1⟩)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  rw [← hFd] at hz ⊢
  have hS : ZFSet.prod natSeqs.{u} F ∈ N := prod_mem hFS hFM
  have h0S : (∅ : ZFSet.{u}) ∈ natSeqs.{u} := empty_mem_finSeqs_omega
  obtain ⟨i, hi, hii⟩ : HasInjectionIn N (ZFSet.prod natSeqs.{u} F) (aleph1In N) :=
    hasInjectionIn_trans hS (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hFi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨C, hCd⟩ : ∃ C, C = codeMap (aleph1In N) J := ⟨_, rfl⟩
  have hC : C ∈ N := hCd ▸ codeMap_mem h1 hJ
  have hCm {x n : ZFSet.{u}} : ZFSet.pair x n ∈ C ↔ _ := hCd ▸ mem_codeMap
  rw [← hCd]
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, x₀ = ZFSet.pair (ZFSet.pair ∅ ∅) (∅ : ZFSet.{u}) := ⟨_, rfl⟩
  have hx₀T : x₀ ∈ Triples := hx₀ ▸ ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨h0S, h0S⟩, ZFSet.omega_zero⟩
  have hx₀N := TransitiveModel.trans hT hx₀T
  let P := ZFSet.sep (fun p ↦ ∃ y ∈ ZFSet.prod natSeqs.{u} F, ∃ m ∈ aleph1In N,
    p = ZFSet.pair y (insert m m) ∧ ∃ ζ ∈ aleph1In N, ZFSet.pair y ζ ∈ i ∧
      ZFSet.pair (ZFSet.pair (insert ζ ζ) x₀) m ∈ J)
        (ZFSet.prod (ZFSet.prod natSeqs F) (aleph1In N))
  have hP : P ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hS h1)
  have hPm {y x : ZFSet.{u}} (h : ZFSet.pair y x ∈ P) : ∃ m ∈ aleph1In N, x = insert m m ∧
      ∃ ζ ∈ aleph1In N, ZFSet.pair y ζ ∈ i ∧ ZFSet.pair (ZFSet.pair (insert ζ ζ) x₀) m ∈ J := by
    obtain ⟨-, y', -, m, hm, h, h'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨m, hm, rfl, h'⟩
  have hsucc {m n : ZFSet.{u}} (hm : m ∈ aleph1In N) (hn : n ∈ aleph1In N)
      (h : (insert m m : ZFSet.{u}) = insert n n) : m = n := by
    have h1 : m ∈ (insert n n : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
    have h2 : n ∈ (insert m m : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
    · exact h1
    · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact h2.symm
      · exact (ZFSet.mem_asymm h1 h2).elim
  have hJd {a b m : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair a b) m ∈ J) :=
    (ZFSet.pair_mem_prod.mp (hJi.1.1 h)).1
  have hJu {a b m : ZFSet.{u}} (h : ZFSet.pair a m ∈ J) (h' : ZFSet.pair b m ∈ J) : a = b :=
    hJi.2 a (ZFSet.pair_mem_prod.mp (hJi.1.1 h)).1 b (ZFSet.pair_mem_prod.mp (hJi.1.1 h')).1 m
      (ZFSet.pair_mem_prod.mp (hJi.1.1 h)).2 h h'
  let Q (x y : ZFSet.{u}) := ∃ t ∈ natSeqs.{u}, ∃ u ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ φ ∈ F,
    ZFSet.pair (ZFSet.pair (ZFSet.pair t u) k) x ∈ C ∧ IsDelta u k φ ∧ y = ZFSet.pair t φ
  have hQ : Definable2 N Q := by
    simp only [Q, IsDelta]
    zfdef
  have hne {m : ZFSet.{u}} : (∅ : ZFSet.{u}) ≠ insert m m := fun h ↦
    ZFSet.notMem_empty m (h ▸ ZFSet.mem_insert _ _)
  obtain ⟨e, he, hef, hes, hez, heQ⟩ := exists_prescribed (Q := Q) h1 hS hP
    (ZFSet.pair_mem_prod.mpr ⟨h0S, hz⟩) (fun y hy ↦ by
      obtain ⟨ζ, hζ, -⟩ := hii.1.2 y hy
      have hζ1 := (ZFSet.pair_mem_prod.mp (hii.1.1 hζ)).2
      obtain ⟨m, hm, -⟩ := hJi.1.2 _ (ZFSet.pair_mem_prod.mpr
        ⟨isLimitOrdinal_aleph1In.2.2 ζ hζ1, hx₀T⟩)
      have hm1 := (ZFSet.pair_mem_prod.mp (hJi.1.1 hm)).2
      have hn := isLimitOrdinal_aleph1In.2.2 m hm1
      exact ⟨_, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hn⟩, y, hy, m, hm1, rfl,
        ζ, hζ1, hζ, hm⟩⟩)
    (fun y hy w hw x h h' ↦ by
      obtain ⟨m, hm, rfl, ζ, hζ, hyζ, hj⟩ := hPm h
      obtain ⟨n, hn, he, ζ', hζ', hwζ, hj'⟩ := hPm h'
      obtain rfl := hsucc hm hn he
      obtain rfl := hsucc hζ hζ' (ZFSet.pair_inj.mp (hJu hj hj')).1
      exact hii.2 y hy w hw ζ hζ hyζ hwζ)
    hQ (fun x y w ↦ by
      rintro ⟨t, ht, u, hu, k, hk, φ, hφ, hx, hd, rfl⟩ ⟨t', ht', u', hu', k', hk', φ', hφ', hx',
        hd', rfl⟩
      obtain ⟨-, -, m, hm, rfl, hj⟩ := hCm.mp hx
      obtain ⟨-, -, n, hn, he, hj'⟩ := hCm.mp hx'
      obtain rfl := hsucc hm hn he
      obtain ⟨-, h⟩ := ZFSet.pair_inj.mp (hJu hj hj')
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      congr 1
      refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
      · obtain ⟨v, hv, a, ha, rfl⟩ := ZFSet.mem_prod.mp ((hF.mp hφ).2.1 hp)
        exact (hd' v hv a ha).mpr ((hd v hv a ha).mp hp)
      · obtain ⟨v, hv, a, ha, rfl⟩ := ZFSet.mem_prod.mp ((hF.mp hφ').2.1 hp)
        exact (hd v hv a ha).mpr ((hd' v hv a ha).mp hp))
    (fun x y w h ↦ by
      rintro ⟨t, ht, u, hu, k, hk, φ, hφ, hx, -⟩
      obtain ⟨m, hm, rfl, ζ, hζ, hyζ, hj⟩ := hPm h
      obtain ⟨-, -, n, hn, he, hj'⟩ := hCm.mp hx
      obtain rfl := hsucc hm hn he
      exact hne (ZFSet.pair_inj.mp (hJu hj hj')).1.symm)
    (omega_subset_aleph1In ZFSet.omega_zero)
    (fun y h ↦ by
      obtain ⟨m, -, h, -⟩ := hPm h
      exact hne h)
    (fun y ↦ by
      rintro ⟨t, ht, u, hu, k, hk, φ, hφ, hx, -⟩
      obtain ⟨-, -, n, -, h, -⟩ := hCm.mp hx
      exact hne h)
  refine ⟨e, he, hef, hes, hez, fun t ht u hu k hk n hn hc φ hφ hd ↦ ?_⟩
  rw [← hFd] at hφ
  exact heQ n hn _ (ZFSet.pair_mem_prod.mpr ⟨ht, hφ⟩) ⟨t, ht, u, hu, k, hk, φ, hφ, hc, hd, rfl⟩

/-- Under the continuum hypothesis the forcing has a copy on `ω₁` with the prescribed codes. -/
theorem exists_coded_copy (hCH : CHIn N) (hJ : J ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ ∃ e ∈ N, IsCopy N R (aleph1In N) e ∧
      Coded N (aleph1In N) (codeMap (aleph1In N) J) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  let F := funsIn N natSeqs.{u} ZFSet.omega.{u}
  have hFM : F ∈ N := funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) hFS hW
  obtain ⟨z, hz, hzd⟩ := exists_isDelta (N := N) empty_mem_finSeqs_omega ZFSet.omega_zero
  have hz0 {u : ZFSet.{u}} (hu : u ∈ natSeqs.{u}) : apply z u = ∅ := by
    have := hzd.apply ZFSet.omega_zero (hF.mp hz).2 hu
    by_cases h : u = ∅
    exacts [this.1 h, this.2 h]
  obtain ⟨e, he, hef, hes, he0, hec⟩ := exists_coded_map hJi hCH hJ hz
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ natSeqs.{u}, ∃ t ∈ natSeqs.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ HLe s φ t ψ) (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((pair_pair_mem 5 3 1 10).and ((pair_pair_mem 4 2 0 10).and (delta0_le 11 8 2 3 1 0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N)
      [aleph1In N, natSeqs, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun hφ ↦ exists_congr fun ψ ↦
        and_congr_right fun hψ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          raw_le_iff (hF.mp hφ).2 (hF.mp hψ).2
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_,
    ⟨z, hz, fun u hu ↦ hz0 hu, he0⟩, ?_⟩, hec⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

end Copy

/-- Over a model of the continuum hypothesis there is a finite support iteration of length `ω₂`
whose iterands are copies of the forcing with codes prescribed in the ground model. -/
theorem exists_coded_book (M : CTM.{u}) (hCH : CHIn M.carrier) {J : ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hJi : IsInjection (ZFSet.prod (aleph1In M.carrier) Triples)
      (aleph1In M.carrier) J) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
          ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
            IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
              (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) ∧
            ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
              (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e ∧ Coded (M.extend _ hK).carrier (aleph1In M.carrier)
                (codeMap (aleph1In M.carrier) J) e := by
  have hC := codeMap_mem (aleph1In_mem (M := M.carrier)) hJ
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M pureFormula_raw'
      (p := ZFSet.pair natSeqs (codeMap (aleph1In M.carrier) J)) (pair_mem natSeqs_mem hC)
      fun book hb hbf α hα K hK ↦ by
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ hccc hK
    have hCH' : CHIn (M.extend _ hK).carrier := by
      have := ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
        (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (hasInjectionIn_fsDomain_aleph1 hα) hK
      change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
      rwa [h1]
    obtain ⟨R, hR, hRs, h⟩ := exists_coded_copy (h1.symm ▸ hJi) hCH' (hsub hJ)
    rw [h1] at hRs h
    exact ⟨R, hR, hRs, (raw'_iff (hsub hC)).mpr h⟩
  refine ⟨book, hb, hbf, fun α hα ↦ ?_⟩
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hF := apply_mem_codomain hbf hα
  have hc (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :=
    (raw'_iff (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem hC)).mp
      (h α hα K hK)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc, -⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc, -⟩ := hc K hK
    exact hc.isSigmaCentredIn rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, fun K hK ↦ ⟨hs K hK, hc K hK⟩⟩

end Hechler

end TopologyByExample.Forcing
