/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arity
public import TopologyByExample.Forcing.Capture.Frame.Base.Generated

/-!
# Measurability of ultrafilter limits

A chain makes measurable decisions on each prescribed arity. The generated
ultrafilter must give those same answers. Since taking a limit is definable
with the ultrafilter as parameter, the answers combine to a single test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b U e d : ZFSet.{u}} [TransitiveModel V]

/-- The ultrafilter takes measurable predicates to measurable predicates. -/
def Measurable (S B U : ZFSet.{u}) : Prop :=
  ∀ E, Binary S B E → Unary S B fun z ↦ Large U (E z)

/-- A code makes decisions on the parameters in the given test. -/
def Answers (S B d e g : ZFSet.{u}) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∃ v ∈ B, ∀ u ∈ d, Requires S g (fun l ↦ row e u l ↔ u ∈ v) Y

/-- A simultaneous decision is possible on any test of bounded arity. -/
theorem answers_dense (F : Frame V S X B) (hP : Positive S B P Y) (he : e ∈ B)
    (m : ℕ) (hd : ∀ u ∈ d, u ∈ S ∧ F.Arity m u) (hg : Scheme S B P (row g)) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ Stronger S b g Y ∧ Answers S B d e b Y := by
  obtain ⟨v, Δ, hv, hΔ, hh, hdec⟩ := hg.decide F hP (binary_row F.alg he) m
  obtain ⟨hb, hb', -⟩ := hΔ.code F.alg hP
  refine ⟨_, hΔ.test.test, hb, hb'.trans hh, _, hv.test, ?_⟩
  intro u hu
  obtain ⟨hu', hm⟩ := hd u hu
  obtain ⟨w, hw, hw'⟩ := (hb'.trans hdec) u hu'
  exact ⟨_, hw, fun l hl ha ↦ (hw' l hl ha hm).trans
    (ZFSet.mem_sep.trans (and_iff_right hu')).symm⟩

/-- All finite arities have been handled on the chain. -/
def Deciding (F : Frame V S X B) (C : ZFSet.{u}) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ e ∈ B, ∀ m, ∃ g ∈ C, Answers S B (ZFSet.sep (F.Arity m) S) e g Y

namespace Chain

variable {F : Frame V S X B}

omit [TransitiveModel V] in
/-- The arity-zero decisions cover all tests on the letters. -/
theorem dichotomy_test (hY : Y ⊆ S) (hd : Deciding F C Y) (ha : A ∈ B) :
    Along S C (fun l ↦ l ∈ A) Y ∨ Along S C (fun l ↦ l ∉ A) Y := by
  have ht : Binary S B (fun _ l ↦ l ∈ A) := Read.pred F.alg ha (.var 1)
  obtain ⟨g, hg, v, -, hh⟩ := hd _ ht.test 0
  have hm : F.Arity 0 ∅ := (F.arity_iff F.alg.empty _).mpr (by simp [F.supp_empty])
  obtain ⟨u, hu, hu'⟩ := hh _ (ZFSet.mem_sep.mpr ⟨F.alg.empty, hm⟩)
  have he (l) (hl : l ∈ Y) (hr : row g u l) : l ∈ A ↔ ∅ ∈ v :=
    (row_code (Γ := fun _ l ↦ l ∈ A) F.alg.toDomain F.alg.empty (hY hl)).symm.trans
      (hu' l hl hr)
  by_cases h : ∅ ∈ v
  · exact .inl ⟨g, hg, u, hu, fun l hl hr ↦ (he l hl hr).mpr h⟩
  · exact .inr ⟨g, hg, u, hu, fun l hl hr hx ↦ h ((he l hl hr).mp hx)⟩

/-- For a countable alphabet these include every internal subset. -/
theorem dichotomy (hs : Stored V S B) (hd : Deciding F C) (A) (ha : A ∈ powersetIn V ZFSet.omega) :
    Along S C (fun l ↦ l ∈ A) ∨ Along S C (fun l ↦ l ∉ A) := by
  obtain ⟨ha, haω⟩ := (mem_powersetIn omega_mem).mp ha
  exact dichotomy_test F.alg.nat hd (hs.real F.alg ha haω)

/-- The limit of any coded binary test is itself a test. -/
theorem limit_row (hs : Stored V S B) (hc : C ∈ V) (hd : Deciding F C Y)
    (h : Chain S B P C Y) (hP : Positive S B P Y) (he : e ∈ B) :
    Test S B fun u ↦ Large (generated V S C Y) (row e u) := by
  have hY := trans hs.tests hP.letters
  have hU := generated_mem hs.domain hc hY
  have heV := trans hs.tests he
  refine F.all_arity hs (by unfold Large row; zfdef) fun m ↦ ?_
  obtain ⟨g, hg, v, hv, hh⟩ := hd e he m
  have ht : Unary S B (fun z ↦ F.Arity m z ∧ z ∈ v) :=
    Read.and F.alg (F.arity_test m) (Read.pred F.alg hv (.var 0))
  refine ht.test.of_iff fun z hz ↦ and_congr_right fun hm ↦ ?_
  have ha := (large_iff (R := fun l ↦ row e z l ↔ z ∈ v) hs.domain hc hY).mpr
    ⟨g, hg, hh z (ZFSet.mem_sep.mpr ⟨hz, hm⟩)⟩
  obtain ⟨A, ha, he⟩ := ha
  constructor
  · exact fun h ↦ ⟨A, ha, fun l hl ↦ (he l hl).mpr h⟩
  · rintro ⟨D, hd, hh⟩
    obtain ⟨l, _, hla, hld, -⟩ := h.triple hP (mem_generated.mp ha).2
      (mem_generated.mp hd).2 (mem_generated.mp hd).2
    exact (he l hla).mp (hh l hld)

/-- The generated ultrafilter preserves measurability of tests. -/
theorem measurable (hs : Stored V S B) (hc : C ∈ V) (hd : Deciding F C Y)
    (h : Chain S B P C Y) (hP : Positive S B P Y) : Measurable S B (generated V S C Y) := by
  intro E he
  have ht : Test S B (fun u ↦ Large (generated V S C Y) (row (code S E) u)) :=
    limit_row hs hc hd h hP he.test
  refine Test.unary (ht.of_iff ?_) F.alg
  intro u hu'
  have hY := trans hs.tests hP.letters
  have heq {A l} (ha : A ∈ generated V S C Y) (hl : l ∈ A) : row (code S E) u l ↔ E u l :=
    row_code F.alg.toDomain hu' (F.alg.sub hP.letters
      (((mem_powersetIn hY).mp (mem_generated.mp ha).1).2 hl))
  exact ⟨fun ⟨_, ha, h⟩ ↦ ⟨_, ha, fun _ hl ↦ (heq ha hl).mp (h _ hl)⟩,
    fun ⟨_, ha, h⟩ ↦ ⟨_, ha, fun _ hl ↦ (heq ha hl).mpr (h _ hl)⟩⟩

end Chain

end Trace

end TopologyByExample.Forcing.Capture
