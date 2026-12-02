/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosScheduled

/-!
# The earlier physical strip in the recursive construction

A valid history supplies the actual earlier ordinal strip with a countable,
locally compact, first-countable, zero-dimensional Hausdorff topology. Every
previous separation record restricts to a valid bounded record there. These
are the hypotheses needed for the concrete successor choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The earlier stage on its original physical ordinal-strip carrier. -/
def Earlier (_h : ∀ b, b < a → StageDatum b)
    (_hg : ∀ b (hb : b < a), (_h b hb).Good (fun c hc ↦ _h c (hc.trans hb))) :=
  InitialStrip (blockCoordinate a 0)

instance : TopologicalSpace (Earlier h hg) :=
  TopologicalSpace.induced (show Earlier h hg → (history h hg).Space from (beforeEquiv a).symm)
    inferInstance

/-- Exact identification with the coherent open union of the previous stages. -/
def earlierHomeomorph : Earlier h hg ≃ₜ (history h hg).Space :=
  Equiv.toHomeomorphOfIsInducing
    (show Earlier h hg ≃ (history h hg).Space from (beforeEquiv a).symm) ⟨rfl⟩

/-- The history identification preserves the actual point of the final carrier. -/
@[simp]
theorem earlierHomeomorph_point (x : Earlier h hg) :
    (earlierHomeomorph h hg x).val = physicalEquiv.symm x.val := rfl

/-- The earlier physical strip is countable. -/
instance : Countable (Earlier h hg) := inferInstanceAs
  (Countable (InitialStrip (blockCoordinate a 0)))

/-- First countability holds before the next block is attached. -/
instance : FirstCountableTopology (Earlier h hg) := by
  let (b : Iio a) : FirstCountableTopology ((history h hg).Stage b) :=
    history_firstCountable h hg b
  exact (earlierHomeomorph h hg).isEmbedding.firstCountableTopology

/-- Hausdorffness holds before the next block is attached. -/
instance : T2Space (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  exact (earlierHomeomorph h hg).isEmbedding.t2Space

/-- Local compactness holds before the next block is attached. -/
instance : LocallyCompactSpace (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  let (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
    history_locallyCompact h hg b
  exact (earlierHomeomorph h hg).isOpenEmbedding.locallyCompactSpace

/-- The earlier topology has a clopen basis. -/
instance : ZeroDimensionalSpace (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  let (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
    history_locallyCompact h hg b
  let (b : Iio a) : ZeroDimensionalSpace ((history h hg).Stage b) :=
    history_zeroDimensional h hg b
  exact zeroDimensionalSpace_of_isInducing (earlierHomeomorph h hg).isInducing

/-- The discrete expansion hypothesis follows from countability and local compactness. -/
instance : CollectionwiseNormalSpace (Earlier h hg) :=
  collectionwiseNormalSpace_of_countable_locallyCompact

/-- All physical initial rectangles are open before the new block. -/
theorem earlier_rectangles (b : OmegaOne) (k : ℕ) :
    IsOpen {x : Earlier h hg | x.val.1 < b ∧ x.val.2 < k} := by
  have hU : IsOpen {x : (history h hg).Space |
      (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k} := by
    apply ((history h hg).isOpen_iff _).2
    intro c
    exact (hg c.val c.property).rectangles b k
  have hheight (x : Earlier h hg) : (physicalEquiv.symm x.val).2.2 = x.val.2 :=
    congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
  convert hU.preimage (earlierHomeomorph h hg).continuous using 1
  ext x
  simp only [mem_preimage, mem_ofPred_eq, earlierHomeomorph_point,
    physicalEquiv.apply_symm_apply, hheight]

include hg in
/-- An earlier record's bound is strictly below the current physical boundary. -/
theorem earlier_record_bound (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).bound < blockCoordinate a 0 :=
  ((hg b.val b.property).record_bound i).trans_lt
    ((blockCoordinate_lt_start_iff b.val a 0).2 b.property)

/-- Earlier fixed records satisfy precisely the successor selection invariant. -/
theorem earlier_record_valid (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).Valid
      (fun x : Earlier h hg ↦ physicalEquiv.symm x.val) := by
  exact (history_record_valid h hg b i).preimage (earlierHomeomorph h hg).continuous

end TopologyByExample.NyikosDowker.StageDatum
