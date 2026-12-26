/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Generic
public import TopologyByExample.Forcing.LindelofCones.Sentences
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# Ladder uniformisation from the uniformisation of coded colourings

We represent a ladder system by the set of triples of its points. If in a model all colourings, as
sets of triples, are uniformised modulo finite sets, and the set of indices is stationary, then the
model satisfies the ladder uniformisation principle. Under the diamond principle there are a ladder
system with a stationary set of indices and a stationary set disjoint from the set of indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel IndependentSplitting

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {E L h : ZFSet.{u}}

/-- All colourings of the model `N` are uniformised in `N`. -/
def Uniformises (N : Set ZFSet.{u}) [TransitiveModel N] (E L : ZFSet.{u}) : Prop :=
  ∀ f ∈ N, Colour (aleph1In N) f →
    ∃ u ∈ N, ZFSet.IsFunc (aleph1In N) ZFSet.omega u ∧ Agrees E L f u

/-- The set `L` consists of the points of the ladders given by `h`. -/
structure Codes (E L h : ZFSet.{u}) : Prop where
  /-- The values of `h` are ladders. -/
  ladder : ∀ d ∈ E, IsLadder d (apply h d)
  /-- The set `L` contains the points of the ladders. -/
  mem_iff : ∀ d ∈ E, ∀ n ∈ ZFSet.omega.{u}, ∀ y, tri d n y ∈ L ↔ y = apply (apply h d) n

/-- The relation given by the values of the values of a function is definable. -/
private theorem definable_apply_apply {F : ZFSet.{u}} (hF : F ∈ N) (E Y : ZFSet.{u}) (hE : E ∈ N)
    (hY : Y ∈ N) : Definable1 N fun t ↦ ∃ d ∈ E, ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ Y,
      t = tri d n y ∧ ∃ g ∈ N, g = apply F d ∧ y = apply g n := by
  have h : PureFormula fun (T : Set ZFSet.{u}) ρ ↦ ∃ d ∈ ρ 1, ∃ n ∈ ρ 2, ∃ y ∈ ρ 3,
      ρ 0 = tri d n y ∧ ∃ g ∈ T, g = apply (ρ 4) d ∧ y = apply g n :=
    .bex 1 (.bex 3 (.bex 5 ((pureDelta0_isTri 2 1 0 3).toPureFormula.and
      (.ex ((PureFormula.isApply 8 3 0).and (.isApply 0 2 1))))))
  exact (h.toDefinable1 (M := N) [E, ZFSet.omega, Y, F] (by
    simp [hE, hY, hF, omega_mem (M := N)])).of_iff fun _ _ ↦ Iff.rfl

/-- A set of triples of a model given by the values of the values of a function. -/
private theorem exists_triples {F Y : ZFSet.{u}} (hF : F ∈ N) (hE : E ∈ N) (hY : Y ∈ N)
    (hv : ∀ d ∈ E, ∀ n ∈ ZFSet.omega.{u}, apply (apply F d) n ∈ Y) :
    ∃ f ∈ N, (∀ t ∈ f, ∃ d ∈ E, ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ Y, t = tri d n y) ∧
      ∀ d ∈ E, ∀ n ∈ ZFSet.omega.{u}, ∀ y, tri d n y ∈ f ↔ y = apply (apply F d) n := by
  refine ⟨_, sep_mem_of_definable (definable_apply_apply hF E Y hE hY)
    (prod_mem (prod_mem hE omega_mem) hY), fun t ht ↦ ?_, fun d hd n hn y ↦ ?_⟩
  · obtain ⟨-, d, hd, n, hn, y, hy, rfl, -⟩ := ZFSet.mem_sep.mp ht
    exact ⟨d, hd, n, hn, y, hy, rfl⟩
  · rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, d', -, n', -, y', -, he, g, -, rfl, h⟩
      obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp he
      exact h
    · rintro rfl
      have hy := hv d hd n hn
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hn⟩, hy⟩, d, hd, n, hn, _, hy,
        rfl, _, apply_mem hF (trans hE hd), rfl, rfl⟩

/-- **Ladder uniformisation** follows if all colourings for a ladder system with a stationary set
of indices are uniformised. -/
theorem Uniformises.ladderUniformisationIn (hU : Uniformises N E L) (hE : E ∈ N) (hh : h ∈ N)
    (hS : IsStationaryIn N E) (hL : Codes E L h) : LadderUniformisationIn N := by
  refine ⟨E, hE, h, hh, hS, hL.ladder, fun F hF hFf ↦ ?_⟩
  have hv {d n : ZFSet.{u}} (hd : d ∈ E) (hn : n ∈ ZFSet.omega.{u}) :
      apply (apply F d) n ∈ ZFSet.omega.{u} := apply_mem_codomain (hFf d hd) hn
  obtain ⟨f, hf, hs, hm⟩ := exists_triples hF hE omega_mem fun d hd n hn ↦ hv hd hn
  obtain ⟨u, hu, huf, ha⟩ := hU f hf ⟨fun z hz ↦ by
    obtain ⟨d, hd, n, hn, k, hk, rfl⟩ := hs z hz
    exact ⟨d, hS.1 hd, n, hn, k, hk, rfl⟩, fun d _ n hn k _ k' _ h h' ↦ by
      obtain ⟨d', hd, n', -, _, -, he⟩ := hs _ h
      obtain ⟨rfl, -, -⟩ := tri_inj.mp he
      exact ((hm d hd n hn k).mp h).trans ((hm d hd n hn k').mp h').symm⟩
  refine ⟨u, hu, huf, fun d hd ↦ ?_⟩
  obtain ⟨m, hm', hg⟩ := ha d hd
  refine ⟨m, hm', fun n hn hmn ↦ apply_eq_of_mem (isFunction_of_isFunc huf) ?_⟩
  exact hg n hn hmn _ (apply_mem_codomain (hL.ladder d hd).2.1 hn)
    ((hL.mem_iff d hd n hn _).mpr rfl) _ (hv hd hn) ((hm d hd n hn _).mpr rfl)

/-- A ladder of ordinals is strictly increasing. -/
private theorem ladder_lt {d l : ZFSet.{u}} (hl : IsLadder d l) {n m : ℕ} (h : n < m) :
    apply l (zfNat n) ∈ apply l (zfNat m) := by
  have ho (k : ℕ) : (apply l (zfNat k)).IsOrdinal :=
    hl.1.1.mem (apply_mem_codomain hl.2.1 (zfNat_mem_omega k))
  induction m, h using Nat.le_induction with
  | base => exact hl.2.2.1 _ (zfNat_mem_omega n)
  | succ m _ ih => exact (ho (m + 1)).isTransitive _ (hl.2.2.1 _ (zfNat_mem_omega m)) ih

/-- The codes of a system of ladders. -/
theorem exists_codes (hE : E ∈ V) (hs : E ⊆ aleph1In V) (hh : h ∈ V)
    (hl : ∀ d ∈ E, IsLadder d (apply h d)) : ∃ L, System V E L ∧ Codes E L h := by
  have hd1 {d n : ZFSet.{u}} (hd : d ∈ E) (hn : n ∈ ZFSet.omega.{u}) :
      apply (apply h d) n ∈ d := apply_mem_codomain (hl d hd).2.1 hn
  obtain ⟨L, hL, -, hm⟩ := exists_triples hh hE (aleph1In_mem (M := V)) fun d hd n hn ↦
    isOrdinal_aleph1In.isTransitive _ (hs hd) (hd1 hd hn)
  have hw (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
  refine ⟨L, ⟨hE, hL, hs, fun d hd n ↦ ⟨_, hd1 hd (hw n), (hm d hd _ (hw n) _).mpr rfl⟩,
    fun d hd n y y' h h' ↦ ((hm d hd _ (hw n) _).mp h).trans ((hm d hd _ (hw n) _).mp h').symm,
    fun d hd n m y h h' ↦ ?_, fun d hd β hβ ↦ ?_⟩, hl, hm⟩
  · have he := ((hm d hd _ (hw n) _).mp h).symm.trans ((hm d hd _ (hw m) _).mp h')
    rcases lt_trichotomy n m with hnm | rfl | hnm
    · exact (ZFSet.mem_irrefl _ (he ▸ ladder_lt (hl d hd) hnm)).elim
    · rfl
    · exact (ZFSet.mem_irrefl _ (he ▸ ladder_lt (hl d hd) hnm)).elim
  · obtain ⟨n, hn, hβn⟩ := (hl d hd).2.2.2 β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine Filter.eventually_atTop.mpr ⟨n, fun m hnm y hy ↦ ?_⟩
    obtain rfl := (hm d hd _ (hw m) _).mp hy
    rcases hnm.eq_or_lt with rfl | hnm
    · exact hβn
    · exact ((hl d hd).1.1.mem (hd1 hd (hw m))).isTransitive _ (ladder_lt (hl d hd) hnm) hβn

end TopologyByExample.Forcing.LadderPoset
