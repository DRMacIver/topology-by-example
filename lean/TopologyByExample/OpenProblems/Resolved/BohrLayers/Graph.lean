/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Step

/-!
# Partial graphs of height-preserving maps

The graphs live in the p-primary parts of the two groups. A chain
of partial graphs has its union as an upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p b : ℕ}

/-- Projection onto the source group. -/
def dom (R : AddSubgroup (D × E)) := R.map (AddMonoidHom.fst D E)

theorem mem_dom {R : AddSubgroup (D × E)} {x : D} :
    x ∈ dom R ↔ ∃ y, (x, y) ∈ R := by
  constructor
  · rintro ⟨⟨x, y⟩, h, rfl⟩
    exact ⟨y, h⟩
  rintro ⟨y, hy⟩
  exact ⟨(x, y), hy, rfl⟩

/-- Conditions on an individual pair in a partial graph. -/
structure Allowed (p b : ℕ) (x : D) (y : E) : Prop where
  source : p ^ b • x = 0
  target : p ^ b • y = 0
  zero : x = 0 → y = 0
  height : ∀ i, x ∈ multiplesOf D (p ^ i) → y ∈ multiplesOf E (p ^ i)

/-- Subgroup with no vertical kernel, preserving heights. -/
def Valid (p b : ℕ) (R : AddSubgroup (D × E)) : Prop :=
  ∀ x y, (x, y) ∈ R → Allowed p b x y

theorem Valid.maximal {R : AddSubgroup (D × E)} (h : Valid p b R) :
    ∃ S, R ≤ S ∧ Valid p b S ∧ ∀ T, Valid p b T → S ≤ T → T ≤ S := by
  let F := {U : AddSubgroup (D × E) | Valid p b U}
  have hc (C : Set (AddSubgroup (D × E))) (hC : C ⊆ F) (hd : IsChain (· ≤ ·) C)
      (U) (hu : U ∈ C) : ∃ V ∈ F, ∀ W ∈ C, W ≤ V := by
    refine ⟨sSup C, fun x y he ↦ ?_, fun _ h ↦ le_sSup h⟩
    obtain ⟨S, hs, hxy⟩ := (AddSubgroup.mem_sSup_of_directedOn
      ⟨U, hu⟩ hd.directedOn).mp he
    exact hC hs x y hxy
  obtain ⟨S, hs, hS⟩ := zorn_le_nonempty₀ F hc R h
  exact ⟨S, hs, hS.prop, fun _ hv hle ↦ hS.le_of_ge hv hle⟩

theorem initial (hb : 0 < b) {f : killed D p →+ killed E p} (hf : Preserves p f) :
    ∃ R : AddSubgroup (D × E), Valid p b R ∧ ∀ x, (x.val, (f x).val) ∈ R := by
  let g := (killed D p).subtype.prod ((killed E p).subtype.comp f)
  refine ⟨g.range, ?_, fun x ↦ ⟨x, rfl⟩⟩
  intro x y hxy
  obtain ⟨z, hz⟩ := hxy
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj
    (show (z.val, (f z).val) = (x, y) from hz)
  refine ⟨killed_prime z.property hb, killed_prime (f z).property hb, ?_, fun i ↦ hf i z⟩
  intro h
  rw [show z = 0 from Subtype.ext h, map_zero]
  rfl

end TopologyByExample.OpenProblems.Resolved.BohrLayers
