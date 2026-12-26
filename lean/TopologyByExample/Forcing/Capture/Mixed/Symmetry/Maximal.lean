/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer013
public import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms

/-!
# The forcing maximal principle

If every generic extension by a forcing poset `P` over a countable transitive model `M`
contains a witness to a first-order formula `φ` (with named parameters), then there is a
single `P`-name `τ ∈ M` whose interpretation witnesses `φ` in every generic extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Definability of `fun τ r ↦ IsName P.P τ ∧ Forces P φ r (envCons τ ρ)`. -/
private theorem definable2_name_forces (P : ForcingPoset M.carrier) (φ : ZFFormula)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M.carrier) :
    Definable2 M.carrier (fun r τ ↦ IsName P.P τ ∧ Forces P φ r (envCons τ ρ)) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces P φ
  have hName : Definable1 M.carrier (IsName P.P) := definable1_isName P.P_mem
  have hName2 : Definable2 M.carrier (fun _ τ ↦ IsName P.P τ) :=
    hName.reindex (fun _ ↦ 1) |>.of_iff fun _ _ ↦ Iff.rfl
  -- Map `ψ`'s variables `interleave (envCons r (envCons τ ρ)) σ`
  -- to `interleave η (interleave ρ σ)` where `η 0 = r`, `η 1 = τ`.
  let g : ℕ → ℕ := fun n ↦
    if n = 0 then 0
    else if n = 2 then 2
    else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
    else 2 * (2 * (n / 2) + 1) + 1
  have hForces : Definable2 M.carrier (fun r τ ↦ Forces P φ r (envCons τ ρ)) := by
    refine ⟨ψ.reindex g, interleave ρ σ, interleave_mem hρ hσ, fun η hη ↦ ?_⟩
    rw [realize_reindex]
    have hcomp : interleave η (interleave ρ σ) ∘ g =
        interleave (envCons (η 0) (envCons (η 1) ρ)) σ := by
      funext n
      rcases n with _ | _ | _ | m
      · simp [g, interleave]
      · simp [g, interleave]
      · simp [g, interleave]
      · simp only [Function.comp_apply, g, Nat.add_eq_zero_iff, one_ne_zero, and_false,
          ↓reduceIte, show m + 3 ≠ 2 by omega]
        by_cases hpar : (m + 3) % 2 = 0
        · simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
          unfold interleave
          simp only [hpar, ↓reduceIte]
          have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
          conv_rhs => rw [hk]
          rfl
        · simp only [hpar, ↓reduceIte, interleave_odd]
          unfold interleave
          simp [hpar]
    rw [hcomp]
    have harg : ∀ i, envCons (η 0) (envCons (η 1) ρ) i ∈ M.carrier := fun i ↦ by
      rcases i with _ | _ | i
      · exact hη 0
      · exact hη 1
      · exact hρ i
    simpa using hψ (envCons (η 0) (envCons (η 1) ρ)) harg
  exact hName2.and hForces

/-- **The Forcing Maximal Principle:** if every `P`-generic extension of `M` contains a
witness to `φ(·, val G ∘ ρ)`, then there is a single `P`-name `τ ∈ M` whose value
witnesses `φ` in every `P`-generic extension of `M`. -/
theorem maximal_principle (P : ForcingPoset M.carrier) (φ : ZFFormula)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M.carrier) (hρn : ∀ i, IsName P.P (ρ i))
    (hex : ∀ G, ∀ hG : IsGeneric P G,
      ∃ x ∈ (M.extend P hG).carrier, Realize (M.extend P hG).carrier φ (envCons x (val G ∘ ρ))) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧
      ∀ G, ∀ hG : IsGeneric P G,
        Realize (M.extend P hG).carrier φ (envCons (val G τ) (val G ∘ ρ)) := by
  have hDef := definable2_name_forces P φ hρ
  -- The set of conditions forcing a concrete witness name is dense and internal in `M`.
  let D := ZFSet.sep (fun r ↦ ∃ τ ∈ M.carrier, IsName P.P τ ∧ Forces P φ r (envCons τ ρ)) P.P
  have hDdef : Definable1 M.carrier
      (fun r ↦ ∃ τ ∈ M.carrier, IsName P.P τ ∧ Forces P φ r (envCons τ ρ)) :=
    DefinablePred.ex (hDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))
  have hDm : D ∈ M.carrier := sep_mem_of_definable hDdef P.P_mem
  have hDdense : P.IsDense D := fun q hq ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    obtain ⟨x, hx, hreal⟩ := hex G hG
    obtain ⟨τ, hτM, hτn, rfl⟩ := hx
    have heq : envCons (val G τ) (val G ∘ ρ) = val G ∘ envCons τ ρ := by
      funext i; cases i <;> rfl
    rw [heq] at hreal
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φ (fun i ↦ by cases i <;> [exact hτM; exact hρ _])
      (fun i ↦ by cases i <;> [exact hτn; exact hρn _])).mp hreal
    obtain ⟨r, hrG, hrq, hrp⟩ := hG.directed hqG hpG
    have hrP := hG.subset hrG
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, τ, hτM, hτn, hpF.mono hrp⟩, hrq⟩
  -- Pick a maximal antichain `A ⊆ D` inside `M`.
  obtain ⟨A, hAant, hAD, hAmax⟩ := exists_max_antichain_in_subset P hDm ZFSet.sep_subset
  obtain ⟨hAm, hAsub, hAdisj⟩ := (mem_antichainsIn P).mp hAant
  -- Collect witness names for every condition in `A` and pick a selector function `F ∈ M`.
  obtain ⟨B, hBm, hBcov⟩ := collection_of_definable hDef hAm fun r hr ↦
    (ZFSet.mem_sep.mp (hAD hr)).2
  obtain ⟨F, hFm, hFfunc, hFrel⟩ := exists_selector_of_definable hAm hBm hDef hBcov
  let B3 := ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion B))
  have hBm3 : B3 ∈ M.carrier := sUnion_mem (sUnion_mem (sUnion_mem hBm))
  let τ := ZFSet.sep
    (fun z ↦ ∃ r ∈ A, ∃ σ ∈ B3, ∃ s ∈ P.P, ∃ q ∈ P.P,
        z = ZFSet.pair σ q ∧ ZFSet.pair σ s ∈ apply F r ∧ P.Le q r ∧ P.Le q s)
    (ZFSet.prod B3 P.P)
  have hτm : τ ∈ M.carrier := by
    let PP := P.P
    let PL := P.le
    have hPP : PP ∈ M.carrier := P.P_mem
    have hPL : PL ∈ M.carrier := P.le_mem
    have hPdef : Definable1 M.carrier (fun z ↦
        ∃ r ∈ A, ∃ σ ∈ B3, ∃ s ∈ PP, ∃ q ∈ PP,
          ∃ w ∈ M.carrier, w = apply F r ∧
          z = ZFSet.pair σ q ∧ ZFSet.pair σ s ∈ w ∧
          ZFSet.pair q r ∈ PL ∧ ZFSet.pair q s ∈ PL) := by
      have happ := CaptureIteration.apply_def (V := M.carrier)
      zfdef [happ]
    have heq : τ = ZFSet.sep (fun z ↦
        ∃ r ∈ A, ∃ σ ∈ B3, ∃ s ∈ P.P, ∃ q ∈ P.P,
          ∃ w ∈ M.carrier, w = apply F r ∧
          z = ZFSet.pair σ q ∧ ZFSet.pair σ s ∈ w ∧ P.Le q r ∧ P.Le q s) (ZFSet.prod B3 P.P) := by
      ext z; rw [ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
        exists_congr fun σ ↦ and_congr_right fun _ ↦
        exists_congr fun s ↦ and_congr_right fun _ ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦
        ⟨fun h ↦ ⟨apply F r, apply_mem hFm (TransitiveModel.trans hAm hr), rfl, h⟩,
          fun ⟨_, _, he, h⟩ ↦ he ▸ h⟩
    rw [heq]
    exact sep_mem_of_definable hPdef (prod_mem hBm3 P.P_mem)
  have hname_in_B3 {r σ s : ZFSet.{u}} (hr : r ∈ A) (hpair : ZFSet.pair σ s ∈ apply F r) :
      σ ∈ B3 := by
    have hF_in_B : apply F r ∈ B := by
      obtain ⟨y, hy, _⟩ := hFfunc.2 r hr
      have heq := apply_eq_of_mem (isFunction_of_isFunc hFfunc) hy
      rw [heq]
      exact (ZFSet.pair_mem_prod.mp (hFfunc.1 hy)).2
    have h1 : ({σ, s} : ZFSet.{u}) ∈ ZFSet.pair σ s := by simp [ZFSet.pair]
    have h2 : σ ∈ ({σ, s} : ZFSet.{u}) := by simp
    exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
      ⟨_, hF_in_B, hpair⟩, h1⟩, h2⟩
  have hτn : IsName P.P τ :=
    isName_iff.mpr fun z hz ↦ by
      obtain ⟨-, r, hr, σ, -, s, -, q, hq, rfl, hσs, -, -⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨σ', s', he, -, hn⟩ := isName_iff.mp (hFrel r hr).1 _ hσs
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨σ, q, rfl, hq, hn⟩
  refine ⟨τ, hτm, hτn, fun G hG ↦ ?_⟩
  -- Find the unique condition `r₀ ∈ A ∩ G`.
  have hA_meets : ∃ r₀ ∈ A, r₀ ∈ G := by
    let D' := ZFSet.sep (fun p ↦ ∃ r ∈ A, P.Le p r) P.P
    have hD'm : D' ∈ M.carrier := by
      have hle : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
      exact sep_mem_of_definable (by zfdef [hle]) P.P_mem
    have hD'd : P.IsDense D' := fun p hp ↦ by
      obtain ⟨d, hdD, hdp⟩ := hDdense p hp
      obtain ⟨r, hrA, hcomp⟩ := hAmax d hdD
      obtain ⟨w, hw, hwd, hwr⟩ := hcomp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, r, hrA, hwr⟩, hwd.trans hdp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'm hD'd
    obtain ⟨-, r₀, hr₀A, hpr₀⟩ := ZFSet.mem_sep.mp hpD'
    exact ⟨r₀, hr₀A, hG.upward hpG (hAsub hr₀A) hpr₀⟩
  obtain ⟨r₀, hr₀A, hr₀G⟩ := hA_meets
  -- Show `val G τ = val G (apply F r₀)`.
  have hval_eq : val G τ = val G (apply F r₀) := by
    ext y
    rw [mem_val, mem_val]
    constructor
    · rintro ⟨σ, q, hσq, hqG, rfl⟩
      obtain ⟨-, r, hrA, σ', -, s, hs, q', -, heq, hσs, hqr, hqs⟩ := ZFSet.mem_sep.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hrG := hG.upward hqG (hAsub hrA) hqr
      have hreq : r = r₀ := by
        by_contra hne
        obtain ⟨w, hw, hw1, hw2⟩ := hG.directed hrG hr₀G
        exact hAdisj r hrA r₀ hr₀A hne ⟨w, hG.subset hw, hw1, hw2⟩
      subst hreq
      exact ⟨σ, s, hσs, hG.upward hqG hs hqs, rfl⟩
    · rintro ⟨σ, s, hσs, hsG, rfl⟩
      obtain ⟨q, hqG, hqr₀, hqs⟩ := hG.directed hr₀G hsG
      have hqP := hG.subset hqG
      have hsP := hG.subset hsG
      have hσB := hname_in_B3 hr₀A hσs
      refine ⟨σ, q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσB, hqP⟩,
        r₀, hr₀A, σ, hσB, s, hsP, q, hqP, rfl, hσs, hqr₀, hqs⟩, hqG, rfl⟩
  rw [hval_eq]
  have hFr₀ := hFrel r₀ hr₀A
  have heq_env : envCons (val G (apply F r₀)) (val G ∘ ρ) = val G ∘ envCons (apply F r₀) ρ := by
    funext i; cases i <;> rfl
  rw [heq_env]
  exact (truth_lemma hG φ (fun i ↦ by
      cases i with
      | zero => exact apply_mem hFm (TransitiveModel.trans hAm hr₀A)
      | succ i => exact hρ i)
    (fun i ↦ by cases i <;> [exact hFr₀.1; exact hρn _])).mpr ⟨r₀, hr₀G, hFr₀.2⟩

end TopologyByExample.Forcing.CaptureSymmetry
