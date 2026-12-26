/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion
public import TopologyByExample.Forcing.Capture.Steps.Fan.Basic

/-!
# The ultrafilter from a deciding chain

A subset of the alphabet belongs to the generated family if it contains
a single request from the chain. For a countable alphabet, decisions of
arbitrary subsets turn the finite intersection property into closure
under intersections.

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
variable {C g b U D : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

/-- A property holds on a member of the filter. -/
def Large (U : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ a ∈ U, ∀ l ∈ a, R l

/-- The initial requests ensure freeness. -/
def Escapes (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ u ∈ S, ∀ l ∈ ZFSet.omega, Γ u l → n ∈ l

/-- Some request from the chain implies the given predicate. -/
def Along (S C : ZFSet.{u}) (R : ZFSet.{u} → Prop) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∃ g ∈ C, Requires S g R Y

/-- We may weaken the property being required. -/
theorem Along.mono (h : Along S C R Y) (he : ∀ l ∈ Y, R l → T l) : Along S C T Y := by
  obtain ⟨g, hg, u, hu, hh⟩ := h
  exact ⟨g, hg, u, hu, fun l hl ha ↦ he l hl (hh l hl ha)⟩

namespace Chain

/-- The set of letters satisfying a request is positive. -/
theorem positive (h : Chain S B P C Y) (hP : Positive S B P Y) (hr : Along S C R Y) : P R := by
  obtain ⟨g, hg, u, hu, hh⟩ := hr
  exact hP.mono ((h.valid g hg).joint _ (Small.empty.insert hu))
    fun l hl he ↦ hh l hl (he _ (ZFSet.mem_insert _ _))

/-- Every three requests have a common letter. -/
theorem triple (h : Chain S B P C Y) (hP : Positive S B P Y)
    (ha : Along S C (fun l ↦ l ∈ A) Y) (hb : Along S C (fun l ↦ l ∈ b) Y)
    (hd : Along S C (fun l ↦ l ∈ D) Y) : ∃ l ∈ Y, l ∈ A ∧ l ∈ b ∧ l ∈ D := by
  have hf : ({A, b, D} : Set ZFSet.{u}).Finite := by simp
  obtain ⟨g, hg, hu⟩ := h.common (E := fun a l ↦ l ∈ a) hf (by
    rintro _ (rfl | rfl | rfl)
    · exact ha
    · exact hb
    · exact hd)
  obtain ⟨x, hx, hx'⟩ := hu A (by simp)
  obtain ⟨y, hy, hy'⟩ := hu b (by simp)
  obtain ⟨z, hz, hz'⟩ := hu D (by simp)
  obtain ⟨l, hl, he⟩ := hP.witness ((h.valid g hg).joint _
    (((Small.empty.insert hx).insert hy).insert hz))
  exact ⟨l, hl, hx' l hl (he x (by simp)), hy' l hl (he y (by simp)), hz' l hl (he z (by simp))⟩

variable [TransitiveModel V]

/-- The internal family of supersets of requests. -/
def generated (V : Set ZFSet.{u}) [TransitiveModel V] (S C : ZFSet.{u})
    (Y : ZFSet.{u} := ZFSet.omega) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ Along S C (fun l ↦ l ∈ a) Y) (powersetIn V Y)

/-- Membership in the generated family. -/
theorem mem_generated :
    A ∈ generated V S C Y ↔ A ∈ powersetIn V Y ∧ Along S C (fun l ↦ l ∈ A) Y :=
  ZFSet.mem_sep

/-- The generated family belongs to the model. -/
theorem generated_mem (hs : S ∈ V) (hc : C ∈ V) (hY : Y ∈ V) : generated V S C Y ∈ V :=
  sep_mem_of_definable (by unfold Along Requires row; zfdef) (powersetIn_mem hY)

/-- The predicates holding on a filter set are exactly those following from requests. -/
theorem large_iff (hs : S ∈ V) (hc : C ∈ V) (hY : Y ∈ V) :
    Large (generated V S C Y) R ↔ Along S C R Y := by
  constructor
  · rintro ⟨a, ha, he⟩
    exact (mem_generated.mp ha).2.mono fun l _ hl ↦ he l hl
  · rintro ⟨g, hg, u, hu, hh⟩
    have hgV := trans hc hg
    have huV := trans hs hu
    have ha : ZFSet.sep (row g u) Y ∈ V :=
      sep_mem_of_definable (by unfold row; zfdef) hY
    exact ⟨_, mem_generated.mpr ⟨(mem_powersetIn hY).mpr ⟨ha, ZFSet.sep_subset⟩, g, hg, u, hu,
      fun _ hl he ↦ ZFSet.mem_sep.mpr ⟨hl, he⟩⟩, fun _ hl ↦
        hh _ (ZFSet.mem_sep.mp hl).1 (ZFSet.mem_sep.mp hl).2⟩

/-- Deciding every real gives a nonprincipal ultrafilter. -/
theorem ultra (h : Chain S B P C) (hP : Positive S B P)
    (he : ∀ n ∈ ZFSet.omega, Along S C fun l ↦ n ∈ l)
    (hd : ∀ A ∈ powersetIn V ZFSet.omega, Along S C (fun l ↦ l ∈ A) ∨
      Along S C (fun l ↦ l ∉ A)) : Narrow.IsUltra V (generated V S C) := by
  have hω := omega_mem (M := V)
  have hdec (A) (ha : A ∈ powersetIn V ZFSet.omega) :
      A ∈ generated V S C ∨ ZFSet.omega \ A ∈ generated V S C := by
    rcases hd A ha with hh | hh
    · exact .inl (mem_generated.mpr ⟨ha, hh⟩)
    exact .inr (mem_generated.mpr ⟨(mem_powersetIn hω).mpr
      ⟨sdiff_mem hω ((mem_powersetIn hω).mp ha).1, fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩,
      hh.mono fun _ hl ha ↦ ZFSet.mem_sdiff.mpr ⟨hl, ha⟩⟩)
  refine ⟨mem_generated.mpr ⟨(mem_powersetIn hω).mpr ⟨hω, fun _ h ↦ h⟩,
    (he _ ZFSet.omega_zero).mono fun _ hl _ ↦ hl⟩, fun _ hh ↦ (mem_generated.mp hh).1,
    ?_, ?_, hdec⟩
  · intro A ha n hn
    have hne : Along S C fun l ↦ l ∈ ZFSet.sep (fun l ↦ n ∈ l) ZFSet.omega :=
      (he n hn).mono fun _ hl he ↦ ZFSet.mem_sep.mpr ⟨hl, he⟩
    obtain ⟨l, hl, ha, hn, -⟩ := h.triple hP (mem_generated.mp ha).2 hne hne
    exact ⟨l, hl, (ZFSet.mem_sep.mp hn).2, ha⟩
  · intro A ha b hb
    obtain ⟨haV, has⟩ := (mem_powersetIn hω).mp (mem_generated.mp ha).1
    have hbV := ((mem_powersetIn hω).mp (mem_generated.mp hb).1).1
    refine (hdec (A ∩ b) ((mem_powersetIn hω).mpr ⟨inter_mem haV hbV,
      fun _ hx ↦ has (ZFSet.mem_inter.mp hx).1⟩)).resolve_right fun hc ↦ ?_
    obtain ⟨l, _, hla, hlb, hlc⟩ := h.triple hP (mem_generated.mp ha).2
      (mem_generated.mp hb).2 (mem_generated.mp hc).2
    exact (ZFSet.mem_sdiff.mp hlc).2 (ZFSet.mem_inter.mpr ⟨hla, hlb⟩)

end Chain

end Trace

end TopologyByExample.Forcing.Capture
