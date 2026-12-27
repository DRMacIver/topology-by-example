/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.IdealDefs
public import TopologyByExample.Forcing.Cichon.Families.Small

/-!
# Cofinal families of internal coded sets

An internal choice turns a family of ideal members into covering codes.
In the other direction the actual sections of a family of codes are
internal and do not increase the size of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Presentation

open ZFSet

/-- The subset of X represented by the code c. -/
def region (X : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (R c) X

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {X p K D F : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {J : ZFSet.{u} → Prop}
variable (h : Presentation N r X p R J)

include h

theorem region_mem {c : ZFSet.{u}} (hc : c ∈ omegaFunsIn N) : region X R c ∈ N :=
  TransitiveModel.sep_mem_of_definable (P := R c)
    (h.tests.spec (TransitiveModel.trans omegaFunsIn_mem hc)) h.space

theorem basis_region (S : ZFSet.{u}) : J S ↔ ∃ c ∈ omegaFunsIn N, S ⊆ region X R c := by
  rw [h.basis]
  constructor
  · rintro ⟨hs, c, hc, he⟩
    exact ⟨c, hc, fun x hx => mem_sep.mpr ⟨hs hx, he x hx⟩⟩
  · rintro ⟨c, hc, hs⟩
    exact ⟨fun _ hx => (mem_sep.mp (hs hx)).1, c, hc, fun _ hx => (mem_sep.mp (hs hx)).2⟩

theorem region_ideal {c : ZFSet.{u}} (hc : c ∈ omegaFunsIn N) : J (region X R c) :=
  (h.basis_region _).mpr ⟨c, hc, fun _ hx => hx⟩

theorem sets (hK : K ∈ N) (hd : Small N K D) (hs : D ⊆ omegaFunsIn N) :
    ∃ F, Small N K F ∧ (∀ S ∈ F, J S) ∧ Matched D F (fun c S => S = region X R c) := by
  let P (c S : ZFSet.{u}) := ∀ x ∈ X, x ∈ S ↔ R c x
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp : Definable2 N P := DefinablePred.ball_const ht h.space
    ((DefinablePred.mem hn 0 2).iff (h.tests.reindex (fun | 0 => 1 | _ => 0)))
  have he (c) (hc : c ∈ D) : ∃ S ∈ TransitiveModel.powersetIn N X, P c S := by
    refine ⟨region X R c, (TransitiveModel.mem_powersetIn h.space).mpr
      ⟨h.region_mem (hs hc), sep_subset⟩, fun x hx => ?_⟩
    exact mem_sep.trans (and_iff_right hx)
  obtain ⟨F, hf, hsub, hto, hfrom⟩ := hd.matching hK (TransitiveModel.powersetIn_mem h.space) hp he
  have eq (c) (S) (hS : S ∈ F) (hh : P c S) : S = region X R c := by
    have hx := ((TransitiveModel.mem_powersetIn h.space).mp (hsub hS)).2
    ext x
    exact ⟨fun he => mem_sep.mpr ⟨hx he, (hh x (hx he)).mp he⟩, fun he =>
      (hh x (mem_sep.mp he).1).mpr (mem_sep.mp he).2⟩
  refine ⟨F, hf, ?_, ?_, ?_⟩
  · intro S hS
    obtain ⟨c, hc, hh⟩ := hfrom S hS
    rw [eq c S hS hh]
    exact h.region_ideal (hs hc)
  · intro c hc
    obtain ⟨S, hS, hh⟩ := hto c hc
    exact ⟨S, hS, eq c S hS hh⟩
  · intro S hS
    obtain ⟨c, hc, hh⟩ := hfrom S hS
    exact ⟨c, hc, eq c S hS hh⟩

theorem codes (hK : K ∈ N) (hf : Small N K F) (hs : ∀ S ∈ F, J S) :
    ∃ D, Small N K D ∧ D ⊆ omegaFunsIn N ∧ Matched F D (fun S c => S ⊆ region X R c) := by
  let P (S c : ZFSet.{u}) := ∀ x ∈ S, R c x
  have hp : Definable2 N P := DefinablePred.ball TransitiveModel.trans 0
    (h.tests.reindex (fun | 0 => 2 | _ => 0))
  obtain ⟨D, hd, hsub, hto, hfrom⟩ := hf.matching hK omegaFunsIn_mem hp
    fun S hS => ((h.basis S).mp (hs S hS)).2
  have hh (S) (hS : S ∈ F) (c) (he : P S c) : S ⊆ region X R c :=
    fun x hx => mem_sep.mpr ⟨((h.basis S).mp (hs S hS)).1 hx, he x hx⟩
  refine ⟨D, hd, hsub, ?_, ?_⟩
  · intro S hS
    obtain ⟨c, hc, he⟩ := hto S hS
    exact ⟨c, hc, hh S hS c he⟩
  · intro c hc
    obtain ⟨S, hS, he⟩ := hfrom c hc
    exact ⟨S, hS, hh S hS c he⟩

end TopologyByExample.Forcing.Reflection.Presentation
