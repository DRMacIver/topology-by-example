/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# The principles as closed sentences

Both principles about small neighbourhood bases on `ω₂` are expressed by closed sentences.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section InternalPredicates

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Closed sentences for the two principles -/

/-- If `x ∈ M` and `∀ n, ρ n ∈ M`, then `∀ n, envCons x ρ n ∈ M`. -/
private lemma envCons_mem_M {M : Set ZFSet.{u}} {x : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hx : x ∈ M) (hρ : ∀ n, ρ n ∈ M) : ∀ n, envCons x ρ n ∈ M
  | 0 => hx
  | _ + 1 => hρ _

/-- Formula asserting `v_c = zfSucc v_a` (i.e. `∀ z, z ∈ v_c ↔ z = v_a ∨ z ∈ v_a`). -/
def isZfSuccF (a c : ℕ) : ZFFormula :=
  .all (.iff (.mem 0 (c + 1)) (.or (.eq 0 (a + 1)) (.mem 0 (a + 1))))

private theorem realize_isZfSuccF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (a c : ℕ) :
    Realize M (isZfSuccF a c) ρ ↔ ρ c = zfSucc (ρ a) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isZfSuccF, realize_all]
  constructor
  · intro h; ext z
    rw [mem_zfSucc]
    constructor
    · intro hz
      have h1 := h z (hT (hρ c) hz)
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h1
      simpa only [envCons_zero, envCons_succ] using h1.mp hz
    · intro hz
      have hzM : z ∈ M := by
        rcases hz with rfl | hz
        · exact hρ a
        · exact hT (hρ a) hz
      have h1 := h z hzM
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h1
      exact h1.mpr (by simpa only [envCons_zero, envCons_succ] using hz)
  · intro h z _
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem]
    simp only [envCons_zero, envCons_succ, h, mem_zfSucc]

/-- Formula asserting `∃ pr, isPair(v_α, v_n, pr) ∧ pairMemF(pr, v_U, v_B)`. -/
def baseTripleF (α n U B : ℕ) : ZFFormula :=
  .ex (.and (.isPair (α + 1) (n + 1) 0) (pairMemF 0 (U + 1) (B + 1)))

private theorem realize_baseTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (α n U B : ℕ) :
    Realize M (baseTripleF α n U B) ρ ↔ ZFSet.pair (ZFSet.pair (ρ α) (ρ n)) (ρ U) ∈ ρ B := by
  rw [baseTripleF, realize_ex]
  constructor
  · rintro ⟨pr, hprM, hAnd⟩
    rw [realize_and, realize_isPair (TransitiveModel.trans (M := M)) hprM,
      realize_pairMemF (M := M) (by simpa only [envCons_succ] using hρ B)] at hAnd
    simp only [envCons_zero, envCons_succ] at hAnd
    exact hAnd.1 ▸ hAnd.2
  · intro h
    have hprM := TransitiveModel.pair_mem (hρ α) (hρ n)
    refine ⟨ZFSet.pair (ρ α) (ρ n), hprM, ?_⟩
    rw [realize_and, realize_isPair (TransitiveModel.trans (M := M)) hprM,
      realize_pairMemF (M := M) (by simpa only [envCons_succ] using hρ B)]
    simp only [envCons_zero, envCons_succ]
    exact ⟨trivial, h⟩

/-- Formula asserting `v_U ∩ v_V = ∅` (i.e. `∀ z ∈ v_U, z ∉ v_V`). -/
def disjointF (U V : ℕ) : ZFFormula :=
  .all (.imp (.mem 0 (U + 1)) (.not (.mem 0 (V + 1))))

private theorem realize_disjointF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (U V : ℕ) :
    Realize M (disjointF U V) ρ ↔ ρ U ∩ ρ V = ∅ := by
  have hT := TransitiveModel.trans (M := M)
  rw [disjointF, realize_all]
  constructor
  · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hzU hzV
    have h1 := h z (hT (hρ U) hzU)
    rw [realize_imp, realize_mem, realize_not, realize_mem] at h1
    exact h1 hzU hzV
  · intro h z _
    rw [realize_imp, realize_mem, realize_not, realize_mem]
    intro hzU hzV
    exact ZFSet.notMem_empty z (h ▸ ZFSet.mem_inter.mpr ⟨hzU, hzV⟩)

/-- Formula asserting `ZFSet.IsFunc (ZFSet.prod v_{w2} v_w) (𝒫^M(v_{w2})) v_B`. -/
def isBaseFuncF (w2 w B : ℕ) : ZFFormula :=
  .and
    (.all (.imp (.mem 0 (B + 1))
      (.ex (.ex (.ex (.and (.mem 2 (w2 + 4))
        (.and (.mem 1 (w + 4))
          (.and (.subset 0 (w2 + 4))
            (.ex (.and (.isPair 3 2 0) (.isPair 0 1 4)))))))))))
    (.all (.imp (.mem 0 (w2 + 1))
      (.all (.imp (.mem 0 (w + 2))
        (.ex (.and (.subset 0 (w2 + 3))
          (.and (baseTripleF 2 1 0 (B + 3))
            (.all (.imp (baseTripleF 3 2 0 (B + 4)) (.eq 0 1))))))))))

private theorem realize_isBaseFuncF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (w2 w B : ℕ) :
    Realize M (isBaseFuncF w2 w B) ρ ↔
      ZFSet.IsFunc (ZFSet.prod (ρ w2) (ρ w))
        (TransitiveModel.powersetIn M (ρ w2)) (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hPow := fun {y} => TransitiveModel.mem_powersetIn (hρ w2) (y := y)
  rw [isBaseFuncF, realize_and, realize_all, realize_all]
  constructor
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · have hzM := hT (hρ B) hz
      have h1 := hSub z hzM
      rw [realize_imp, realize_mem] at h1
      obtain ⟨α, hαM, h2⟩ := (realize_ex _ _ _).mp (h1 hz)
      obtain ⟨n, hnM, h3⟩ := (realize_ex _ _ _).mp h2
      obtain ⟨U, hUM, h4⟩ := (realize_ex _ _ _).mp h3
      rw [realize_and, realize_mem, realize_and, realize_mem, realize_and,
        realize_subset hT (by simpa only [envCons_zero] using hUM), realize_ex] at h4
      obtain ⟨hαw2, hnw, hUSub, pr, hprM, h5⟩ := h4
      rw [realize_and, realize_isPair hT (by simpa only [envCons_zero] using hprM),
        realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)] at h5
      simp only [envCons_zero, envCons_succ] at hαw2 hnw hUSub h5
      rw [h5.2, h5.1]
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hαw2, hnw⟩, hPow.mpr ⟨hUM, hUSub⟩⟩
    · obtain ⟨α, hαw2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp hp
      have hαM := hT (hρ w2) hαw2
      have hnM := hT (hρ w) hnw
      have h1 := hTot α hαM
      rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 hαw2 n hnM
      rw [realize_imp, realize_mem, realize_ex] at h2
      obtain ⟨U, hUM, h3⟩ := h2 hnw
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_and, realize_subset hT (by simpa only [envCons_zero] using hUM), realize_and,
        realize_baseTripleF hρ3, realize_all] at h3
      obtain ⟨hUSub, hTrip, hUniq⟩ := h3
      simp only [envCons_zero, envCons_succ] at hUSub hTrip
      refine ⟨U, hTrip, fun U' hU' => ?_⟩
      have hU'M : U' ∈ M :=
        hT (hT (hT (hρ B) hU') (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hU'R := hUniq U' hU'M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU'M hρ3), realize_eq] at hU'R
      exact hU'R (by simpa only [envCons_zero, envCons_succ] using hU')
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun z hzM => ?_, fun α hαM => ?_⟩
    · rw [realize_imp, realize_mem]
      intro hz
      obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hSub hz)
      obtain ⟨α, hαw2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp hpr
      obtain ⟨hUM, hUSub⟩ := hPow.mp hUPow
      have hαM := hT (hρ w2) hαw2
      have hnM := hT (hρ w) hnw
      rw [realize_ex]; refine ⟨α, hαM, ?_⟩
      rw [realize_ex]; refine ⟨n, hnM, ?_⟩
      rw [realize_ex]; refine ⟨U, hUM, ?_⟩
      rw [realize_and, realize_mem, realize_and, realize_mem, realize_and,
        realize_subset hT (by simpa only [envCons_zero] using hUM), realize_ex]
      refine ⟨hαw2, hnw, hUSub, ZFSet.pair α n, TransitiveModel.pair_mem hαM hnM, ?_⟩
      rw [realize_and, realize_isPair hT (by simpa using TransitiveModel.pair_mem hαM hnM),
        realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)]
      exact ⟨rfl, rfl⟩
    · rw [realize_imp, realize_mem, realize_all]
      intro hαw2 n hnM
      rw [realize_imp, realize_mem, realize_ex]
      intro hnw
      obtain ⟨U, hUMem, hUUniq⟩ := hTot (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hαw2, hnw⟩)
      obtain ⟨hUM, hUSub⟩ := hPow.mp (ZFSet.pair_mem_prod.mp (hSub hUMem)).2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      refine ⟨U, hUM, ?_⟩
      rw [realize_and, realize_subset hT (by simpa only [envCons_zero] using hUM), realize_and,
        realize_baseTripleF hρ3, realize_all]
      refine ⟨hUSub, by simpa only [envCons_zero, envCons_succ] using hUMem, fun U' hU'M => ?_⟩
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU'M hρ3), realize_eq]
      intro hU'Trip
      exact hUUniq U' (by simpa only [envCons_zero, envCons_succ] using hU'Trip)

/-- Formula asserting `IsFirstCountableOmegaTwoBaseIn M (ρ B)` given `ρ w2 = aleph2In M` and
`ρ w = ZFSet.omega`. -/
def isFirstCountableBaseF (w2 w B : ℕ) : ZFFormula :=
  .and (isBaseFuncF w2 w B)
  (.and
    -- mem_self
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3)) (.mem 2 0)))))))
  (.and
    -- antitone
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (isZfSuccF 1 0)
        (.all (.imp (baseTripleF 3 2 0 (B + 4))
          (.all (.imp (baseTripleF 4 2 0 (B + 5)) (.subset 0 1)))))))))))
  (.and
    -- open_base
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3))
        (.all (.imp (.mem 0 1)
          (.ex (.and (.mem 0 (w + 5))
            (.ex (.and (baseTripleF 2 1 0 (B + 6)) (.subset 0 3)))))))))))))
  (.and
    -- closed_base
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3))
        (.all (.imp (.mem 0 (w2 + 4))
          (.imp (.not (.mem 0 1))
            (.ex (.and (.mem 0 (w + 5))
              (.ex (.and (baseTripleF 2 1 0 (B + 6)) (disjointF 0 3))))))))))))))
    -- separates
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w2 + 2))
      (.imp (.not (.eq 1 0))
        (.ex (.and (.mem 0 (w + 3))
          (.ex (.and (baseTripleF 3 1 0 (B + 4)) (.not (.mem 2 0)))))))))))))))

private theorem realize_isFirstCountableBaseF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w2 w B : ℕ}
    (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega) :
    Realize M (isFirstCountableBaseF w2 w B) ρ ↔
      IsFirstCountableOmegaTwoBaseIn M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hApp : ∀ {f : ZFSet.{u}}, ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) f →
      ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair α n) (apply f (ZFSet.pair α n)) ∈ f ∧
        apply f (ZFSet.pair α n) ∈ M ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ f ↔ U = apply f (ZFSet.pair α n) := by
    intro f hf α hα n hn
    have hp : ZFSet.pair α n ∈ dom f := by
      rw [dom_eq_of_isFunc hf]; exact ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hf) hp
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hf.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hf).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [isFirstCountableBaseF, IsFirstCountableOmegaTwoBaseIn, realize_and,
    realize_isBaseFuncF hρ w2 w B, hw2, hw]
  refine and_congr_right fun hFunc => ?_
  have hAppB := hApp hFunc
  rw [realize_and, realize_and, realize_and, realize_and]
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))
  · rw [realize_all]; constructor
    · intro h α hα n hn
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp,
        realize_baseTripleF (envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))),
        realize_mem] at h3
      exact h3 (by simpa only [envCons_zero, envCons_succ] using hMem)
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      rw [realize_imp,
        realize_baseTripleF (envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))),
        realize_mem]
      intro hTrip
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip ⊢
      rw [((hAppB α hα n hn).2.2 U).mp hTrip]; exact h α hα n hn
  · rw [realize_all]; constructor
    · intro h α hα n hn
      have hsn := zfSucc_mem_omega hn
      obtain ⟨hMem1, hU1M, _⟩ := hAppB α hα n hn
      obtain ⟨hMem2, hU2M, _⟩ := hAppB α hα (zfSucc n) hsn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hsnM := hT TransitiveModel.omega_mem hsn
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) (zfSucc n) hsnM
      have hρ3 := envCons_mem_M hsnM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_isZfSuccF hρ3, realize_all] at h3
      have h4 := h3 rfl _ hU1M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU1M hρ3), realize_all] at h4
      have h5 := h4 (by simpa only [envCons_zero, envCons_succ] using hMem1) _ hU2M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU2M (envCons_mem_M hU1M hρ3)),
        realize_subset hT (by simpa only [envCons_zero] using hU2M)] at h5
      exact h5 (by simpa only [envCons_zero, envCons_succ] using hMem2)
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn sn hsnM
      have hρ3 := envCons_mem_M hsnM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_isZfSuccF hρ3, realize_all]; intro hsnEq U1 hU1M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU1M hρ3), realize_all]; intro hT1 U2 hU2M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU2M (envCons_mem_M hU1M hρ3)),
        realize_subset hT (by simpa only [envCons_zero] using hU2M)]
      intro hT2
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hsnEq hT1 hT2 ⊢
      rw [((hAppB α hα n hn).2.2 U1).mp hT1,
        ((hAppB α hα (zfSucc n) (zfSucc_mem_omega hn)).2.2 U2).mp (hsnEq ▸ hT2)]
      exact h α hα n hn
  · rw [realize_all]; constructor
    · intro h α hα n hn β hβU
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hβ2 : β ∈ aleph2In M :=
        ((TransitiveModel.mem_powersetIn aleph2In_mem).mp
          (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2).2 hβU
      have hβM := hT aleph2In_mem hβ2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp, realize_baseTripleF hρ3, realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hMem) β hβM
      rw [realize_imp, realize_mem, realize_ex] at h4
      obtain ⟨m, hmM, h5⟩ := h4 hβU
      rw [realize_and, realize_mem, realize_ex] at h5
      obtain ⟨hmW, V, hVM, h6⟩ := h5
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_subset hT (by simpa using hVM)] at h6
      simp only [envCons_zero, envCons_succ, hw] at hmW h6
      exact ⟨m, hmW, ((hAppB β hβ2 m hmW).2.2 V).mp h6.1 ▸ h6.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_baseTripleF hρ3, realize_all]; intro hTrip β hβM
      rw [realize_imp, realize_mem, realize_ex]; intro hβU
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip hβU
      have hUEq := ((hAppB α hα n hn).2.2 U).mp hTrip
      subst hUEq
      obtain ⟨m, hmW, hSub⟩ := h α hα n hn β hβU
      have hβ2 : β ∈ aleph2In M :=
        ((TransitiveModel.mem_powersetIn aleph2In_mem).mp
          (ZFSet.pair_mem_prod.mp (hFunc.1 hTrip)).2).2 hβU
      obtain ⟨hVMem, hVM, _⟩ := hAppB β hβ2 m hmW
      have hmM := hT TransitiveModel.omega_mem hmW
      refine ⟨m, hmM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hmW,
        apply (ρ B) (ZFSet.pair β m), hVM, ?_⟩
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_subset hT (by simpa using hVM)]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hVMem, hSub⟩
  · rw [realize_all]; constructor
    · intro h α hα n hn β hβ2 hβNot
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hβM := hT aleph2In_mem hβ2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp, realize_baseTripleF hρ3, realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hMem) β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_mem, realize_ex] at h4
      obtain ⟨m, hmM, h5⟩ := h4 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ2) hβNot
      rw [realize_and, realize_mem, realize_ex] at h5
      obtain ⟨hmW, V, hVM, h6⟩ := h5
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_disjointF hρ6] at h6
      simp only [envCons_zero, envCons_succ, hw] at hmW h6
      exact ⟨m, hmW, ((hAppB β hβ2 m hmW).2.2 V).mp h6.1 ▸ h6.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_baseTripleF hρ3, realize_all]; intro hTrip β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_mem, realize_ex]
      intro hβ2 hβNot
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip hβ2 hβNot
      have hUEq := ((hAppB α hα n hn).2.2 U).mp hTrip
      subst hUEq
      obtain ⟨m, hmW, hDisj⟩ := h α hα n hn β hβ2 hβNot
      obtain ⟨hVMem, hVM, _⟩ := hAppB β hβ2 m hmW
      have hmM := hT TransitiveModel.omega_mem hmW
      refine ⟨m, hmM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hmW,
        apply (ρ B) (ZFSet.pair β m), hVM, ?_⟩
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_disjointF hρ6]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hVMem, hDisj⟩
  · rw [realize_all]; constructor
    · intro h α hα β hβ hne
      have hαM := hT aleph2In_mem hα; have hβM := hT aleph2In_mem hβ
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_ex] at h2
      obtain ⟨n, hnM, h3⟩ := h2 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ) hne
      rw [realize_and, realize_mem, realize_ex] at h3
      obtain ⟨hnW, U, hUM, h4⟩ := h3
      have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hβM (envCons_mem_M hαM hρ)))
      rw [realize_and, realize_baseTripleF hρ4, realize_not, realize_mem] at h4
      simp only [envCons_zero, envCons_succ, hw] at hnW h4
      exact ⟨n, hnW, ((hAppB α hα n hnW).2.2 U).mp h4.1 ▸ h4.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_ex]
      intro hβ hne
      simp only [envCons_zero, envCons_succ, hw2] at hα hβ hne
      obtain ⟨n, hnW, hNot⟩ := h α hα β hβ hne
      obtain ⟨hUMem, hUM, _⟩ := hAppB α hα n hnW
      have hnM := hT TransitiveModel.omega_mem hnW
      refine ⟨n, hnM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW,
        apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
      have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hβM (envCons_mem_M hαM hρ)))
      rw [realize_and, realize_baseTripleF hρ4, realize_not, realize_mem]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, hNot⟩

/-- Formula asserting `HasBasicCellularityAleph1In M (ρ B)`. -/
def hasBasicCellularityF (w1 w2 w B : ℕ) : ZFFormula :=
  .all (.imp
    (.all (.imp (.mem 0 1)
      (.ex (.ex (.and (.mem 1 (w2 + 4)) (.and (.mem 0 (w + 4)) (.isPair 1 0 2)))))))
    (.imp
      (.all (.imp (.mem 0 1) (.all (.imp (.mem 0 2) (.imp (.not (.eq 1 0))
        (.all (.imp (pairMemF 2 0 (B + 4))
          (.all (.imp (pairMemF 2 0 (B + 5)) (disjointF 1 0))))))))))
      (hasInjectionF 0 (w1 + 1))))

private theorem realize_hasBasicCellularityF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w1 w2 w B : ℕ}
    (hw1 : ρ w1 = aleph1In M) (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasBasicCellularityF w1 w2 w B) ρ ↔
      HasBasicCellularityAleph1In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hApp : ∀ {p : ZFSet.{u}}, p ∈ ZFSet.prod (aleph2In M) ZFSet.omega →
      ZFSet.pair p (apply (ρ B) p) ∈ ρ B ∧ apply (ρ B) p ∈ M ∧
      ∀ U, ZFSet.pair p U ∈ ρ B ↔ U = apply (ρ B) p := by
    intro p hp
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 p U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasBasicCellularityF, HasBasicCellularityAleph1In, realize_all]
  refine forall_congr' fun A => forall_congr' fun hAM => ?_
  rw [realize_imp, realize_imp,
    realize_hasInjectionF hT (by simpa using hAM) (by simpa using hρ w1)]
  simp only [envCons_zero, envCons_succ, hw1]
  have hSubIff : Realize M (.all (.imp (.mem 0 1)
      (.ex (.ex (.and (.mem 1 (w2 + 4)) (.and (.mem 0 (w + 4)) (.isPair 1 0 2)))))))
      (envCons A ρ) ↔ A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega := by
    rw [realize_all]; constructor
    · intro h z hz
      have hzM := hT hAM hz
      have h1 := h z hzM; rw [realize_imp, realize_mem, realize_ex] at h1
      obtain ⟨α, hαM, h2⟩ := h1 hz
      obtain ⟨n, hnM, h3⟩ := (realize_ex _ _ _).mp h2
      rw [realize_and, realize_mem, realize_and, realize_mem,
        realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)] at h3
      simp only [envCons_zero, envCons_succ, hw2, hw] at h3
      exact h3.2.2 ▸ ZFSet.pair_mem_prod.mpr ⟨h3.1, h3.2.1⟩
    · intro h z hzM
      rw [realize_imp, realize_mem, realize_ex]; intro hz
      obtain ⟨α, hα2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp (h hz)
      refine ⟨α, hT aleph2In_mem hα2, ?_⟩
      rw [realize_ex]; refine ⟨n, hT TransitiveModel.omega_mem hnw, ?_⟩
      rw [realize_and, realize_mem, realize_and, realize_mem,
        realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw2] using hα2,
        by simpa only [envCons_zero, envCons_succ, hw] using hnw, rfl⟩
  have hDisjIff : A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega →
      (Realize M (.all (.imp (.mem 0 1) (.all (.imp (.mem 0 2) (.imp (.not (.eq 1 0))
        (.all (.imp (pairMemF 2 0 (B + 4))
          (.all (.imp (pairMemF 2 0 (B + 5)) (disjointF 1 0)))))))))) (envCons A ρ) ↔
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply (ρ B) p ∩ apply (ρ B) q = ∅)) := by
    intro hASub
    rw [realize_all]; constructor
    · intro h p hpA q hqA hne
      obtain ⟨hUp, hUpM, _⟩ := hApp (hASub hpA)
      obtain ⟨hVq, hVqM, _⟩ := hApp (hASub hqA)
      have hpM := hT hAM hpA; have hqM := hT hAM hqA
      have h1 := h p hpM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 hpA q hqM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_all] at h2
      have h3 := h2 hqA hne _ hUpM
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hUp) _ hVqM
      have hρ5 := envCons_mem_M hVqM (envCons_mem_M hUpM
        (envCons_mem_M hqM (envCons_mem_M hpM (envCons_mem_M hAM hρ))))
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_disjointF hρ5] at h4
      exact h4 (by simpa only [envCons_zero, envCons_succ] using hVq)
    · intro h p hpM; rw [realize_imp, realize_mem, realize_all]; intro hpA q hqM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_all]
      intro hqA hne U hUM
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_all]
      intro hUT V hVM
      have hρ5 := envCons_mem_M hVM (envCons_mem_M hUM
        (envCons_mem_M hqM (envCons_mem_M hpM (envCons_mem_M hAM hρ))))
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_disjointF hρ5]
      intro hVT
      simp only [envCons_zero, envCons_succ] at hne hUT hVT ⊢
      rw [((hApp (hASub hpA)).2.2 U).mp hUT, ((hApp (hASub hqA)).2.2 V).mp hVT]
      exact h p hpA q hqA hne
  exact ⟨fun h hASub hD => h (hSubIff.mpr hASub) ((hDisjIff hASub).mpr hD),
    fun h hSubR hDR => h (hSubIff.mp hSubR) ((hDisjIff (hSubIff.mp hSubR)).mp hDR)⟩

/-- Formula asserting `HasBasicLindelofAleph1In M (ρ B)`. -/
def hasBasicLindelofF (w1 w2 w B : ℕ) : ZFFormula :=
  .all (.imp (isFunc (w2 + 1) (w + 1) 0)
    (.ex (.and (.subset 0 (w2 + 2))
      (.and (hasInjectionF 0 (w1 + 2))
        (.all (.imp (.mem 0 (w2 + 3))
          (.ex (.and (.mem 0 2)
            (.ex (.and (.mem 0 (w + 5))
              (.and (pairMemF 1 0 4)
                (.ex (.and (baseTripleF 2 1 0 (B + 6)) (.mem 3 0))))))))))))))

private theorem realize_hasBasicLindelofF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w1 w2 w B : ℕ}
    (hw1 : ρ w1 = aleph1In M) (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasBasicLindelofF w1 w2 w B) ρ ↔
      HasBasicLindelofAleph1In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hAppB : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (apply (ρ B) (ZFSet.pair α n)) ∈ ρ B ∧
      apply (ρ B) (ZFSet.pair α n) ∈ M ∧
      ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ ρ B ↔ U = apply (ρ B) (ZFSet.pair α n) := by
    intro α hα n hn
    have hp := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasBasicLindelofF, HasBasicLindelofAleph1In, realize_all]
  constructor
  · intro h f hfFuns
    obtain ⟨hfM, hfFunc⟩ :=
      (TransitiveModel.mem_funsIn (aleph2In_mem (M := M)) TransitiveModel.omega_mem).mp hfFuns
    have h1 := h f hfM
    rw [realize_imp, realize_isFunc hT (by simpa using hρ w2) (by simpa using hρ w)
      (by simpa only [envCons_zero] using hfM), realize_ex] at h1
    obtain ⟨S, hSM, h2⟩ := h1 (by simpa only [envCons_zero, envCons_succ, hw2, hw] using hfFunc)
    rw [realize_and, realize_subset hT (by simpa only [envCons_zero] using hSM), realize_and,
      realize_hasInjectionF hT (by simpa using hSM) (by simpa using hρ w1), realize_all] at h2
    obtain ⟨hSSub, hSInj, hSCov⟩ := h2
    simp only [envCons_zero, envCons_succ, hw1, hw2] at hSSub hSInj
    refine ⟨S, hSM, hSSub, hSInj, fun β hβ2 => ?_⟩
    have hβM := hT aleph2In_mem hβ2
    have h3 := hSCov β hβM; rw [realize_imp, realize_mem, realize_ex] at h3
    obtain ⟨α, hαM, h4⟩ := h3 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ2)
    rw [realize_and, realize_mem, realize_ex] at h4
    obtain ⟨hαS, n, hnM, h5⟩ := h4
    rw [realize_and, realize_mem, realize_and,
      realize_pairMemF (M := M) (by simpa using hfM), realize_ex] at h5
    obtain ⟨hnW, hPair, U, hUM, h6⟩ := h5
    have hρ6 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM
      (envCons_mem_M hβM (envCons_mem_M hSM (envCons_mem_M hfM hρ)))))
    rw [realize_and, realize_baseTripleF hρ6, realize_mem] at h6
    simp only [envCons_zero, envCons_succ, hw] at hnW hPair h6
    have hnEq : n = apply f α := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hPair).symm
    have hUEq : U = apply (ρ B) (ZFSet.pair α n) := ((hAppB α (hSSub hαS) n hnW).2.2 U).mp h6.1
    exact ⟨α, hαS, by rw [← hnEq, ← hUEq]; exact h6.2⟩
  · intro h f hfM
    rw [realize_imp, realize_isFunc hT (by simpa using hρ w2) (by simpa using hρ w)
      (by simpa only [envCons_zero] using hfM), realize_ex]
    intro hfR
    simp only [envCons_zero, envCons_succ, hw2, hw] at hfR
    have hfFuns : f ∈ TransitiveModel.funsIn M (aleph2In M) ZFSet.omega :=
      (TransitiveModel.mem_funsIn aleph2In_mem TransitiveModel.omega_mem).mpr ⟨hfM, hfR⟩
    obtain ⟨S, hSM, hSSub, hSInj, hSCov⟩ := h f hfFuns
    refine ⟨S, hSM, ?_⟩
    rw [realize_and, realize_subset hT (by simpa only [envCons_zero] using hSM), realize_and,
      realize_hasInjectionF hT (by simpa using hSM) (by simpa using hρ w1), realize_all]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw2] using hSSub,
      by simpa only [envCons_zero, envCons_succ, hw1] using hSInj, fun β hβM => ?_⟩
    rw [realize_imp, realize_mem, realize_ex]; intro hβ2
    simp only [envCons_zero, envCons_succ, hw2] at hβ2
    obtain ⟨α, hαS, hβB⟩ := hSCov β hβ2
    have hα2 := hSSub hαS; have hαM := hT aleph2In_mem hα2
    let n := apply f α
    have hnW : n ∈ ZFSet.omega := apply_mem_codomain hfR hα2
    have hnM := hT TransitiveModel.omega_mem hnW
    obtain ⟨hUMem, hUM, _⟩ := hAppB α hα2 n hnW
    refine ⟨α, hαM, ?_⟩
    rw [realize_and, realize_mem, realize_ex]
    refine ⟨hαS, n, hnM, ?_⟩
    rw [realize_and, realize_mem, realize_and,
      realize_pairMemF (M := M) (by simpa only [envCons_succ, envCons_zero] using hfM), realize_ex]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW, by
        simpa only [envCons_zero, envCons_succ] using
          pair_apply_mem (isFunction_of_isFunc hfR) (dom_eq_of_isFunc hfR ▸ hα2),
      apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
    have hρ6 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM
      (envCons_mem_M hβM (envCons_mem_M hSM (envCons_mem_M hfM hρ)))))
    rw [realize_and, realize_baseTripleF hρ6, realize_mem]
    exact ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, hβB⟩

/-- Formula asserting `HasClosedDiscreteAleph2In M (ρ B)`. -/
def hasClosedDiscreteF (w2 w B : ℕ) : ZFFormula :=
  .ex (.and (.subset 0 (w2 + 1))
    (.and (hasInjectionF (w2 + 1) 0)
      (.all (.imp (.mem 0 (w2 + 2))
        (.ex (.and (.mem 0 (w + 3))
          (.ex (.and (baseTripleF 2 1 0 (B + 4))
            (.all (.imp (.mem 0 4) (.imp (.mem 0 1) (.eq 0 3))))))))))))

private theorem realize_hasClosedDiscreteF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w2 w B : ℕ}
    (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasClosedDiscreteF w2 w B) ρ ↔
      HasClosedDiscreteAleph2In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hAppB : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (apply (ρ B) (ZFSet.pair α n)) ∈ ρ B ∧
      apply (ρ B) (ZFSet.pair α n) ∈ M ∧
      ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ ρ B ↔ U = apply (ρ B) (ZFSet.pair α n) := by
    intro α hα n hn
    have hp := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasClosedDiscreteF, HasClosedDiscreteAleph2In, realize_ex]
  refine exists_congr fun E => and_congr_right fun hEM => ?_
  rw [realize_and, realize_subset hT (by simpa only [envCons_zero] using hEM), realize_and,
    realize_hasInjectionF hT (by simpa using hρ w2) (by simpa using hEM), realize_all]
  simp only [envCons_zero, envCons_succ, hw2]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · intro h α hα
    have hαM := hT aleph2In_mem hα
    have h1 := h α hαM; rw [realize_imp, realize_mem, realize_ex] at h1
    obtain ⟨n, hnM, h2⟩ := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα)
    rw [realize_and, realize_mem, realize_ex] at h2
    obtain ⟨hnW, U, hUM, h3⟩ := h2
    have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM (envCons_mem_M hEM hρ)))
    rw [realize_and, realize_baseTripleF hρ4, realize_all] at h3
    simp only [envCons_zero, envCons_succ, hw] at hnW h3
    have hUEq := ((hAppB α hα n hnW).2.2 U).mp h3.1
    refine ⟨n, hnW, fun β hβE hβU => ?_⟩
    have h4 := h3.2 β (hT hEM hβE)
    rw [realize_imp, realize_mem, realize_imp, realize_mem, realize_eq] at h4
    exact h4 hβE (hUEq.symm ▸ hβU)
  · intro h α hαM
    rw [realize_imp, realize_mem, realize_ex]; intro hα
    simp only [envCons_zero, envCons_succ, hw2] at hα
    obtain ⟨n, hnW, hDisc⟩ := h α hα
    obtain ⟨hUMem, hUM, _⟩ := hAppB α hα n hnW
    have hnM := hT TransitiveModel.omega_mem hnW
    refine ⟨n, hnM, ?_⟩
    rw [realize_and, realize_mem, realize_ex]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW,
      apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
    have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM (envCons_mem_M hEM hρ)))
    rw [realize_and, realize_baseTripleF hρ4, realize_all]
    refine ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, fun β _ => ?_⟩
    rw [realize_imp, realize_mem, realize_imp, realize_mem, realize_eq]
    exact fun hβE hβU => hDisc β hβE hβU

/-- Closed first-order sentence asserting `ExistsSmallLindelofBaseIn M`: there exists a
first-countable clopen base on `ω₂` with cellularity `≤ ℵ₁` and Lindelöf degree `≤ ℵ₁`. -/
def existsSmallLindelofBaseSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isFirstCountableBaseF 1 3 0)
          (.and (hasBasicCellularityF 2 1 3 0)
            (hasBasicLindelofF 2 1 3 0)))))))))

/-- Closed first-order sentence asserting `ExistsClosedDiscreteBaseIn M`: there exists a
first-countable clopen base on `ω₂` with cellularity `≤ ℵ₁` and a closed discrete subset of size
`ℵ₂`. -/
def existsClosedDiscreteBaseSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isFirstCountableBaseF 1 3 0)
          (.and (hasBasicCellularityF 2 1 3 0)
            (hasClosedDiscreteF 1 3 0)))))))))

theorem isSentence_existsSmallLindelofBaseSentence : existsSmallLindelofBaseSentence.IsSentence :=
  rfl

theorem isSentence_existsClosedDiscreteBaseSentence : existsClosedDiscreteBaseSentence.IsSentence :=
  rfl

theorem satisfies_existsSmallLindelofBaseSentence_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Satisfies M existsSmallLindelofBaseSentence ↔ ExistsSmallLindelofBaseIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  rw [Satisfies, existsSmallLindelofBaseSentence, ExistsSmallLindelofBaseIn, realize_ex]
  constructor
  · rintro ⟨w, hwM, h1'⟩
    rw [realize_and, realize_isOmega_iff hT hwM, realize_ex] at h1'
    obtain ⟨hwO, w1, hw1M, h2'⟩ := h1'
    rw [realize_and, realize_isCardSuccF_omega (by simpa using hwO) hw1M, realize_ex] at h2'
    obtain ⟨hw1A, w2, hw2M, h3'⟩ := h2'
    rw [realize_and, realize_isCardSuccF_aleph1 (by simpa using hw1A) hw2M, realize_ex] at h3'
    obtain ⟨hw2Eq, B, hBM, h4'⟩ := h3'
    let ρ := envCons B (envCons w2 (envCons w1 (envCons w (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M hw2M (envCons_mem_M hw1M
      (envCons_mem_M hwM (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := by simpa [ρ] using hw1A
    have hρ2 : ρ 1 = aleph2In M := by simpa [ρ] using hw2Eq
    have hρw : ρ 3 = ZFSet.omega := by simpa [ρ] using hwO
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw] at h4'
    obtain ⟨hB, hCell, hLind⟩ := h4'
    rw [realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB.1] at hCell
    rw [realize_hasBasicLindelofF hρ hρ1 hρ2 hρw hB.1] at hLind
    exact ⟨B, hBM, hB, hCell, hLind⟩
  · rintro ⟨B, hBM, hB, hC, hL⟩
    refine ⟨ZFSet.omega, hW, ?_⟩
    rw [realize_and, realize_isOmega_iff hT hW, realize_ex]
    refine ⟨rfl, aleph1In M, h1, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl h1, realize_ex]
    refine ⟨rfl, aleph2In M, h2, ?_⟩
    rw [realize_and, realize_isCardSuccF_aleph1 rfl h2, realize_ex]
    refine ⟨rfl, B, hBM, ?_⟩
    let ρ := envCons B (envCons (aleph2In M) (envCons (aleph1In M)
      (envCons ZFSet.omega (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M h2 (envCons_mem_M h1
      (envCons_mem_M hW (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := rfl
    have hρ2 : ρ 1 = aleph2In M := rfl
    have hρw : ρ 3 = ZFSet.omega := rfl
    have hB0 : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
        (TransitiveModel.powersetIn M (aleph2In M)) (ρ 0) := hB.1
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw (B := 0),
      realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB0,
      realize_hasBasicLindelofF hρ hρ1 hρ2 hρw hB0]
    exact ⟨hB, hC, hL⟩

theorem satisfies_existsClosedDiscreteBaseSentence_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Satisfies M existsClosedDiscreteBaseSentence ↔ ExistsClosedDiscreteBaseIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  rw [Satisfies, existsClosedDiscreteBaseSentence, ExistsClosedDiscreteBaseIn, realize_ex]
  constructor
  · rintro ⟨w, hwM, h1'⟩
    rw [realize_and, realize_isOmega_iff hT hwM, realize_ex] at h1'
    obtain ⟨hwO, w1, hw1M, h2'⟩ := h1'
    rw [realize_and, realize_isCardSuccF_omega (by simpa using hwO) hw1M, realize_ex] at h2'
    obtain ⟨hw1A, w2, hw2M, h3'⟩ := h2'
    rw [realize_and, realize_isCardSuccF_aleph1 (by simpa using hw1A) hw2M, realize_ex] at h3'
    obtain ⟨hw2Eq, B, hBM, h4'⟩ := h3'
    let ρ := envCons B (envCons w2 (envCons w1 (envCons w (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M hw2M (envCons_mem_M hw1M
      (envCons_mem_M hwM (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := by simpa [ρ] using hw1A
    have hρ2 : ρ 1 = aleph2In M := by simpa [ρ] using hw2Eq
    have hρw : ρ 3 = ZFSet.omega := by simpa [ρ] using hwO
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw] at h4'
    obtain ⟨hB, hCell, hDisc⟩ := h4'
    rw [realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB.1] at hCell
    rw [realize_hasClosedDiscreteF hρ hρ2 hρw hB.1] at hDisc
    exact ⟨B, hBM, hB, hCell, hDisc⟩
  · rintro ⟨B, hBM, hB, hC, hD⟩
    refine ⟨ZFSet.omega, hW, ?_⟩
    rw [realize_and, realize_isOmega_iff hT hW, realize_ex]
    refine ⟨rfl, aleph1In M, h1, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl h1, realize_ex]
    refine ⟨rfl, aleph2In M, h2, ?_⟩
    rw [realize_and, realize_isCardSuccF_aleph1 rfl h2, realize_ex]
    refine ⟨rfl, B, hBM, ?_⟩
    let ρ := envCons B (envCons (aleph2In M) (envCons (aleph1In M)
      (envCons ZFSet.omega (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M h2 (envCons_mem_M h1
      (envCons_mem_M hW (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := rfl
    have hρ2 : ρ 1 = aleph2In M := rfl
    have hρw : ρ 3 = ZFSet.omega := rfl
    have hB0 : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
        (TransitiveModel.powersetIn M (aleph2In M)) (ρ 0) := hB.1
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw (B := 0),
      realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB0,
      realize_hasClosedDiscreteF hρ hρ2 hρw hB0]
    exact ⟨hB, hC, hD⟩

end InternalPredicates

end TopologyByExample.Forcing
