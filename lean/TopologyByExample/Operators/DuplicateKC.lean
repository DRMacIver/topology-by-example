/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateSeparation

/-!
# Compact closed sets and sobriety in Alexandroff duplicates

Deleting one outer point before projecting a compact set separates it from
the corresponding missing inner point whenever compact sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Sobriety passes to the closed inner copy. -/
theorem reflectSoberSpace (h : SoberSpace (AlexandroffDuplicate X)) : SoberSpace X :=
  { toQuasiSober := closedInnerEmbedding.quasiSober
    toT0Space := t0Space_iff.mp h.toT0Space }

/-- Compact sets are closed in the duplicate exactly when they are closed in the base. -/
theorem kcSpace_iff : KCSpace (AlexandroffDuplicate X) ↔ KCSpace X := by
  constructor
  · intro h
    refine ⟨fun K hk ↦ ?_⟩
    have hc := h.isClosed_of_isCompact _ (hk.image continuous_inner)
    simpa only [preimage_image_eq _ innerEmbedding.injective] using hc.preimage continuous_inner
  intro h
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)⟩
  intro p
  induction p using induction with
  | outer x =>
    intro hx
    exact ⟨{outer x}, singleton_subset_iff.mpr hx, isOpen_singleton_outer x, rfl⟩
  | inner x =>
    intro hx
    let A := K \ {outer x}
    have hc := h.isClosed_of_isCompact (fst '' A)
      ((hk.diff (isOpen_singleton_outer x)).image continuous_fst)
    refine ⟨(fst ⁻¹' (fst '' A)ᶜ) \ {outer x}, fun y hy hyk ↦
      hy.1 (mem_image_of_mem _ (show y ∈ A from ⟨hyk, hy.2⟩)),
      (isOpen_fst_preimage hc.isOpen_compl).sdiff (isClopen_singleton_outer x).1,
      ?_, inner_ne_outer x x⟩
    rintro ⟨q, hq, he⟩
    induction q using induction with
    | inner y =>
      have : y = x := he
      exact hx (this ▸ hq.1)
    | outer y =>
      have : y = x := he
      exact hq.2 (congrArg outer this)

end TopologyByExample.AlexandroffDuplicate
