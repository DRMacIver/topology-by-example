/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Two index conventions for Šanin's condition

An arbitrary type of uncountable regular cardinality can be replaced by the
carrier of its initial ordinal in the definition of caliber.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.ShaninCaliberReindexing

private theorem reindex {X I J : Type} [TopologicalSpace X] (e : I ≃ J)
    (hc : HasCaliber X I) : HasCaliber X J := by
  intro U hU
  obtain ⟨s, hs, x, hx⟩ := hc (U ∘ e) fun i => hU _
  refine ⟨e '' s, (mk_image_eq e.injective).trans (hs.trans (mk_congr e)), x, ?_⟩
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨i, hi, rfl⟩
  exact mem_iInter₂.mp hx i hi

/-- Tall's two formulations of separability under Šanin's condition agree. -/
public theorem tall :
    CardinalInvariantsAndPartitions.TallFirstCountablePrecaliberAlephOneSeparable ↔
      Opit1SetTheoretic.TallFirstCountableShaninSeparable := by
  constructor
  · intro h X t hh hf hc
    apply h X hh hf
    intro κ hκ hr
    apply hc
    · rwa [mk_ord_toType]
    · rw [mk_ord_toType, hr.cof_ord]
  · intro h X t hh hf hc
    apply h X hh hf
    intro I hi heq
    obtain ⟨e⟩ := Cardinal.eq.mp (mk_ord_toType #I)
    exact reindex e (hc #I hi ⟨hi.le, heq.ge⟩)

end TopologyByExample.OpenProblems.Resolved.ShaninCaliberReindexing
