/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Support
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Internal automorphism codes and support

All quantifiers in the definition of support can be interpreted in the
ground model. Use automorphism objects in mathematical arguments and the
corresponding set codes in formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} (S : System P)

/-- Automorphism codes whose name action carries the distinguished family onto itself. -/
def codes : ZFSet.{u} :=
  ZFSet.sep (fun f ↦ IsCode P f ∧
    (∀ x ∈ S.family, ∃ y ∈ S.family, Renames M P.P f x y) ∧
    (∀ y ∈ S.family, ∃ x ∈ S.family, Renames M P.P f x y))
    (funsIn M P.P P.P)

theorem codes_mem : S.codes ∈ M := by
  have hm := S.mem
  have hc := definable_isCode P
  have hr := definable_renames P
  exact sep_mem_of_definable (by zfdef [hc, hr]) (funsIn_mem P.P_mem P.P_mem)

theorem mem_codes {f : ZFSet.{u}} :
    f ∈ S.codes ↔ ∃ π : PosetAutomorphism P, S.Preserves π ∧ π.fn = f := by
  rw [codes, ZFSet.mem_sep, mem_funsIn P.P_mem P.P_mem]
  constructor
  · rintro ⟨⟨hf, _⟩, hc, hi, hs⟩
    let π := ofCode hf hc
    refine ⟨π, ⟨fun x hx ↦ ?_, fun y hy ↦ ?_⟩, rfl⟩
    · obtain ⟨y, hy, h⟩ := hi x hx
      exact ((π.renames_iff (trans S.mem hx)).mp h) ▸ hy
    · obtain ⟨x, hx, h⟩ := hs y hy
      exact ⟨x, hx, ((π.renames_iff (trans S.mem hx)).mp h).symm⟩
  · rintro ⟨π, h, rfl⟩
    refine ⟨⟨π.fn_mem, π.isBij.1.1⟩, π.isCode, fun x hx ↦ ?_, fun y hy ↦ ?_⟩
    · exact ⟨_, h.1 x hx, (π.renames_iff (trans S.mem hx)).mpr rfl⟩
    · obtain ⟨x, hx, rfl⟩ := h.2 y hy
      exact ⟨x, hx, (π.renames_iff (trans S.mem hx)).mpr rfl⟩

/-- Read a code without unpacking its graph or supplying a ground-membership proof. -/
theorem Preserves.code {S : System P} {π : PosetAutomorphism P} (h : S.Preserves π) :
    π.fn ∈ S.codes := S.mem_codes.mpr ⟨π, h, rfl⟩

/-- The binary support predicate is definable in the ground model. -/
theorem definable_supports : Definable2 M S.Supports := by
  have hc := S.codes_mem
  have hr := definable_renames P
  have hd : DefinablePred M (fun ρ ↦ ∀ f ∈ S.codes,
      (∀ t ∈ ρ 0, Renames M P.P f t t) → Renames M P.P f (ρ 1) (ρ 1)) := by
    zfdef [hr]
  refine hd.of_iff fun ρ hρ ↦ ?_
  have ham := hρ 0
  constructor
  · intro h π hp hfix
    have he := h _ hp.code fun t ht ↦
      (π.renames_iff (trans ham ht)).mpr (hfix t ht).symm
    exact ((π.renames_iff (hρ 1)).mp he).symm
  · intro h f hf hfix
    obtain ⟨π, hp, rfl⟩ := S.mem_codes.mp hf
    exact (π.renames_iff (hρ 1)).mpr (h π hp fun t ht ↦
      ((π.renames_iff (trans ham ht)).mp (hfix t ht)).symm).symm

/-- Existence of a support is an internal predicate, including when the name varies. -/
theorem definable_supported : Definable1 M S.Supported := by
  have hf := S.basis.mem
  unfold Supported
  zfdef [S.definable_supports]

end TopologyByExample.Forcing.Symmetric.System
