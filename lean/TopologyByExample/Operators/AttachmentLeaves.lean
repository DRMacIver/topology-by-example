/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MarkedAttachment
import TopologyByExample.Spaces.PseudoTreeLabels
public import TopologyByExample.Operators.TreeDispersion

/-!
# Inherited properties of repeated dense attachments

Each leaf is a closed retract. Moreover every nonempty open set meets some
leaf by density of the attachment points. Hence nowhere local compactness
of the leaves forces nowhere local compactness everywhere, including on the core.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.AttachmentModel

open ArclessAttachment

attribute [local instance] polish

variable (M : AttachmentModel) {X : Type*} [TopologicalSpace X] [PolishSpace X]

/-- The leaf dispersion sets can be added to one on the core. -/
theorem dispersion_iff (hd : HasCountableDispersionSet M.carrier) (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (M.attach X) ↔ HasCountableDispersionSet X := by
  refine M.transfer
    (fun Y ↦ HasCountableDispersionSet Y ↔ HasCountableDispersionSet X) hn fun d _ ↦ ?_
  exact ⟨countableDispersion_of_continuous_injective
    (continuous_core (repeatSeq d) M.roots) (isClosedEmbedding_core _ _).injective,
    fun _ ↦ countableDispersion _ _⟩

/-- The first leaf is a retract, so any fixed-point-free map on it suffices. -/
theorem not_fixed (hf : ¬FixedPointProperty M.carrier) (hn : ¬Subsingleton X) :
    ¬FixedPointProperty (M.attach X) := by
  refine M.transfer (fun Y ↦ ¬FixedPointProperty Y) hn fun d _ h ↦ ?_
  apply hf
  refine ⟨fun f hg ↦ ?_⟩
  let e := leaf (repeatSeq d) M.roots 0
  have he : Continuous e := continuous_leaf _ _ _
  obtain ⟨z, hz⟩ := h.out (fun z ↦ e (f (z.val.2 0)))
    (he.comp (hg.comp ((continuous_apply 0).comp continuous_subtypeVal.snd)))
  exact ⟨z.val.2 0, (leaf_self (repeatSeq d) M.roots 0 _).symm.trans
    (congrArg (fun x ↦ x.val.2 0) hz)⟩

/-- Any nondegenerate continuum in a leaf embeds in the attachment. -/
theorem not_punctiform_of_leaf (hp : ¬PunctiformSpace M.carrier) (hn : ¬Subsingleton X) :
    ¬PunctiformSpace (M.attach X) := by
  refine M.transfer (fun Y ↦ ¬PunctiformSpace Y) hn fun d _ h ↦ ?_
  apply hp
  let f := leaf (repeatSeq d) M.roots 0
  have hf : Continuous f := continuous_leaf _ _ _
  refine ⟨fun K hk hc a ha b hb ↦ ?_⟩
  exact (isClosedEmbedding_leaf (repeatSeq d) M.roots 0).injective
    (h.out (f '' K) (hk.image hf) (hc.image f hf.continuousOn)
      (mem_image_of_mem f ha) (mem_image_of_mem f hb))

/-- Every open neighbourhood meets a closed leaf. -/
theorem nowhere (ht : NowhereLocallyCompactSpace M.carrier) (hn : ¬Subsingleton X) :
    NowhereLocallyCompactSpace (M.attach X) := by
  refine M.transfer NowhereLocallyCompactSpace hn fun d hd ↦ ?_
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
  have disj (n : ℕ) (t : M.carrier) : leaf (repeatSeq d) M.roots n t ∉ interior K := by
    intro h
    let f := leaf (repeatSeq d) M.roots n
    have hc : IsCompact (f ⁻¹' K) :=
      (isClosedEmbedding_leaf (repeatSeq d) M.roots n).isCompact_preimage hK
    have ho : IsOpen (f ⁻¹' interior K) :=
      isOpen_interior.preimage (continuous_leaf _ _ _)
    have hi : t ∈ interior (f ⁻¹' K) :=
      interior_maximal (preimage_mono interior_subset) ho h
    rw [ht.out _ hc] at hi
    exact hi
  rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
  · obtain ⟨i, hi⟩ := hd.exists_mem_open
      (isOpen_interior.preimage (continuous_core (repeatSeq d) M.roots)) ⟨x, hz⟩
    apply disj (Nat.pair i 0) (M.roots (Nat.pair i 0))
    rw [leaf_root]
    simpa only [repeatSeq, Nat.unpair_pair, mem_preimage] using hi
  · exact disj n t hz

end TopologyByExample.AttachmentModel
