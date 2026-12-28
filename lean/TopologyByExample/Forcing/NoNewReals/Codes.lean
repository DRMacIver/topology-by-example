/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.NoNewReals.Eval
public import TopologyByExample.Forcing.NoNewReals.Info
public import TopologyByExample.Forcing.TreePoset.Params

/-!
# The set of codes of refinements

The codes of the members of level `δ` of the promises with names in the submodel `K` form a
countable set. If the generic filter has a condition which is generic for a submodel `N`
containing `K`, this set belongs to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ θ' B C K N Z a c d e s t x y α δ ζ τ : ZFSet.{u}}

/-- The promise `Z` belongs to a condition. -/
@[expose] def Used (C Z : ZFSet.{u}) : Prop := ∃ p ∈ C, ∃ a F, p = ZFSet.pair a F ∧ Z ∈ F

/-- The set `s` consists of the pairs of the value of `τ` and `x`, for the pairs `(τ, x)` in the
code `B`. -/
@[expose] def Ev (G : Set ZFSet.{u}) (B s : ZFSet.{u}) : Prop :=
  ∀ c, c ∈ s ↔ ∃ τ x, ZFSet.pair τ x ∈ B ∧ c = ZFSet.pair (val G τ) x

/-- The code `B` describes a member of height `δ` of the promise named by `ζ`. -/
@[expose] def IsCode (V : Set ZFSet.{u}) [TransitiveModel V] (G : Set ZFSet.{u})
    (δ ζ B : ZFSet.{u}) : Prop :=
  ∃ s ∈ fins V, Ev G B s ∧ ZFSet.pair δ s ∈ val G ζ ∧ Used (conds V) (val G ζ)

/-- The relation `Ev`, with the valuation map `e` as a parameter. -/
@[expose] def EvR (e B s : ZFSet.{u}) : Prop :=
  (∀ c ∈ s, ∃ τ x, ZFSet.pair τ x ∈ B ∧ ∃ τ' T, ZFSet.pair τ' T ∈ e ∧ τ' = τ ∧
    c = ZFSet.pair T x) ∧ ∀ τ x, ZFSet.pair τ x ∈ B → ∃ τ' T, ZFSet.pair τ' T ∈ e ∧ τ' = τ ∧
      ZFSet.pair T x ∈ s

/-- The relation `EvR` is bounded. -/
theorem pureDelta0_evR (e B s : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ EvR (ρ e) (ρ B) (ρ s) :=
  ((PureDelta0.ball s (.bex_pair_mem (B + 1) (.bex_pair_mem (e + 3) ((PureDelta0.eq 1 3).and
    (PureDelta0.isPair 0 2 4))))).and (.ball_pair_mem B (.bex_pair_mem (e + 2)
      ((PureDelta0.eq 1 3).and (PureDelta0.pair_mem 0 2 (s + 4)))))).of_iff fun _ ↦ Iff.rfl

/-- The relation `Used` is bounded. -/
theorem pureDelta0_used (C Z : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Used (ρ C) (ρ Z) :=
  (PureDelta0.bex C (.bex_pair 0 (PureDelta0.mem (Z + 3) 0))).of_iff fun _ ↦ Iff.rfl

/-- The two descriptions of the value of a code agree. -/
theorem evR_iff {A : ZFSet.{u}} (he : ∀ z, z ∈ e ↔ ∃ x ∈ A, z = ZFSet.pair x (val G x))
    (hB : ∀ τ x, ZFSet.pair τ x ∈ B → τ ∈ A) : EvR e B s ↔ Ev G B s := by
  have hv {τ T} (h : ZFSet.pair τ T ∈ e) : T = val G τ := by
    obtain ⟨x, -, h⟩ := (he _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rfl
  constructor
  · rintro ⟨h₁, h₂⟩ c
    constructor
    · intro hc
      obtain ⟨τ, x, hB, τ', T, h, rfl, rfl⟩ := h₁ c hc
      exact ⟨τ', x, hB, by rw [hv h]⟩
    · rintro ⟨τ, x, hB, rfl⟩
      obtain ⟨τ', T, h, rfl, hs⟩ := h₂ τ x hB
      rwa [← hv h]
  · refine fun h ↦ ⟨fun c hc ↦ ?_, fun τ x hx ↦ ?_⟩
    · obtain ⟨τ, x, hx, rfl⟩ := (h c).mp hc
      exact ⟨τ, x, hx, τ, _, (he _).mpr ⟨τ, hB τ x hx, rfl⟩, rfl, rfl⟩
    · exact ⟨τ, _, (he _).mpr ⟨τ, hB τ x hx, rfl⟩, rfl, (h _).mpr ⟨τ, x, hx, rfl⟩⟩

/-- A used set is a promise. -/
theorem Used.mem_proms (h : Used (conds V) Z) : Z ∈ proms V := by
  obtain ⟨p, hp, a, F, rfl, hZ⟩ := h
  exact (pair_mem_conds.mp hp).2.1.2.1 hZ

/-- The elements of `names P K`. -/
theorem mem_names : x ∈ names P K ↔ x ∈ K ∧ IsName P.P x := ZFSet.mem_sep

/-- The set of names in a submodel belongs to larger submodels. -/
theorem names_mem (hN : Base P C θ' N) (hKN : K ∈ N) : names P K ∈ N := by
  have hKM := hN.model.trans hKN
  have hs : ({K} : ZFSet.{u}) ∈ N := hN.model.finite_mem hKN
    ((Set.finite_singleton K).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hKN
  have h := model_dom_mem hN.model (genericSubmodelName_mem_model P hN.model hN.P_mem hN.one_mem hs
    (isCountableIn_singleton hKM) (ZFSet.mem_singleton.mpr rfl))
  convert h using 1
  ext x
  rw [mem_names, mem_dom]
  constructor
  · rintro ⟨hx, hn⟩
    exact ⟨P.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, x,
      hx, hn, rfl⟩⟩
  · rintro ⟨y, hy⟩
    obtain ⟨-, t, ht, hn, h⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
    exact ⟨ht, hn⟩

section Codes

variable (hS : Setting P C) (hG : IsGeneric P G) (hN : Base P C θ' N) (hqN : GenFor P N G)
  (hKN : K ∈ N) (hKc : IsCountableIn M.carrier K)
  (hU : powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
    (binPairs M.carrier)))) ∈ N)

include hS hG hN hqN hKN hKc hU

/-- **Codes.** The set of codes of members of promises of level `δ` belongs to `N`. -/
theorem exists_codes (hδN : δ ∈ N) : ∃ 𝒴 ∈ N, ∀ ζ B, ZFSet.pair ζ B ∈ 𝒴 ↔ ζ ∈ names P K ∧
    B ∈ finSubsetsIn M.carrier (ZFSet.prod (names P K) (binPairs M.carrier)) ∧
      IsCode (M.extend P hG).carrier G δ ζ B := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hNG := hN.extend hS hG hqN
  have hCG := hN.conds_mem hS hG
  have hA := names_mem hN hKN
  have hAK : names P K ⊆ K := ZFSet.sep_subset
  have hpA := Model.prod_mem hN.model hA hN.pairs
  have hFA := model_finSubsets_mem hN.model hpA
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hN.one_mem hA fun x hx ↦ (mem_names.mp hx).2
  have he := hEv G hG
  have heG : val G E ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨E, hE, hEn, rfl⟩
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ ζ B, ρ 0 = ZFSet.pair ζ B ∧ ∃ s ∈ ρ 3,
      EvR (ρ 1) B s ∧ ∃ ζ' Z, ZFSet.pair ζ' Z ∈ ρ 1 ∧ ζ' = ζ ∧ ZFSet.pair (ρ 4) s ∈ Z ∧
        Used (ρ 2) Z :=
    (PureDelta0.bex_pair 0 (.bex 5 ((pureDelta0_evR 4 1 0).and (.bex_pair_mem 4
      ((PureDelta0.eq 1 4).and ((PureDelta0.pair_mem 9 2 0).and (pureDelta0_used 7 0))))))).of_iff
        fun _ ↦ Iff.rfl
  have hprod := hN.sub hG (Model.prod_mem hN.model hA hFA)
  have h𝒴 := hNG.sep hprod hR [val G E, conds (M.extend P hG).carrier,
    fins (M.extend P hG).carrier, δ] (by
      simp [heG, hCG, model_fins_mem hNG hCG, hN.sub hG hδN]) fun _ _ ↦ Iff.rfl
  set 𝒴 := ZFSet.sep _ _ with h𝒴d
  have hm (ζ B) : ZFSet.pair ζ B ∈ 𝒴 ↔ ζ ∈ names P K ∧
      B ∈ finSubsetsIn M.carrier (ZFSet.prod (names P K) (binPairs M.carrier)) ∧
        IsCode (M.extend P hG).carrier G δ ζ B := by
    rw [h𝒴d, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
    refine and_congr_right fun hζ ↦ and_congr_right fun hB ↦ ?_
    have hBA (τ x) (h : ZFSet.pair τ x ∈ B) : τ ∈ names P K :=
      (ZFSet.pair_mem_prod.mp (((mem_finSubsetsIn_iff (hN.model.trans hpA)).mp hB).1 h)).1
    constructor
    · rintro ⟨ζ', B', h, s, hs, hB, ζ'', Z, hZ, rfl, h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨x, -, h⟩ := (he _).mp hZ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨s, hs, (evR_iff he hBA).mp hB, h₁, h₂⟩
    · rintro ⟨s, hs, hB, h₁, h₂⟩
      exact ⟨ζ, B, rfl, s, hs, (evR_iff he hBA).mpr hB, ζ, _, (he _).mpr ⟨ζ, hζ, rfl⟩, rfl, h₁, h₂⟩
  refine ⟨𝒴, ?_, hm⟩
  have hsub : 𝒴 ⊆ ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K (binPairs M.carrier))) := by
    intro w hw
    obtain ⟨ζ, hζ, B, hB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hw)
    obtain ⟨hB, hBf⟩ := (mem_finSubsetsIn_iff (hN.model.trans hpA)).mp hB
    refine ZFSet.pair_mem_prod.mpr ⟨hAK hζ, (mem_finSubsetsIn_iff (prod_mem (hN.model.trans hKN)
      binPairs_mem)).mpr ⟨fun b hb ↦ ?_, hBf⟩⟩
    obtain ⟨τ, hτ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hB hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hAK hτ, hx⟩
  have hprodM : ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K (binPairs M.carrier))) ∈
      M.carrier := prod_mem (hN.model.trans hKN) (finSubsetsIn_mem (prod_mem
        (hN.model.trans hKN) binPairs_mem))
  have hcount : IsCountableIn (M.extend P hG).carrier 𝒴 := by
    refine isCountableIn_of_subset (hNG.trans h𝒴) hNG.elem.1 (fun w hw ↦ ?_) hNG.elem.2.1
    obtain ⟨ζ, hζ, B, hB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hw)
    obtain ⟨hB', hBf⟩ := (mem_finSubsetsIn_iff (hN.model.trans hpA)).mp hB
    obtain ⟨-, -, s, hs, hBs, h₁, h₂⟩ := (hm ζ B).mp hw
    have hAG {τ} (hτ : τ ∈ names P K) : τ ∈ genericSubmodel P N G :=
      hN.sub hG (hN.model.countable_subset hKN hKc (hAK hτ))
    refine hNG.pair (hAG hζ) (hNG.finite_mem heG hBf fun b hb ↦ ?_)
    obtain ⟨τ, hτ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hB' hb)
    have hc := (hBs _).mpr ⟨τ, x, hb, rfl⟩
    obtain ⟨hT, hxT⟩ := pair_mem_nodes.mp ((mem_fins.mp hs).1 hc)
    refine hNG.pair (hAG hτ) (level_subset hNG hT ((mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨τ, hN.model.countable_subset hKN hKc (hAK hτ), (mem_names.mp hτ).2, rfl⟩) hxT ?_)
    rw [lev_pair.mp (isPromise_level h₂.mem_proms h₁ hc)]
    exact hN.sub hG hδN
  exact hN.ground hG hqN h𝒴 hU ((mem_powersetIn hprodM).mpr
    ⟨hS.countable G hG _ hprodM 𝒴 (hNG.trans h𝒴) hsub hcount, hsub⟩)

end Codes

end TopologyByExample.Forcing.NoNewReals
