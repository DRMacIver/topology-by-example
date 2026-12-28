/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.NSVTower.Definitions
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice

/-!
# Conditions for all clubs at once

For a transitive model `M` we define the finite partial functions which assign to a pair of a club
of `ω₁` and a natural number two finite sets of triples for that club. Under GCH there are at most
`ℵ₂` of them. Let `B ∈ M` be a tower. The numbers which lie in basic sets of both sides of such a
function at one coordinate form a set in `M`, and so do the numbers which lie in basic sets of
opposite sides of two such functions at a common coordinate.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of clubs in `ω₁^M` inside `M`. -/
def clubsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun C => IsClubIn M C) (powersetIn M (aleph1In M))

theorem mem_clubsIn {C : ZFSet.{u}} :
    C ∈ clubsIn M ↔ C ∈ M ∧ IsClubIn M C := by
  unfold clubsIn
  rw [ZFSet.mem_sep, mem_powersetIn aleph1In_mem]
  exact ⟨fun ⟨⟨hM, _⟩, hC⟩ => ⟨hM, hC⟩, fun ⟨hM, hC⟩ => ⟨⟨hM, hC.1⟩, hC⟩⟩

theorem clubsIn_mem : clubsIn M ∈ M :=
  sep_mem_of_definable (by unfold IsClubIn IsClubInAt; zfdef) (powersetIn_mem aleph1In_mem)

/-- The set of pairs of a club and a natural number. -/
def nsvProdIdx (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (clubsIn M) ZFSet.omega

theorem nsvProdIdx_mem : nsvProdIdx M ∈ M :=
  prod_mem clubsIn_mem omega_mem

/-- The set `(ω₁^M × ω₁^M) × ω` of all triples. -/
def nsvAllTriples (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega

/-- The set of pairs `(F₀, F₁)` of finite sets of triples in `M`. -/
def nsvAllConds (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (finSubsetsIn M (nsvAllTriples M)) (finSubsetsIn M (nsvAllTriples M))

theorem nsvAllTriples_mem : nsvAllTriples M ∈ M :=
  prod_mem (prod_mem aleph1In_mem aleph1In_mem)
    omega_mem

theorem nsvAllConds_mem : nsvAllConds M ∈ M :=
  prod_mem (finSubsetsIn_mem nsvAllTriples_mem)
    (finSubsetsIn_mem nsvAllTriples_mem)

/-- The set of finite partial functions `q` whose value at a pair `(C, n)` of a club and a natural
number is a pair `(F₀, F₁)` of finite subsets of `nsvTriplesIn M C`. -/
def nsvProdRaw (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
      ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C)
    (finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M))

theorem mem_nsvProdRaw {q : ZFSet.{u}} :
    q ∈ nsvProdRaw M ↔
      q ∈ finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M) ∧
      ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
        ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
          F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C := by
  unfold nsvProdRaw; exact ZFSet.mem_sep

theorem nsvProdRaw_mem : nsvProdRaw M ∈ M := by
  have hT : Definable2 M fun T C ↦ T = nsvTriplesIn M C := by unfold nsvTriplesIn; zfdef
  have hm : ∀ C ∈ M, nsvTriplesIn M C ∈ M := fun C hC ↦ nsvTriplesIn_mem hC
  have h : Definable1 M fun q ↦ ∀ i ∈ dom q, ∀ C ∈ M, ∀ n ∈ M, i = ZFSet.pair C n →
      ∀ F₀ ∈ M, ∀ F₁ ∈ M, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C := by zfdef [hT, hm]
  refine sep_mem_of_definable (h.of_iff fun ρ hρ ↦ ⟨fun h i hi C n e F₀ F₁ hF ↦ ?_,
    fun h i hi C _ n _ e F₀ _ F₁ _ ↦ h i hi C n e F₀ F₁⟩)
    (finPartialFunsIn_mem nsvProdIdx_mem nsvAllConds_mem)
  have hF' := mem_of_pair_mem (trans (hρ 0) hF)
  have hC := mem_of_pair_mem (e ▸ hF'.1)
  have hF₀ := mem_of_pair_mem hF'.2
  exact h i hi C hC.1 n hC.2 e F₀ hF₀.1 F₁ hF₀.2 hF

theorem finSubsetsIn_nsvTriplesIn_subset {C : ZFSet.{u}} (hC : C ∈ M) :
    finSubsetsIn M (nsvTriplesIn M C) ⊆ finSubsetsIn M (nsvAllTriples M) := fun F hF ↦ by
  obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn (nsvTriplesIn_mem hC)).mp hF
  exact (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨h1, h2.trans ZFSet.sep_subset, h3⟩

/-- The members of `nsvProdRaw M` are the finite functions which consist of pairs
`((C, n), (F₀, F₁))` with a club `C`, a natural number `n` and finite sets `F₀, F₁` of triples for
`C`. -/
theorem mem_nsvProdRaw_iff {q : ZFSet.{u}} : q ∈ nsvProdRaw M ↔
    IsFunction q ∧ Set.Finite {z | z ∈ q} ∧ ∀ z ∈ q, ∃ C ∈ clubsIn M, ∃ n ∈ ZFSet.omega,
      ∃ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C), ∃ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C),
        z = ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) := by
  rw [mem_nsvProdRaw, mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem]
  constructor
  · rintro ⟨⟨-, hs, hf, hd⟩, h⟩
    refine ⟨hf, (hd.finite.image fun i ↦ ZFSet.pair i (apply q i)).subset fun z hz ↦ ?_,
      fun z hz ↦ ?_⟩
    · obtain ⟨i, v, rfl⟩ := hf.1 z hz
      exact ⟨i, mem_dom.mpr ⟨v, hz⟩, congrArg _ (apply_eq_of_mem hf hz)⟩
    · obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
      obtain ⟨C, hC, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨F₀, h₀, F₁, h₁, rfl⟩ := ZFSet.mem_prod.mp hv
      have h' := h _ (mem_dom.mpr ⟨_, hz⟩) C n rfl F₀ F₁ hz
      have hT := nsvTriplesIn_mem (mem_clubsIn.mp hC).1
      have h₀ := (mem_finSubsetsIn nsvAllTriples_mem).mp h₀
      have h₁ := (mem_finSubsetsIn nsvAllTriples_mem).mp h₁
      exact ⟨C, hC, n, hn, F₀, (mem_finSubsetsIn hT).mpr ⟨h₀.1, h'.1, h₀.2.2⟩, F₁,
        (mem_finSubsetsIn hT).mpr ⟨h₁.1, h'.2, h₁.2.2⟩, rfl⟩
  · rintro ⟨hf, hfin, h⟩
    have hs : q ⊆ ZFSet.prod (nsvProdIdx M) (nsvAllConds M) := fun z hz ↦ by
      obtain ⟨C, hC, n, hn, F₀, h₀, F₁, h₁, rfl⟩ := h z hz
      have hT := finSubsetsIn_nsvTriplesIn_subset (mem_clubsIn.mp hC).1
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hC, hn⟩, ZFSet.pair_mem_prod.mpr ⟨hT h₀, hT h₁⟩⟩
    obtain ⟨b, hb, -, e⟩ := exists_isFiniteIn_of_finite hfin fun z hz ↦
      trans (prod_mem nsvProdIdx_mem nsvAllConds_mem) (hs hz)
    obtain rfl : b = q := ZFSet.ext e
    refine ⟨⟨hb, hs, hf, isFiniteIn_of_finite (dom_mem hb) (finite_dom hfin)⟩,
      fun i _ C n e F₀ F₁ hz ↦ ?_⟩
    obtain ⟨C', hC, n', -, F₀', h₀, F₁', h₁, e'⟩ := h _ hz
    obtain ⟨e₁, e₂⟩ := ZFSet.pair_inj.mp e'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e.symm.trans e₁)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
    have hT := nsvTriplesIn_mem (mem_clubsIn.mp hC).1
    exact ⟨((mem_finSubsetsIn hT).mp h₀).2.1, ((mem_finSubsetsIn hT).mp h₁).2.1⟩

/-- Finitely many values which are pairs of finite sets of triples have finitely many triples. -/
theorem finite_nsvTriples {q : ZFSet.{u}} (hfin : Set.Finite {z | z ∈ q})
    (h : ∀ z ∈ q, ∃ C ∈ clubsIn M, ∃ n ∈ ZFSet.omega, ∃ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C),
        z = ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁)) :
    Set.Finite {t | ∃ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧ (t ∈ F₀ ∨ t ∈ F₁)} := by
  refine (Set.Finite.biUnion hfin (t := fun z ↦ {t | ∃ i F₀ F₁,
    z = ZFSet.pair i (ZFSet.pair F₀ F₁) ∧ (t ∈ F₀ ∨ t ∈ F₁)}) fun z hz ↦ ?_).subset
      fun t ⟨i, F₀, F₁, hF, ht⟩ ↦ Set.mem_biUnion hF ⟨i, F₀, F₁, rfl, ht⟩
  obtain ⟨C, hC, n, -, F₀, h₀, F₁, h₁, rfl⟩ := h z hz
  have hT := nsvTriplesIn_mem (mem_clubsIn.mp hC).1
  refine (((mem_finSubsetsIn hT).mp h₀).2.2.finite.union
    ((mem_finSubsetsIn hT).mp h₁).2.2.finite).subset ?_
  rintro t ⟨i, G₀, G₁, e, ht⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2
  exact ht

theorem empty_mem_nsvProdRaw : ∅ ∈ nsvProdRaw M :=
  mem_nsvProdRaw_iff.mpr ⟨⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, by simp,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- A member of `nsvProdRaw M` can be extended at a new pair. -/
theorem insert_mem_nsvProdRaw {q C n F₀ F₁ : ZFSet.{u}} (hq : q ∈ nsvProdRaw M)
    (hC : C ∈ clubsIn M) (hn : n ∈ ZFSet.omega) (hCn : ZFSet.pair C n ∉ dom q)
    (h₀ : F₀ ∈ finSubsetsIn M (nsvTriplesIn M C)) (h₁ : F₁ ∈ finSubsetsIn M (nsvTriplesIn M C)) :
    insert (ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁)) q ∈ nsvProdRaw M := by
  obtain ⟨hf, hfin, h⟩ := mem_nsvProdRaw_iff.mp hq
  refine mem_nsvProdRaw_iff.mpr ⟨⟨fun z hz ↦ ?_, fun i v w hv hw ↦ ?_⟩,
    (hfin.insert _).subset fun z hz ↦ ZFSet.mem_insert_iff.mp hz, fun z hz ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [⟨_, _, rfl⟩, hf.1 z hz]
  · rcases ZFSet.mem_insert_iff.mp hv with hv | hv <;>
      rcases ZFSet.mem_insert_iff.mp hw with hw | hw
    · exact (ZFSet.pair_inj.mp hv).2.trans (ZFSet.pair_inj.mp hw).2.symm
    · exact (hCn (mem_dom.mpr ⟨w, (ZFSet.pair_inj.mp hv).1 ▸ hw⟩)).elim
    · exact (hCn (mem_dom.mpr ⟨v, (ZFSet.pair_inj.mp hw).1 ▸ hv⟩)).elim
    · exact hf.2 i v w hv hw
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [⟨C, hC, n, hn, F₀, h₀, F₁, h₁, rfl⟩, h z hz]

/-- Under GCH the set `nsvProdRaw M` has at most `ℵ₂` members in `M`. -/
theorem hasInjectionIn_nsvProdRaw_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (nsvProdRaw M) (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1c := isCardinalIn_aleph1In (M := M)
  have h2c := isCardinalIn_aleph2In (M := M)
  have hω1 : ZFSet.omega ⊆ aleph1In M := omega_subset_aleph1In
  have hω2 : ZFSet.omega ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hi := hasInjectionIn_of_subset h1 fun _ h ↦ h
  have hT : HasInjectionIn M (nsvAllTriples M) (aleph1In M) :=
    hasInjectionIn_prod_of_bounds h1 h1c hω1 (prod_mem h1 h1) hω
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 h1 h1 hi hi) (hasInjectionIn_of_subset hω hω1)
  have hF := hasInjectionIn_finSubsetsIn nsvAllTriples_mem h1 h1c hω1 hT
  have hFM := finSubsetsIn_mem (nsvAllTriples_mem (M := M))
  have hC : HasInjectionIn M (nsvAllConds M) (aleph2In M) :=
    hasInjectionIn_trans nsvAllConds_mem h1 h2 (hasInjectionIn_prod_of_bounds h1 h1c hω1 hFM hFM
      hF hF) (hasInjectionIn_of_subset h1 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hI : HasInjectionIn M (nsvProdIdx M) (aleph2In M) :=
    hasInjectionIn_prod_of_bounds h2 h2c hω2 clubsIn_mem hω
      (hasInjectionIn_trans clubsIn_mem (powersetIn_mem h1) h2
        (hasInjectionIn_of_subset clubsIn_mem ZFSet.sep_subset) (hGCH _ h1 h1c hω1))
      (hasInjectionIn_of_subset hω hω2)
  exact hasInjectionIn_trans nsvProdRaw_mem (finPartialFunsIn_mem nsvProdIdx_mem nsvAllConds_mem) h2
    (hasInjectionIn_of_subset nsvProdRaw_mem fun _ h ↦ (ZFSet.mem_sep.mp h).1)
    (hasInjectionIn_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem h2 h2c hω2 hI hC)

/-- The set of numbers which lie in a basic set of each side of `q` at one coordinate. -/
def nsvBadSet (B q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ZFSet.omega

/-- The set of numbers which lie in basic sets of opposite sides of `q₁` and `q₂` at a common
coordinate. -/
def nsvCrossBad (B q₁ q₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁ G₀ G₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧ ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
      ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ∨
       (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n))) ZFSet.omega

theorem nsvBadSet_eq {B q : ZFSet.{u}} (hq : q ∈ M) : nsvBadSet B q =
    ZFSet.sep (fun n ↦ ∃ i ∈ M, ∃ F₀ ∈ M, ∃ F₁ ∈ M, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ZFSet.omega := by
  ext n
  simp only [nsvBadSet, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨fun ⟨i, F₀, F₁, h⟩ ↦ ?_,
    fun ⟨i, _, F₀, _, F₁, _, h⟩ ↦ ⟨i, F₀, F₁, h⟩⟩
  have h' := mem_of_pair_mem (trans hq h.1)
  have hF := mem_of_pair_mem h'.2
  exact ⟨i, h'.1, F₀, hF.1, F₁, hF.2, h⟩

theorem nsvBadSet_mem {B q : ZFSet.{u}} (hB : B ∈ M) (hq : q ∈ M) : nsvBadSet B q ∈ M := by
  have hh := definable_nsvBasicHit hB
  rw [nsvBadSet_eq hq]
  exact sep_mem_of_definable (by zfdef [hh]) omega_mem

theorem definable_nsvBadSet {B : ZFSet.{u}} (hB : B ∈ M) :
    Definable2 M fun S q ↦ S = nsvBadSet B q := by
  have hh := definable_nsvBasicHit hB
  have h : Definable2 M fun S q ↦ S = ZFSet.sep (fun n ↦ ∃ i ∈ M, ∃ F₀ ∈ M, ∃ F₁ ∈ M,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
        ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ZFSet.omega := by zfdef [hh]
  exact h.of_iff fun ρ hρ ↦ by beta_reduce; rw [nsvBadSet_eq (hρ 1)]

theorem nsvCrossBad_eq {B q₁ q₂ : ZFSet.{u}} (h₁ : q₁ ∈ M) (h₂ : q₂ ∈ M) : nsvCrossBad B q₁ q₂ =
    ZFSet.sep (fun n ↦ ∃ i ∈ M, ∃ F₀ ∈ M, ∃ F₁ ∈ M, ∃ G₀ ∈ M, ∃ G₁ ∈ M,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧ ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
      ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ∨
       (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n))) ZFSet.omega := by
  ext n
  simp only [nsvCrossBad, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨fun ⟨i, F₀, F₁, G₀, G₁, h⟩ ↦ ?_,
    fun ⟨i, _, F₀, _, F₁, _, G₀, _, G₁, _, h⟩ ↦ ⟨i, F₀, F₁, G₀, G₁, h⟩⟩
  have h₁ := mem_of_pair_mem (trans h₁ h.1)
  have h₂ := mem_of_pair_mem (trans h₂ h.2.1)
  have hF := mem_of_pair_mem h₁.2
  have hG := mem_of_pair_mem h₂.2
  exact ⟨i, h₁.1, F₀, hF.1, F₁, hF.2, G₀, hG.1, G₁, hG.2, h⟩

theorem nsvCrossBad_mem {B q₁ q₂ : ZFSet.{u}} (hB : B ∈ M) (h₁ : q₁ ∈ M) (h₂ : q₂ ∈ M) :
    nsvCrossBad B q₁ q₂ ∈ M := by
  have hh := definable_nsvBasicHit hB
  rw [nsvCrossBad_eq h₁ h₂]
  exact sep_mem_of_definable (by zfdef [hh]) omega_mem

theorem definable_nsvCrossBad {B : ZFSet.{u}} (hB : B ∈ M) :
    Definable3 M fun S q₁ q₂ ↦ S = nsvCrossBad B q₁ q₂ := by
  have hh := definable_nsvBasicHit hB
  have h : Definable3 M fun S q₁ q₂ ↦ S = ZFSet.sep (fun n ↦ ∃ i ∈ M, ∃ F₀ ∈ M, ∃ F₁ ∈ M,
      ∃ G₀ ∈ M, ∃ G₁ ∈ M,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧ ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
      ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ∨
       (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n))) ZFSet.omega := by
    zfdef [hh]
  exact h.of_iff fun ρ hρ ↦ by beta_reduce; rw [nsvCrossBad_eq (hρ 1) (hρ 2)]

end TopologyByExample.Forcing
