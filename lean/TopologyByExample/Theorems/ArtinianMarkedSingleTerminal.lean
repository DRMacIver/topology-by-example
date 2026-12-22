/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# A single terminal arm at a nonisolated mark

A rigid product without closed points can be given a unique closed
point by attaching a single short arm. Extremal disconnectedness
fails at a mark that was nonisolated in the original product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open TopologyByExample.MarkedFibres.InfiniteBase (HasIsolatedCut)

namespace TopologyByExample.ChainAttachment

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

private theorem nonisolated_closed [Finite F] [T0Space F] (hn : ¬ DiscreteTopology F) :
    ∃ i : closedPoints F, ¬ IsOpen ({i.val} : Set F) := by
  by_contra! ho
  apply hn
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨z, hs, hc⟩ := MarkedFibres.closed_above x
  have hz : IsOpen ({z} : Set F) := ho ⟨z, hc⟩
  have he : x = z := hs.mem_open hz (mem_singleton z)
  exact he ▸ hz

/-- Adding a single terminal arm creates one closed point and prevents
pseudonormality while retaining rigidity. The attachment takes place
over a nonisolated closed point of the finite factor. -/
theorem single_terminal [Finite F] [T0Space F] [Nonempty F] [T0Space Y]
    [Infinite Y] [ArtinianSpace Y] [RigidSpace (F × Y)]
    (m : Fin 3) (hm : m < ⊤) (hk : ¬HasCutPoint (F × Y))
    (hf : ¬DiscreteTopology F) (hn : ¬HasClosedPoint Y) (hg : HasGenericPoint Y)
    (hu : UltraconnectedSpace Y ∨ ¬DimAtMostOneSpace (F × Y)) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Agreement E (F × Y) ∧
      (∃! z : E, IsClosed ({z} : Set E)) ∧ CollectionwiseHausdorffSpace E ∧
      ¬ PseudonormalSpace E ∧ ¬ ExtremallyDisconnected E ∧
      (HasCutPoint E ↔ PreconnectedSpace (F × Y) ∧ m = 0) ∧
      (HasCutPoint E → HasIsolatedCut E) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y)) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  obtain ⟨i, hi⟩ := nonisolated_closed hf
  obtain ⟨b, hb⟩ := hg.out
  let a : PUnit.{u+1} → F × Y := fun _ ↦ mark b i
  let E := ChainAttachment a m
  have hc : ¬HasClosedPoint (F × Y) := product_no_closed hn
  obtain ⟨-, hw, hp, ho, hcut, hnc⟩ := terminal (a := a) hc hm
  have hr : Agreement E (F × Y) := by
    refine agreement ho (fun _ _ _ ↦ Subsingleton.elim _ _) fun f ↦ ?_
    exact ⟨Equiv.refl _, fun j ↦ DFunLike.congr_fun (RigidSpace.out f) (a j)⟩
  refine ⟨E, inferInstance, hr, ⟨arm PUnit.unit ⊤, arm_isClosed.mpr ⟨rfl, hm⟩, ?_⟩,
    hw, hp, ?_, ?_, ?_, ?_⟩
  · rintro (x | ⟨⟨⟩, j⟩) hz
    · exact (hc ⟨x, old_isClosed.mp hz⟩).elim
    rw [(arm_isClosed.mp hz).1]
  · intro _
    have := ArtinianSpace.alexandrov (X := F × Y)
    have ha := isolated_mark (a := a) (m := m) PUnit.unit
    have he : ({i.val} : Set F) = (fun x ↦ (x, b)) ⁻¹' {a PUnit.unit} := by
      ext; simp [a, mark]
    exact hi (he ▸ ha.preimage (continuous_id.prodMk continuous_const))
  · constructor
    · intro h
      refine ⟨hr.algebraic.connected.mp h.toPreconnectedSpace, ?_⟩
      exact (Fin.zero_le m).eq_or_lt.elim Eq.symm (fun h' ↦ (hnc h' hk h).elim)
    exact fun h ↦ hcut h.2 h.1
  · intro h
    have := hr.algebraic.connected.mp h.toPreconnectedSpace
    exact (isolated_cuts hk hc).hasIsolatedCut h
  refine ⟨fun hd ↦ ⟨dimension_restrict hd.out⟩, fun hd ↦ ?_⟩
  have := hu.resolve_right (not_not.mpr hd)
  exact ⟨(dimension_iff_of_marks (a := a) (fun j k h ↦ (h (Subsingleton.elim j k)).elim)
    (fun _ ↦ marks_ultra hb i) le_rfl).mpr hd.out⟩

end TopologyByExample.ChainAttachment
