/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.QSetIteration.Hit
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.TowerBook
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Towers and nice relations

There is an iteration as in `exists_towerBook` which uses nice relations at the successor stages and
returns to each name which is forced to be nice at all late stages (`exists_nice_towerBook`). Nice
relations are unions of countably many linked sets or settle all questions about subsets of a given
infinite set, so they have no names for fillers of unfilled towers (`Nice.noFill`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  Forcing.MixedTower IndependentSplitting

section NoFill

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P R I : ZFSet.{u}}

/-- Preorders which settle all questions about the subsets of an infinite set have no names for
fillers of unfilled towers. -/
theorem noFill_of_settles (hP : P ∈ N) (hI : I ∈ N) (hω : HasInjectionIn N ZFSet.omega I)
    (hs : Settles N P I R) (hr : ∀ p ∈ P, ZFSet.pair p p ∈ R)
    (ht : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R →
      ZFSet.pair p r ∈ R) : NoFill N P R := by
  intro Y hY hm S hS hu q₀ hq₀ hc
  obtain ⟨j, hj, hjf, hji⟩ := hω
  have hω := omega_mem (M := N)
  let E := ZFSet.sep (fun z ↦ ∃ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ i ∈ I,
    z = ZFSet.pair p i ∧ ZFSet.pair n i ∈ j ∧ ZFSet.pair p n ∈ Y) (ZFSet.prod P I)
  have hE : E ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hP hI)
  have hEm {p : ZFSet.{u}} (hp : p ∈ P) (a : ℕ × ℕ) :
      ZFSet.pair p (apply j (en a)) ∈ E ↔ a ∈ tab Y p := by
    have ha := en_mem_omega.{u} a
    have hja := apply_mem_codomain hjf ha
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, p', -, n, hn, i, -, he, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hji _ hn _ ha _ hja h1 ((pair_mem_iff_apply hjf ha).mpr rfl)
      exact h2
    · exact fun h ↦ ⟨⟨hp, hja⟩, p, hp, _, ha, _, hja, rfl,
        (pair_mem_iff_apply hjf ha).mpr rfl, h⟩
  obtain ⟨q, hq, hqq, hd⟩ := hs E hE ZFSet.sep_subset (fun ζ hζ η hη h i hi h1 ↦ by
    obtain ⟨-, p, -, n, hn, i', -, he, h2, h3⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h4 : de (ℕ × ℕ) n ∈ tab Y η := by rwa [tab, mem_ofPred_eq, en_de hn]
    have h5 := hm _ hη _ hζ h h4
    rw [tab, mem_ofPred_eq, en_de hn] at h5
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hi⟩, ζ, hζ, n, hn, _, hi, rfl, h2, h5⟩)
    q₀ hq₀
  have hqN := trans hP hq
  have hr' : FilterMiller.Real N (tab Y q) := by
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        ZFSet.pair q (en (de (ℕ × ℕ) (ρ 0))) ∈ Y) := by
      have h0 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair q (ρ 0) ∈ Y) := by zfdef
      have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
          de (ℕ × ℕ) n = de (ℕ × ℕ) (ρ 0) ∧ ZFSet.pair q n ∈ Y) :=
        .bex_const trans hω (.and (Term.eq (.ofDef (.var 0)) (.ofDef (.var 1))) h0)
      refine h2.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
      rintro ⟨n, hn, h3, h4⟩
      rwa [← h3, en_de hn]
    exact STerm.real (.setOf (P := fun p _ ↦ p ∈ tab Y q) h1)
  obtain ⟨ξ, hξ, hinf⟩ := hu _ hr' (hc q hq hqq)
  refine ⟨ξ, hξ, q, hq, hqq, fun q' hq' h n ↦ ?_⟩
  obtain ⟨p, hp, hn⟩ : ∃ p ∈ term S ξ \ tab Y q, n ≤ Coded.enc p := by
    by_contra! h1
    exact hinf (finite_of_enc_lt h1)
  refine ⟨p, hp.1, hn, fun h1 ↦ ?_⟩
  obtain ⟨s, hs, hsq, h2⟩ := h1 q' hq' (hr q' hq')
  rcases hd _ (apply_mem_codomain hjf (en_mem_omega.{u} p)) with h3 | h3
  · exact hp.2 ((hEm hq p).mp h3)
  · exact h3 s hs (ht s hs q' hq' q hq hsq h) ((hEm hs p).mpr h2)

/-- **Nice relations are harmless.** -/
theorem _root_.TopologyByExample.Forcing.Nice.noFill {d : EscapeData.{u}} {Fn : ZFSet.{u}}
    {s : Prop} (h : Nice d Fn I s N R) (hW : d.W ∈ N) (hR : R ∈ N) (hI : I ∈ N)
    (hω : HasInjectionIn N ZFSet.omega I) (hFn : ∀ p ∈ d.W, ∀ q ∈ d.W, {p, q} ∈ Fn) :
    NoFill N d.W R := by
  obtain ⟨c, hc, e, -, hb, ⟨hl, hcol⟩ | ⟨-, hs⟩⟩ := h
  · refine LinkedRel.noFill ⟨c, hc, fun p hp ↦ ?_, fun n hn p hp q hq h1 h2 ↦ ?_⟩ hW hR hb.refl
      hb.trans
    · exact ⟨_, apply_mem_codomain hl.colour hp, (pair_mem_iff_apply hl.colour hp).mpr rfl⟩
    · obtain ⟨r, hr, h3⟩ := hcol n hn _ (hFn p hp q hq) fun x hx ↦ by
        rcases ZFSet.mem_pair.mp hx with rfl | rfl
        exacts [h1, h2]
      exact ⟨r, hr, h3 p (ZFSet.mem_pair.mpr (.inl rfl)), h3 q (ZFSet.mem_pair.mpr (.inr rfl))⟩
  · exact noFill_of_settles hW hI hω hs hb.refl hb.trans

end NoFill

private theorem pair_mem_finSubsets {N : Set ZFSet.{u}} [TransitiveModel N] {A p q : ZFSet.{u}}
    (hA : A ∈ N) (hp : p ∈ A) (hq : q ∈ A) : {p, q} ∈ b3FinSubsetsIn N A := by
  have hpN := trans hA hp
  have hqN := trans hA hq
  refine (mem_b3FinSubsetsIn hA).mpr ⟨TransitiveModel.trans (pair_mem hpN hqN)
    (ZFSet.mem_pair.mpr (.inr rfl)), fun x hx ↦ ?_, ?_⟩
  · rcases ZFSet.mem_pair.mp hx with rfl | rfl
    exacts [hp, hq]
  · have h : ({q} : ZFSet.{u}) = insert q ∅ := by
      ext x
      simp
    have h1 : IsFiniteIn N ({q} : ZFSet.{u}) :=
      h ▸ isFiniteIn_insert hqN (empty_mem N) isFiniteIn_empty
    exact isFiniteIn_insert hpN (singleton_mem hqN) h1

variable {M : CTM.{u}}

/-- **An iteration for a Q-set and all towers.** Let `M` satisfy GCH and the diamond principle for
stationary systems. Some finite support iteration of length `ω₂` uses the posets of the towers for
all guessed functions and Cohen forcing at the stages which are not successors, uses nice relations
at the successor stages, and returns to each name which is forced to be nice at all late stages. In
each of its extensions each iterand has no names for fillers or is the poset of a tower along
earlier stages, Cohen forcing is used at arbitrarily late stages, each closure test is passed by a
stage whose iterand has no names for fillers, and the unfilled towers of all these stages are split
in the last model. -/
theorem exists_nice_towerBook (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier)
    {d : EscapeData.{u}} {I : ZFSet.{u}} (s : Prop) (hW : d.W = aleph1In M.carrier)
    (hω : HasInjectionIn M.carrier ZFSet.omega I)
    (hl : ∀ x ∈ niceParams d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I, x ∈ M.carrier) :
    ∃ (B : Book M) (E g R₀ e : ZFSet.{u}), IsTowerBook B E g R₀ e ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∧
      B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G), KeepsTowers hG ∧
        CohenStages hG ∧ StationaryStages M.carrier (Harmless hG) ∧
          SplitsStages hG (Harmless hG) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hI : I ∈ M.carrier := hl I (by simp [niceParams])
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I,
      x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem hO hO, hl x hx]
  have hN := fsNicePreorders_mem (M := M.carrier)
  obtain ⟨B, E, g, R₀, e, hB, hA, hR⟩ := exists_towerBook hGCH hD (A := fun α l F ↦
      UniformForces M.carrier (fsDomain M.carrier α) l φ ∅
        (testNames M.carrier d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I F
          (fsDomain M.carrier α))) (by
    have h : Definable1 M.carrier fun F : ZFSet.{u} ↦ F ∈ fsNicePreorders M.carrier := by zfdef
    exact ((definable3_test hl φ).and (h.reindex fun _ ↦ 2)).of_iff fun _ _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩)
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    Book.test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d _ I N F g) hα hF
  have hnice (β) (hβ : β ∈ aleph2In M.carrier) (hβT : β ∉ limitStages M.carrier) (hg : B.Good β)
      (K) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
        (B.rel hβ K) := (htest (B.index_lt hβ) (Book.name_mem hβ)).mp (hA β hβ hβT hg) K hK
  refine ⟨B, E, g, R₀, e, hB, hnice, fun F hF γ hγ h ↦ ?_, fun G hG ↦ ?_⟩
  · obtain ⟨α, hα, hγα, -, hαF⟩ := hR F hF γ hγ fun α hα hγα ↦
      (htest (B.index_lt hα) hF).mpr (h α hα hγα)
    exact ⟨α, hα, hγα, hαF⟩
  · have hs : ∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → Harmless hG β :=
      fun β _ hβT hβ hg ↦ by
        have hN := ground_subset hG (B.index_lt hβ)
        have h : NoFill (St hG (B.index_lt hβ)) d.W (B.rel hβ (B.res G β)) :=
          (hnice β hβ hβT hg _ (res_gen hG (B.index_lt hβ))).noFill (hN (hW ▸ hO))
            (rel_mem hG hβ) (hN hI) (let ⟨j, hj, h⟩ := hω; ⟨j, hN hj, h⟩) fun p hp q hq ↦
              pair_mem_finSubsets hO (hW ▸ hp) (hW ▸ hq)
        rwa [hW] at h
    exact ⟨hB.keepsTowers hG hs, hB.cohenStages hG, hB.stationaryStages hG,
      hB.splitsStages hG hs⟩

end TopologyByExample.TrivialAutomorphisms
