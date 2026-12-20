/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Katowice
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.OmegaOne

/-!
# The remainder of discrete ω₁

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- Free ultrafilters on the underlying set of the first uncountable ordinal. -/
abbrev OmegaOneRemainder := PaperOmegaStar.FreeUltrafilters OmegaOne

open PaperOmegaStar in
/-- The remainder of an uncountable discrete set cannot be the remainder of ℕ. -/
theorem noCountableRemainder {X : Type} [Uncountable X]
    (e : FreeUltrafilters X ≃ₜ FreeUltrafilters ℕ) : False := by
  have h := katowice_cardinal ((modFinClopens X).trans
    ((clopensPullback e.symm).trans (modFinClopens ℕ).symm))
  exact (Cardinal.aleph0_lt_mk_iff.mpr (inferInstance : Uncountable X)).ne
    (h.trans Cardinal.mk_nat).symm

/-- The Katowice theorem in the two canonical space presentations. -/
theorem omegaOneRemainder_not_homeomorphic :
    ¬ Nonempty (OmegaOneRemainder ≃ₜ StoneCechRemainder) := by
  rintro ⟨e⟩
  have h : PaperOmegaStar.FreeUltrafilters ℕ ≃ₜ StoneCechRemainder :=
    (Homeomorph.refl _).subtype PaperOmegaStar.mem_freeUltrafilterSet_iff
  exact noCountableRemainder (e.trans h.symm)

end TopologyByExample
