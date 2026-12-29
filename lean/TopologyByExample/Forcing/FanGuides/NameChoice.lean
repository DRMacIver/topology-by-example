/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TestSystems.LastValue
import TopologyByExample.Forcing.PartitionTight.ForceMix
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# One table for all generic sets

Suppose that every generic extension by a poset `P` contains a function from `I` to `C` with a
property given by a formula. Then the ground model contains one table for `P` whose values in every
generic extension have this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PPointLimit PartitionTight CanjarIteration
open RandomGuess (Table)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I C W : ZFSet.{u}}

/-- The values of `e` at the members of `I` are unique members of `C`, and small. -/
@[expose] def FuncF (e I C W : ZFSet.{u}) : Prop := ∀ x ∈ I, ∃ a ∈ C, ZFSet.pair x a ∈ e ∧
  ZFSet.pair x a ∈ W ∧ ∀ a' ∈ C, ZFSet.pair x a' ∈ e → a' ⊆ a ∧ a ⊆ a'

/-- **One table for all generic sets.** -/
theorem exists_table_of_generic {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    (hI : I ∈ M.carrier) (hC : C ∈ M.carrier) (hW : W ∈ M.carrier) {ν : ℕ → ZFSet.{u}}
    (hν : ∀ i, ν i ∈ M.carrier) (hνn : ∀ i, IsName P.P (ν i))
    (h : ∀ G (hG : IsGeneric P G), ∃ e ∈ (M.extend P hG).carrier, FuncF e I C W ∧
      Φ (M.extend P hG).carrier (envCons e (val G ∘ ν))) :
    ∃ E ∈ M.carrier, Table P I C W E ∧ ∀ G (hG : IsGeneric P G), ∃ e ∈ (M.extend P hG).carrier,
      (∀ x ∈ I, ∀ a ∈ C, ZFSet.pair x a ∈ e ↔ ∃ w ∈ G, ZFSet.pair w (ZFSet.pair x a) ∈ E) ∧
        Φ (M.extend P hG).carrier (envCons e (val G ∘ ν)) := by
  -- The property, with further parameters.
  let ν' : ℕ → ZFSet.{u} := fun
    | 0 => check P.one I
    | 1 => check P.one C
    | 2 => check P.one W
    | n + 3 => ν n
  have hν' (i : ℕ) : ν' i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [check_mem P.one_mem hI, check_mem P.one_mem hC, check_mem P.one_mem hW, hν i]
  have hνn' (i : ℕ) : IsName P.P (ν' i) := by
    rcases i with _ | _ | _ | i
    exacts [isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _,
      hνn i]
  let s : ℕ → ℕ := fun
    | 0 => 0
    | n + 1 => n + 4
  have hF : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ FuncF (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
    unfold FuncF
    pure_terms
  obtain ⟨φ, hφ⟩ := hF.and (hΦ.reindex s)
  have key (G) (hG : IsGeneric P G) (σ : ZFSet.{u}) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) :
      (∃ p ∈ G, Forces P φ p (envCons σ ν')) ↔ FuncF (val G σ) I C W ∧
        Φ (M.extend P hG).carrier (envCons (val G σ) (val G ∘ ν)) := by
    have h1 (i : ℕ) : envCons σ ν' i ∈ M.carrier := by cases i <;> [exact hσ; exact hν' _]
    have h2 (i : ℕ) : IsName P.P (envCons σ ν' i) := by cases i <;> [exact hn; exact hνn' _]
    rw [← truth_lemma hG φ h1 h2]
    refine (hφ (genericExtension M.carrier P.P G) (M.extend P hG).model.trans _
      fun i ↦ ⟨_, h1 i, h2 i, rfl⟩).trans ?_
    have h3 : (val G ∘ envCons σ ν') ∘ s = envCons (val G σ) (val G ∘ ν) := by
      funext i
      cases i <;> rfl
    have hc (x : ZFSet.{u}) : val G (check P.one x) = x := val_check hG.one_mem x
    refine and_congr ?_ (iff_of_eq (congrArg (Φ _) h3))
    change FuncF (val G σ) (val G (check P.one I)) (val G (check P.one C))
      (val G (check P.one W)) ↔ _
    rw [hc, hc, hc]
  -- A set of names which suffices.
  let R (v σ : ZFSet.{u}) : Prop := IsName P.P σ ∧ Forces P φ v (envCons σ ν')
  have hPM := P.P_mem
  have hle := definable_le P
  have hR : Definable2 M.carrier R := by
    have h1 := definable1_isName (M := M.carrier) hPM
    have h2 := definable_forces_cons M P φ hν'
    zfdef [h1, h2]
  have hd (v) (hv : v ∈ P.P) : ∃ v', P.Le v' v ∧ ∃ σ ∈ M.carrier, R v' σ := by
    obtain ⟨G, hG, hvG⟩ := exists_generic M P hv
    obtain ⟨e, ⟨σ, hσ, hn, rfl⟩, h1⟩ := h G hG
    obtain ⟨p, hp, h2⟩ := (key G hG σ hσ hn).mpr h1
    obtain ⟨v', -, h3, h4⟩ := hG.directed hvG hp
    exact ⟨v', h3, σ, hσ, hn, h2.mono h4⟩
  obtain ⟨B, hB, hBR⟩ := collection_of_definable hR
    (a := ZFSet.sep (fun v ↦ ∃ σ ∈ M.carrier, R v σ) P.P) (sep_mem_of_definable (by zfdef [hR]) hPM)
    fun v hv ↦ (ZFSet.mem_sep.mp hv).2
  have hB' : ZFSet.sep (fun σ ↦ IsName P.P σ) B ∈ M.carrier :=
    sep_mem_of_definable (definable1_isName hPM) hB
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ := mixName_exists M P P.one_mem_P hB'
    (fun σ hσ ↦ (ZFSet.mem_sep.mp hσ).2) hR fun v hv _ ↦ by
      obtain ⟨v', h1, hex⟩ := hd v hv
      obtain ⟨σ, hσ, h2⟩ := hBR v' (ZFSet.mem_sep.mpr ⟨h1.mem_left, hex⟩)
      exact ⟨v', h1.mem_left, h1, σ, ZFSet.mem_sep.mpr ⟨hσ, h2.1⟩, h2⟩
  have hgood (G) (hG : IsGeneric P G) : FuncF (val G μ) I C W ∧
      Φ (M.extend P hG).carrier (envCons (val G μ) (val G ∘ ν)) := by
    obtain ⟨a, haG, haA⟩ := LaverHitting.generic_meets hG hG.one_mem ha haa.1 hpred
    obtain ⟨-, σ, hσ, ⟨hn, h1⟩, heq⟩ := hspec a haA
    have hσM := trans hB' hσ
    have h2 := (truth_eq hG hμ hσM hμn hn).mpr ⟨a, haG, heq⟩
    rw [h2]
    exact (key G hG σ hσM hn).mp ⟨a, haG, h1⟩
  -- The table of the values which are forced.
  have hck := definable2_check (M := M.carrier) P.one_mem
  have hfm := definable3_forcesMem P
  let T (u x a : ZFSet.{u}) : Prop := ∃ c ∈ M.carrier, c = check P.one (ZFSet.pair x a) ∧
    ForcesMem P u c μ ∧ ZFSet.pair x a ∈ W ∧ a ∈ C
  have htr {G} (hG : IsGeneric P G) {x a : ZFSet.{u}} (hx : x ∈ I) (ha : a ∈ C) :
      ZFSet.pair x a ∈ val G μ ↔ ∃ p ∈ G, ForcesMem P p (check P.one (ZFSet.pair x a)) μ := by
    have h := truth_mem hG (check_mem P.one_mem (pair_mem (trans hI hx) (trans hC ha))) hμ
      (isName_check P.one_mem_P (ZFSet.pair x a)) hμn
    rwa [val_check hG.one_mem] at h
  have hchk : Definable3 M.carrier (fun c x a ↦ c = check P.one (ZFSet.pair x a)) := by
    have : Definable3 M.carrier (fun c x a ↦ ∃ y ∈ M.carrier, y = ZFSet.pair x a ∧
        c = check P.one y) := by zfdef [hck]
    refine this.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, pair_mem (hρ _) (hρ _), rfl, h⟩⟩
    rintro ⟨y, -, rfl, h⟩
    exact h
  obtain ⟨E, hE, hEt, hEv⟩ := RandomGuess.exists_table (P := P) (W := W) hI hC (R := T)
    (by zfdef [hchk, hfm]) (fun u x a ⟨_, _, _, _, h, _⟩ ↦ h) fun s hs x hx ↦ by
      obtain ⟨G, hG, hsG⟩ := exists_generic M P hs
      obtain ⟨a, ha, h1, h2, -⟩ := (hgood G hG).1 x hx
      obtain ⟨p, hp, h3⟩ := (htr hG hx ha).mp h1
      obtain ⟨v, -, h4, h5⟩ := hG.directed hsG hp
      exact ⟨v, h4, a, ha, _, check_mem P.one_mem (pair_mem (trans hI hx) (trans hC ha)), rfl,
        h3.mono h5, h2, ha⟩
  refine ⟨E, hE, hEt, fun G hG ↦ ⟨_, ⟨μ, hμ, hμn, rfl⟩, fun x hx a ha ↦ ?_, (hgood G hG).2⟩⟩
  have hval {w a : ZFSet.{u}} (hw : w ∈ G) (h : ZFSet.pair w (ZFSet.pair x a) ∈ E) :
      ZFSet.pair x a ∈ val G μ := by
    obtain ⟨u, hwu, _, -, rfl, h1, -, h2⟩ := hEv _ _ _ h
    exact (htr hG hx h2).mpr ⟨w, hw, h1.mono hwu⟩
  refine ⟨fun h1 ↦ ?_, fun ⟨w, hw, h1⟩ ↦ hval hw h1⟩
  have hxM := trans hI hx
  obtain ⟨w, hw, ⟨b, hb, h2⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ ∃ a ∈ C, ZFSet.pair w (ZFSet.pair x a) ∈ E) (by zfdef) fun v hv _ ↦ by
      obtain ⟨u, a, h1, h2⟩ := hEt.dense v hv x hx
      exact ⟨u, h1.mem_left, h1, a, (hEt.mem h2).2.2, h2⟩
  obtain ⟨a₀, -, -, -, h3⟩ := (hgood G hG).1 x hx
  have h4 := h3 a ha h1
  have h5 := h3 b hb (hval hw h2)
  have h6 : a = b := ZFSet.ext fun z ↦ ⟨fun hz ↦ h5.2 (h4.1 hz), fun hz ↦ h4.2 (h5.1 hz)⟩
  exact ⟨w, hw, h6 ▸ h2⟩

end TopologyByExample.Forcing.FanIteration
