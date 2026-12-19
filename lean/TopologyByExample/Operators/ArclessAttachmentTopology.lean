/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase

/-!
# Topological properties of countably many attachments

Closedness in the product gives Polishness and the compactness results for compact
attached factors. Conversely the core is closed. For σ-compactness it suffices to
cover by the core and the countably many attached copies. A point off the core has
a neighbourhood contained in a single copy.

Preconnectedness follows by joining each preconnected copy to the preconnected core,
and passes back by projection. When the factors are totally path disconnected, every
path is constant in their coordinates. It is therefore constant if its projection to
the core is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T] (d : ℕ → X) (r : ℕ → T)

/-- Countably many attachments of Polish factors to a Polish core give a Polish space. -/
theorem polishSpace [PolishSpace X] [PolishSpace T] : PolishSpace (Space d r) :=
  (isClosed_good d r).polishSpace

/-- Attaching compact T₁ factors preserves and reflects compactness for a T₁ core. -/
theorem compactSpace_iff [T1Space X] [T1Space T] [CompactSpace T] :
    CompactSpace (Space d r) ↔ CompactSpace X :=
  ⟨fun _ ↦ (isClosedEmbedding_core d r).compactSpace,
    fun _ ↦ isCompact_iff_compactSpace.mp (isClosed_good d r).isCompact⟩

/-- Attaching compact Hausdorff factors preserves and reflects local compactness. -/
theorem locallyCompactSpace_iff [T1Space X] [T2Space T] [CompactSpace T] :
    LocallyCompactSpace (Space d r) ↔ LocallyCompactSpace X :=
  ⟨fun _ ↦ (isClosedEmbedding_core d r).locallyCompactSpace,
    fun _ ↦ (isClosed_good d r).locallyCompactSpace⟩

/-- Attaching σ-compact factors preserves and reflects σ-compactness. -/
theorem sigmaCompactSpace_iff [SigmaCompactSpace T] :
    SigmaCompactSpace (Space d r) ↔ SigmaCompactSpace X := by
  constructor
  · intro h
    have hp : Function.Surjective (fun z : Space d r ↦ z.val.1) :=
      fun x ↦ ⟨core d r x, rfl⟩
    rw [← isSigmaCompact_univ_iff, ← hp.range_eq]
    exact isSigmaCompact_range continuous_subtypeVal.fst
  · intro h
    let S : Option ℕ → Set (Space d r)
      | none => range (core d r)
      | some n => range (leaf d r n)
    have hS : (⋃ i, S i) = univ := by
      refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
      rcases core_or_leaf z with hz | ⟨n, hz⟩
      · exact ⟨none, hz⟩
      · exact ⟨some n, hz⟩
    rw [← isSigmaCompact_univ_iff, ← hS]
    refine isSigmaCompact_iUnion _ ?_
    rintro (_ | n)
    · exact isSigmaCompact_range (continuous_core d r)
    · exact isSigmaCompact_range (continuous_leaf d r n)

/-- Each nonroot point in a compact attached copy has a compact neighbourhood. -/
theorem not_nowhereLocallyCompactSpace [T1Space T] [CompactSpace T] [Nontrivial T] :
    ¬NowhereLocallyCompactSpace (Space d r) := by
  obtain ⟨t, ht⟩ := exists_ne (r 0)
  have ho : IsOpen {z : Space d r | z.val.2 0 ≠ r 0} :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply 0).comp continuous_subtypeVal.snd)
  have hx : (leaf d r 0 t).val.2 0 ≠ r 0 := by simpa using ht
  intro h
  refine nowhereLocallyCompactSpace_iff_no_compact_nhds.mp h (leaf d r 0 t)
    ⟨_, ?_, isCompact_range (continuous_leaf d r 0)⟩
  exact Filter.mem_of_superset (ho.mem_nhds hx) fun z hz ↦ ⟨_, (eq_leaf hz).symm⟩

/-- Attaching preconnected factors preserves and reflects preconnectedness. -/
theorem preconnectedSpace_iff [PreconnectedSpace T] :
    PreconnectedSpace (Space d r) ↔ PreconnectedSpace X := by
  constructor
  · intro h
    have hp : Function.Surjective (fun z : Space d r ↦ z.val.1) :=
      fun x ↦ ⟨core d r x, rfl⟩
    exact hp.denseRange.preconnectedSpace continuous_subtypeVal.fst
  · intro h
    have hc := isPreconnected_range (continuous_core d r)
    refine ⟨isPreconnected_of_forall (core d r (d 0)) fun z _ ↦ ?_⟩
    rcases core_or_leaf z with hz | ⟨n, hz⟩
    · exact ⟨_, subset_univ _, mem_range_self _, hz, hc⟩
    · have hconn := hc.union (t := range (leaf d r n)) (core d r (d n))
        (mem_range_self _) ⟨r n, leaf_root d r n⟩
        (isPreconnected_range (continuous_leaf d r n))
      exact ⟨_, subset_univ _, Or.inl (mem_range_self _), Or.inr hz, hconn⟩

/-- Attaching totally path disconnected factors preserves and reflects total path
disconnectedness. -/
theorem totallyPathDisconnectedSpace_iff [TotallyPathDisconnectedSpace T] :
    TotallyPathDisconnectedSpace (Space d r) ↔ TotallyPathDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    exact congrArg (fun z : Space d r ↦ z.val.1)
      (h.eq_of_joined _ _ (hxy.map (continuous_core d r)))
  · intro h
    refine ⟨fun x y hxy ↦ Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))⟩
    · exact h.eq_of_joined _ _ (hxy.map continuous_subtypeVal.fst)
    · exact TotallyPathDisconnectedSpace.eq_of_joined _ _
        (hxy.map ((continuous_apply n).comp continuous_subtypeVal.snd))

end TopologyByExample.ArclessAttachment
