/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Signs.Small.Arith
public import TopologyByExample.Forcing.Capture.Signs.Small.TokenProjections

/-!
# Uniform formulas for numerical tests

At a fixed parameter a formula has just two inputs, the oracle and
the finite argument. It can be evaluated in any extension on an oracle
given by a function graph, using a ground token for the fixed tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open Language CaptureFrame TreePoset CaptureFormula

/-- A uniform formula with one token, an oracle graph and an argument. -/
def Routine (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  Uniform.{u} fun _ _ ρ ↦ R (ρ 0) (ρ 1) (ρ 2)

theorem Routine.use {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (h : Routine R)
    {s t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : CaptureFormula.Term s) (ht : CaptureFormula.Term t) (hr : CaptureFormula.Term r) :
    Uniform fun V _ ρ ↦ R (s V ρ) (t V ρ) (r V ρ) :=
  app₃ (R := fun _ _ ↦ R) h hs ht hr

variable {O : ZFSet.{u} → Oracle.{u}} {m : Language.{u}} {R : Predicate.{u}} {t : ZFSet.{u}}

/-- A numerical formula compiled at a parameter. -/
def Realizes (V : Set ZFSet.{u}) (m : Language.{u}) (O : ZFSet.{u} → Oracle.{u})
    (R : Predicate.{u}) (t : ZFSet.{u}) :=
  ∃ (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop), Routine P ∧
    ∃ k ∈ V, ∀ g, m.Total (O g) → ∀ x ∈ m.objects, P k g x ↔ R t (O g) x

theorem uniform_formula (hs : Stored V m.space m.tests) (ht : t ∈ m.space)
    (ho : Routine (fun z x y ↦ O z x = y))
    (h : m.Formula R) : Realizes V m O R t := by
  have hH := trans hs.tests m.known
  induction h with
  | seed hp =>
    rename_i P
    have hb : Unary m.space m.tests (P t) := hp.app (.const ht) (.var 0)
    exact ⟨fun k _ x ↦ x ∈ k, by unfold Routine; uform, _, trans hs.tests hb.test,
      fun _ _ _ hx ↦ ZFSet.mem_sep.trans (and_iff_right (m.sub hx))⟩
  | lookup =>
    exact ⟨fun _ g x ↦ O g (unpack x).1 = (unpack x).2,
      by
        unfold Routine
        exact ho.use (.var 1) (left (.var 2)) (right (.var 2)), _, empty_mem V,
      fun _ _ _ _ ↦ Iff.rfl⟩
  | neg _ ih =>
    obtain ⟨P, hp, k, hk, he⟩ := ih
    exact ⟨fun k g x ↦ ¬ P k g x, hp.not, _, hk, fun g hg x hx ↦ not_congr (he g hg x hx)⟩
  | conj _ _ ih ik =>
    obtain ⟨P, hp, k, hk, he⟩ := ih
    obtain ⟨Q, hq, l, hl, hf⟩ := ik
    refine ⟨fun k g x ↦ P (unpack k).1 g x ∧ Q (unpack k).2 g x, ?_,
      _, pair_mem hk hl, fun g hg x hx ↦ ?_⟩
    · unfold Routine
      uform [hp.use, hq.use, left, right]
    simp only [unpack_pair]
    exact and_congr (he g hg x hx) (hf g hg x hx)
  | ex _ ih =>
    obtain ⟨P, hp, k, hk, he⟩ := ih
    refine ⟨fun k g x ↦ ∃ y ∈ (unpack k).1, P (unpack k).2 g (ZFSet.pair x y), ?_,
      _, pair_mem hH hk, fun g hg x hx ↦ ?_⟩
    · unfold Routine
      uform [hp.use, left, right]
    simp only [unpack_pair]
    exact exists_congr fun y ↦ and_congr_right fun hy ↦ he _ hg _ (m.domain.pair hx hy)
  | @pull P f _ hf ih =>
    obtain ⟨Q, hq, k, hk, he⟩ := ih
    have hdef := expr_internal hH hf
    have hd : Definable2 V fun x y ↦ y = f x := by zfdef [hdef.defn, hdef.mem]
    obtain ⟨p, hp, -, h⟩ := exists_selector_of_definable hH hH hd fun x hx ↦
      ⟨_, hf.mem m.domain hx, rfl⟩
    refine ⟨fun k g x ↦ Q (unpack k).1 g (apply (unpack k).2 x), ?_,
      _, pair_mem hk hp, fun g hg x hx ↦ ?_⟩
    · unfold Routine
      uform [hq.use, left, right, CaptureFormula.Term.value]
    simp only [unpack_pair, h x hx]
    exact he _ hg _ (hf.mem m.domain hx)
  | of_iff _ h ih =>
    obtain ⟨P, hp, k, hk, he⟩ := ih
    exact ⟨P, hp, k, hk, fun g hg x hx ↦ (he _ hg _ hx).trans (h _ ht _ hg _ hx)⟩

theorem uniform_arith {α : Type*} [Codec m α] {R : ZFSet.{u} → Oracle.{u} → α → Prop}
    (hs : Stored V m.space m.tests) (ho : Routine (fun z x y ↦ O z x = y))
    (h : m.Arith R) :
    ∃ P, Routine P ∧ ∃ k ∈ V, ∀ g, m.Total (O g) → ∀ x,
      P k g (m.write x) ↔ R ∅ (O g) x := by
  obtain ⟨Q, hq, hr⟩ := h
  obtain ⟨P, hp, k, hk, he⟩ := uniform_formula hs m.alg.empty ho hq
  exact ⟨P, hp, k, hk, fun g hg x ↦ (he _ hg _ (m.written x)).trans
    (hr _ m.alg.empty _ hg x)⟩

end Program

end TopologyByExample.Forcing.CaptureSmall
