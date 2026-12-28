/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerGaps
public import TopologyByExample.Spaces.GammaTowerCoding

/-!
# Coding a tower by bounded gaps

Each late prefix of the i-th branch reads a label in the i-th increment.
This gives the prescribed order of membership in the pulled-back traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Order GammaTowers.Tree


variable (C : Chain) {F : ℕ → ℕ}

theorem read_exact (h : C.Gaps F) (i j : OmegaOne) :
    ∀ᶠ n in atTop, before (C.path i) n ∈ ((labels F).pull C).part j ↔ i < j := by
  rcases lt_or_ge i j with he | he
  · have hf := (labels F).preimage_finite (C.mono (succ_le_of_lt he))
    filter_upwards [C.read_eventually h i, avoid_finite (C.path i) hf] with n hn hm
    exact iff_of_true (by_contra fun h' ↦ hm ⟨hn.1, h'⟩) he
  have hf := (labels F).preimage_finite (C.mono he)
  filter_upwards [C.read_eventually h i, avoid_finite (C.path i) hf] with n hn hm
  exact iff_of_false (fun h' ↦ hm ⟨h', hn.2⟩) he.not_gt

/-- The binary coding induced by a uniform gap bound. -/
def gapCoding (h : C.Gaps F) : Coding where
  base := (labels F).pull C
  path := C.path
  blue := C.path_blue
  exact := C.read_exact h

theorem gapCoding_hits (h : C.Gaps F) (hc : C.Hits) :
    (C.gapCoding h).coloured.Hits :=
  (C.gapCoding h).hits ((labels F).pull_hits _ hc)

end TopologyByExample.GammaTowers.Chain
