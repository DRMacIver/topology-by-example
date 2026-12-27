/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Absolute
public import TopologyByExample.Theorems.Approachability.Tests

/-!
# Least witnesses commute with restriction to a closed substructure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} [LinearOrder T] [WellFoundedLT T] {M : Frame T} {H : Set T}
    {D : ℕ → Query} {j k : ℕ} {v w : List T}

theorem ClosedFor.first_sub (h : ClosedFor M D H) (hd : Tests D) (hs : H ⊆ M.carrier)
    (hv : Inside H v) (hw : First M (D j) k v w) :
    First (M.on H) (D j) k v w := by
  have hi := h j _ _ _ hv hw
  have ha := h.stable hs (hd.closed j)
  refine ⟨hi, (ha _ (inside_splice hv hi)).mp hw.holds, ?_⟩
  rintro ⟨z, hz, he, hl, hp⟩
  exact hw.least ⟨z, hz, he.mono hs, hl, (ha _ (inside_splice hv he)).mpr hp⟩

theorem ClosedFor.first_iff (h : ClosedFor M D H) (hd : Tests D) (hs : H ⊆ M.carrier)
    (hv : Inside H v) : First M (D j) k v w ↔ First (M.on H) (D j) k v w := by
  refine ⟨h.first_sub hd hs hv, fun hw ↦ ?_⟩
  have ha := h.stable hs (hd.closed j)
  obtain ⟨z, hz, he⟩ := first_exists (hw.inside.mono hs)
    ((ha _ (inside_splice hv hw.inside)).mpr hw.holds)
  exact (First.unique (h.first_sub hd hs hv he) hw hz) ▸ he

end TopologyByExample.Approachability
