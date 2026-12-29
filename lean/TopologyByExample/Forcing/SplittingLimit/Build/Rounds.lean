/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Batches

/-!
# Scheduling all new blocks at one stage

Activate a countable family in a single recursion. The index of a block controls the
finite lists of earlier records and cylinders. The ordering of the pairs is independent
of these lists and is only used for determining the finite history.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- Input and enumerations for a simultaneous activation. -/
structure Plan (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The current level. -/
  a : ZFSet.{u}
  /-- The compact space at this level. -/
  K : ZFSet.{u}
  /-- The family of active records. -/
  R : ZFSet.{u}
  /-- Targets for the simultaneous activation. -/
  T : ZFSet.{u}
  /-- An enumeration by distinct natural numbers of target and block pairs. -/
  e : ZFSet.{u}
  /-- Natural number indices for the active records. -/
  g : ZFSet.{u}
  /-- Natural number indices for the basic cylinders. -/
  l : ZFSet.{u}
  am : a ∈ V
  ac : IsCountableIn V a
  km : K ∈ V
  tm : T ∈ V
  tc : IsCountableIn V T
  em : e ∈ V
  gm : g ∈ V
  lm : l ∈ V
  ie : IsInjection (ZFSet.prod T ZFSet.omega) ZFSet.omega e
  ig : IsInjection R ZFSet.omega g
  il : IsInjection (basic V a) ZFSet.omega l
  act : Active V a K R
  target : ∀ t ∈ T, Target a t
  stock : ∀ t ∈ T, Stock V a K R t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t u n m i f A E : ZFSet.{u}}

private theorem definable_apart : Definable3 V Apart := by
  unfold Apart sourceOf
  zfdef

private theorem definable_near : Definable3 V (Near V) := by
  unfold Near
  zfdef

private theorem definable_used : Definable3 V Used := by
  unfold Used
  zfdef

private theorem defPred_spare {t A F n d : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm V t) (ha : DefTerm V A) (hf : DefTerm V F) (hn : DefTerm V n)
    (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ Spare V (t ρ) (A ρ) (F ρ) (n ρ) (d ρ) := by
  let h := defTerm_low (DefTerm.var (V := V) 0)
  let hc := DefTerm.prod (hn.lift 2) (.prod (hn.lift 2) (hn.lift 2))
  exact .ball' hf (.imp (.subset' h (defTerm_low ht.shift)) (.imp
    (.eq' (.inter (defTerm_centre ht.shift) h) (defTerm_centre (.var 0)))
    (.ball' (.const omega_mem) (.imp
      (.or (.not (definable_hasInjectionIn.app hc (.var 0)))
        (definable_used.app (ha.lift 2) (.var 1) (.var 0)))
      (.not (.mem' (.inter (hd.lift 2) h.shift) (defTerm_block (.var 1) (.var 0))))))))

private theorem defPred_fits {t A F C n d : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm V t) (ha : DefTerm V A) (hf : DefTerm V F) (hc : DefTerm V C)
    (hn : DefTerm V n) (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ Fits V (t ρ) (A ρ) (F ρ) (C ρ) (n ρ) (d ρ) :=
  .and (.not (.eq' hd (defTerm_centre ht))) (.and (free_definable.app ht hf hd)
    (.and (definable_apart.app ht ha hd)
      (.and (defPred_spare ht ha hf hn hd) (definable_near.app ht hc hd))))

namespace Plan

variable (B : Plan V)

/-- The time devoted to a task. -/
def time (t n : ZFSet.{u}) := apply B.e (ZFSet.pair t n)

/-- The block chosen at a task. -/
def read (f t n : ZFSet.{u}) := entry B.e f (ZFSet.pair t n)

/-- The condition on a single choice. -/
def Round (t n A E : ZFSet.{u}) : Prop :=
  Batch V B.K t A (window B.R B.g n) (window (basic V B.a) B.l n) n E

/-- A choice table serving every task and respecting the earlier choices. -/
def Run (f : ZFSet.{u}) : Prop :=
  f ∈ V ∧ ∀ t ∈ B.T, ∀ n ∈ ZFSet.omega, ∃ A, B.Round t n A (B.read f t n) ∧
    ∀ u ∈ B.T, ∀ m ∈ ZFSet.omega, B.time u m ∈ B.time t n →
      ZFSet.pair (ZFSet.pair u m) (B.read f u m) ∈ A

theorem time_omega (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) : B.time t n ∈ ZFSet.omega :=
  apply_mem_codomain B.ie.1 (ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩)

theorem time_eq (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega)
    (hu : u ∈ B.T) (hm : m ∈ ZFSet.omega) (he : B.time t n = B.time u m) : t = u ∧ n = m :=
  ZFSet.pair_inj.mp (index_inj B.ie (ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hu, hm⟩) he)

private theorem definable_round : Definable3 V fun i A E ↦ B.Round (fst i) (snd i) A E := by
  let ht := defTerm_fst (DefTerm.var (V := V) 0)
  let hn := defTerm_snd (DefTerm.var (V := V) 0)
  let hf := defTerm_window (DefTerm.const B.act.mem) (.const B.gm) hn
  let hc := defTerm_window (DefTerm.const (basic_mem B.am)) (.const B.lm) hn
  let hk := DefTerm.const B.km
  let he := DefTerm.var (V := V) 2
  let hq := DefTerm.prod hn (.prod hn hn)
  exact .and (.mem' he (defTerm_fin (.powersetIn (defTerm_low ht))))
    (.and (definable_hasInjectionIn.app he hq)
      (.and (.bex' (defTerm_block ht hn) (.subset' he.shift (.var 0)))
        (.and (.ball' he (defPred_fits ht.shift (.var 2) hf.shift hc.shift hn.shift (.var 0)))
          (.ball' hc (.imp (defPred_meets hk.shift (defTerm_high ht.shift)
            (defTerm_pin ht.shift) (.var 0))
            (defPred_many hn.shift hn.shift (.sep he.shift
              (defPred_inside hk (defTerm_low (ht.lift 2)) (.var 0) (.var 1)))))))))

theorem exists_run : ∃ f, B.Run f := by
  let I := ZFSet.prod B.T ZFSet.omega
  have h : ∀ i ∈ I, ∀ A, History I (pool V B.a) A →
      ∃ E ∈ pool V B.a, B.Round (fst i) (snd i) A E := by
    intro i hi A hA
    obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
    rw [fst_pair, snd_pair]
    exact batch_exists B.am B.ac B.km B.act (trans B.tm ht) (B.target _ ht) hn hA
      (mem_finSubsetsIn_of_finite B.act.mem (window_finite B.ig hn)
        (fun _ h ↦ (mem_window.mp h).1))
      (mem_finSubsetsIn_of_finite (basic_mem B.am) (window_finite B.il hn)
        (fun _ h ↦ (mem_window.mp h).1))
      (window_num B.il hn) (B.stock _ ht)
  obtain ⟨f, hf, hr⟩ := choose_with_history (prod_mem B.tm omega_mem) (pool_mem B.am)
    (empty_mem_finSubsetsIn (powersetIn_mem B.am)) B.em B.ie B.definable_round h
  refine ⟨f, hf, fun t ht n hn ↦ ?_⟩
  obtain ⟨A, -, hh, he⟩ := hr _ (ZFSet.pair_mem_prod.mpr ⟨ht, hn⟩)
  rw [fst_pair, snd_pair] at hh
  exact ⟨A, hh, fun _ hu _ hm ↦ he _ (ZFSet.pair_mem_prod.mpr ⟨hu, hm⟩)⟩

end Plan

end TopologyByExample.Forcing.SplittingLimit.Build
