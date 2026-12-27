/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ClosedRecords

/-!
# Collapsing any substructure closed under atomic witnesses

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L}
    {H : Set (Record L)} {a d : L}

/-- A witness-closed substructure has the full form of an earlier hierarchy,
possibly reaching the original height. -/
theorem Witnesses.collapse (hw : Witnesses (prior f d) H) (hf : Complete f)
    (hs : H ⊆ Iio (mark d)) (hb : ∀ c, base c ∈ H) :
    ∃ c ≤ d, ∃ g : L → L, Compression g (mark ⁻¹' H) (Iio c) ∧
      Copy (shrink g) (view f H) (prior f c) := by
  let s := mark ⁻¹' H
  have he : H = support s := hw.eq_support hs hb
  have hl : s ⊆ Iio d := fun _ h ↦ mark_lt_mark.mp (hs h)
  obtain ⟨c, hc, g, hg⟩ := Compression.exists_below hl
  refine ⟨c, hc, g, hg, ?_⟩
  have hw' : Witnesses (prior f d) (support s) := he ▸ hw
  exact he.symm ▸ hg.condensation hf (hw'.earlier hf hl)

theorem Witnesses.fixed (hw : Witnesses (prior f d) H) (hf : Complete f)
    (hs : H ⊆ Iio (mark d)) (ha : Iio (mark a) ⊆ H) :
    ∃ c ≤ d, ∃ π : Record L → Record L, Copy π (view f H) (prior f c) ∧
      ∀ x < mark a, π x = x := by
  obtain ⟨c, hc, g, _, h⟩ := hw.collapse hf hs (fun _ ↦ ha (base_lt_mark _ _))
  exact ⟨c, hc, _, h, fun _ ht ↦ h.order.fixed (ha ht)
    ((Iio_subset_Iio ht.le).trans ha)⟩

end TopologyByExample.Approachability
