/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryCompactTests
import all TopologyByExample.Theorems.IrreducibleSequences
import all TopologyByExample.Theorems.HereditaryCompactTests
import Mathlib.Tactic.TypeStar

/-!
# Irreducible subsets avoiding countably many points

In a pseudoradial space a sequentially closed set remains dense at
each missing limit point after any countable deletion. In the presence of
hereditary Lindelöfness and countable fan tightness we apply this observation
to a minimal closed part. A countable dispersion set then gives sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] [RadialMore.Pseudo X] {A : Set X} {x : X}

/-- Points missed by a sequentially closed set are still in its closure
after deleting any countable set. -/
theorem mem_closure_sdiff_countable (ha : IsSeqClosed A) (hc : x ∈ closure A)
    (hx : x ∉ A) {E : Set X} (he : E.Countable) : x ∈ closure (A \ E) := by
  let F := closure (A \ E)
  have hF : IsClosed F := isClosed_closure
  suffices h : IsClosed (A ∪ F) from (closure_minimal subset_union_left h hc).resolve_left hx
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs y ht
  by_cases hy : y ∈ F
  · exact Or.inr hy
  obtain ⟨a, ha'⟩ := eventually_atTop.mp (ht.eventually (hF.isOpen_compl.mem_nhds hy))
  have hb (b : Ici a) : b.val.val ∈ A :=
    (hs b.val.property).resolve_right (ha' _ b.property)
  have hi : Countable (Ici a) := by
    have : Countable E := he.to_subtype
    let i (b : Ici a) : E :=
      ⟨b.val.val, by_contradiction fun hn ↦ ha' _ b.property (subset_closure ⟨hb b, hn⟩)⟩
    exact Function.Injective.countable (f := i) fun _ _ hh ↦
      Subtype.ext (Subtype.ext (congrArg (fun t : E ↦ t.val) hh))
  obtain ⟨s, hst⟩ := exists_seq_tendsto (atTop : Filter (Ici a))
  exact Or.inl (ha (fun n ↦ hb (s n)) (ht.comp (tendsto_Ici_atTop.mp hst)))

/-- The irreducible subset witnessing a failure of closedness can be
chosen disjoint from a prescribed countable set. -/
theorem irreducible_off_countable [HereditarilyLindelofSpace X]
    (h : FanTightness .fin X) (ha : IsSeqClosed A) (hc : x ∈ closure A)
    (hx : x ∉ A) {E : Set X} (he : E.Countable) :
    ∃ B ⊆ A \ E, IsIrreducible B ∧ x ∈ closure B := by
  obtain ⟨M, hm, hi, hxM, hmin⟩ := minimal_irreducible h ha hc hx
  let B := (A ∩ M) \ E
  have hseq : IsSeqClosed (A ∩ M) := fun _ _ hu ht ↦
    ⟨ha (fun n ↦ (hu n).1) ht, hm.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (hu n).2)⟩
  have hB : x ∈ closure B := mem_closure_sdiff_countable hseq hxM (fun h ↦ hx h.1) he
  have hM : M ⊆ closure B := hmin (closure B) (closure_minimal (fun _ h ↦ h.1.2) hm)
    isClosed_closure
      (closure_mono (subset_inter (show B ⊆ A from fun _ h ↦ h.1.1) subset_closure) hB)
  have heq : closure B = closure (A ∩ M) :=
    Subset.antisymm (closure_mono sdiff_subset)
      (closure_minimal (inter_subset_right.trans hM) isClosed_closure)
  exact ⟨B, fun _ h ↦ ⟨h.1.1, h.2⟩, isIrreducible_iff_closure.mp (heq.symm ▸ hi.closure), hB⟩

variable [HasCountableDispersionSet X]

/-- A countable dispersion set rules out the irreducible witness. -/
theorem sequential_dispersion [HereditarilyLindelofSpace X] (h : FanTightness .fin X) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  by_contra hn
  obtain ⟨E, hc, he⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨B, hb, hi, hcl⟩ := irreducible_off_countable h ha hx hn hc
  have hs := he B (fun _ hy ↦ (hb hy).2) hi.2.isPreconnected
  obtain ⟨y, hy⟩ := hi.1
  exact hn (mem_of_specializes ha (hb hy).1
    (closure_mono (fun _ hz ↦ mem_singleton_iff.mpr (hs hz hy)) hcl))

/-- Hereditary paracompactness suffices by restriction to the closure
of a countable set. -/
theorem sequential_hp_dispersion [HereditarilyParacompactSpace X] (h : FanTightness .fin X) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  have := h.countablyTight
  obtain ⟨S, hs, hc, hxS⟩ := CountablyTightSpace.out A x hx
  let K := closure S
  have hK : IsClosed K := isClosed_closure
  have : HereditarilyLindelofSpace K := CompactRadialLayers.hl_closure hc
  have : RadialMore.Pseudo K := RadialMore.Pseudo.of_closedEmbedding hK.isClosedEmbedding_subtypeVal
  have : HasCountableDispersionSet K := by
    obtain ⟨D, hd, he⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective,
      IsEmbedding.subtypeVal.isTotallyDisconnected ?_⟩
    exact fun t ht ↦ he t (ht.trans (image_subset_iff.mpr Subset.rfl))
  have : SequentialSpace K := sequential_dispersion (of_isEmbedding IsEmbedding.subtypeVal h)
  have hrel : IsClosed (Subtype.val ⁻¹' A : Set K) :=
    (ha.preimage continuous_subtypeVal.seqContinuous).isClosed
  have hclosed := hK.isClosedEmbedding_subtypeVal.isClosedMap _ hrel
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at hclosed
  exact (closure_minimal (subset_inter hs subset_closure) hclosed hxS).1

end TopologyByExample.FanTightness
