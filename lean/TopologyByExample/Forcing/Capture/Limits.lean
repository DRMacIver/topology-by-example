/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Arity
public import TopologyByExample.Forcing.Capture.Generated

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

variable {S B A x y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b U e d : ZFSet.{u}} [TransitiveModel V]

/-- The ultrafilter takes measurable predicates to measurable predicates. -/
def Measurable (S B U : ZFSet.{u}) : Prop :=
  ∀ E, Binary S B E → Unary S B fun z ↦ Large U (E z)

/-- A code makes decisions on the parameters in the given test. -/
def Answers (S B d e g : ZFSet.{u}) : Prop :=
  ∃ v ∈ B, ∀ u ∈ d, Requires S g fun l ↦ row e u l ↔ u ∈ v

/-- A simultaneous decision is possible on any test of bounded arity. -/
theorem answers_dense (F : Frame V S X B) (hP : Positive S B P) (he : e ∈ B)
    (m : ℕ) (hd : ∀ u ∈ d, u ∈ S ∧ F.Arity m u) (hg : Scheme S B P (row g)) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ Stronger S b g ∧ Answers S B d e b := by
  obtain ⟨v, Δ, hv, hΔ, hh, hdec⟩ := hg.decide F hP (binary_row F.alg he) m
  obtain ⟨hb, hb', -⟩ := hΔ.code F.alg hP
  refine ⟨_, hΔ.test.test, hb, hb'.trans hh, _, hv.test, ?_⟩
  intro u hu
  obtain ⟨hu', hm⟩ := hd u hu
  obtain ⟨w, hw, hw'⟩ := (hb'.trans hdec) u hu'
  exact ⟨_, hw, fun l hl ha ↦ (hw' l hl ha hm).trans
    (ZFSet.mem_sep.trans (and_iff_right hu')).symm⟩

/-- All finite arities have been handled on the chain. -/
def Deciding (F : Frame V S X B) (C : ZFSet.{u}) : Prop :=
  ∀ e ∈ B, ∀ m, ∃ g ∈ C, Answers S B (ZFSet.sep (F.Arity m) S) e g

namespace Chain

variable {F : Frame V S X B}

/-- The arity-zero decisions cover arbitrary internal subsets of ω. -/
theorem dichotomy (hs : Stored V S B) (hd : Deciding F C) (A) (ha : A ∈ powersetIn V ZFSet.omega) :
    Along S C (fun l ↦ l ∈ A) ∨ Along S C (fun l ↦ l ∉ A) := by
  obtain ⟨ha, haω⟩ := (mem_powersetIn omega_mem).mp ha
  have ht : Binary S B (fun _ l ↦ l ∈ A) := Read.pred F.alg (hs.real F.alg ha haω) (.var 1)
  obtain ⟨g, hg, v, -, hh⟩ := hd _ ht.test 0
  have hm : F.Arity 0 ∅ := (F.arity_iff F.alg.empty _).mpr (by simp [F.supp_empty])
  obtain ⟨u, hu, hu'⟩ := hh _ (ZFSet.mem_sep.mpr ⟨F.alg.empty, hm⟩)
  have he (l) (hl : l ∈ ZFSet.omega) (hr : row g u l) : l ∈ A ↔ ∅ ∈ v :=
    (row_code (Γ := fun _ l ↦ l ∈ A) F.alg.toDomain F.alg.empty (F.alg.nat hl)).symm.trans
      (hu' l hl hr)
  by_cases h : ∅ ∈ v
  · exact .inl ⟨g, hg, u, hu, fun l hl hr ↦ (he l hl hr).mpr h⟩
  · exact .inr ⟨g, hg, u, hu, fun l hl hr hx ↦ h ((he l hl hr).mp hx)⟩

/-- The limit of any coded binary test is itself a test. -/
theorem limit_row (hs : Stored V S B) (hc : C ∈ V) (hd : Deciding F C)
    (hu : Narrow.IsUltra V (generated V S C)) (he : e ∈ B) :
    Test S B fun u ↦ Large (generated V S C) (row e u) := by
  have hU := generated_mem hs.domain hc
  have heV := trans hs.tests he
  refine F.all_arity hs (by unfold Large row; zfdef) fun m ↦ ?_
  obtain ⟨g, hg, v, hv, hh⟩ := hd e he m
  have ht : Unary S B (fun z ↦ F.Arity m z ∧ z ∈ v) :=
    Read.and F.alg (F.arity_test m) (Read.pred F.alg hv (.var 0))
  refine ht.test.of_iff fun z hz ↦ and_congr_right fun hm ↦ ?_
  have ha := (large_iff (R := fun l ↦ row e z l ↔ z ∈ v) hs.domain hc).mpr
    ⟨g, hg, hh z (ZFSet.mem_sep.mpr ⟨hz, hm⟩)⟩
  obtain ⟨A, ha, he⟩ := ha
  constructor
  · exact fun h ↦ ⟨A, ha, fun l hl ↦ (he l hl).mpr h⟩
  · rintro ⟨D, hd, hh⟩
    obtain ⟨l, _, _, hl⟩ := hu.unbounded _ (hu.inter _ ha _ hd) _ ZFSet.omega_zero
    obtain ⟨hla, hld⟩ := ZFSet.mem_inter.mp hl
    exact (he l hla).mp (hh l hld)

/-- The generated ultrafilter preserves measurability of tests. -/
theorem measurable (hs : Stored V S B) (hc : C ∈ V) (hd : Deciding F C)
    (hu : Narrow.IsUltra V (generated V S C)) : Measurable S B (generated V S C) := by
  intro E he
  have h : Test S B (fun u ↦ Large (generated V S C) (row (code S E) u)) :=
    limit_row hs hc hd hu he.test
  refine Test.unary (h.of_iff ?_) F.alg
  intro u hu'
  have heq {A l} (ha : A ∈ generated V S C) (hl : l ∈ A) :
      row (code S E) u l ↔ E u l :=
    row_code F.alg.toDomain hu' (F.alg.nat (((mem_powersetIn omega_mem).mp (hu.sub ha)).2 hl))
  exact ⟨fun ⟨_, ha, h⟩ ↦ ⟨_, ha, fun _ hl ↦ (heq ha hl).mp (h _ hl)⟩,
    fun ⟨_, ha, h⟩ ↦ ⟨_, ha, fun _ hl ↦ (heq ha hl).mpr (h _ hl)⟩⟩

end Chain

end Trace

end TopologyByExample.Forcing.Capture
