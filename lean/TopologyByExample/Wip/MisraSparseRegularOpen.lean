/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MisraSparseLocalConnectedness

/-!
# Regular-open refinement tools for sparse attachments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.MisraAttachment

/-- A neighbourhood of an excluded endpoint meets an open set disjoint from the tail patch. -/
theorem exists_open_disjoint_tailPatch_at_endpoint {X ι : Type*} [TopologicalSpace X]
    (t : ι → Bool → X) (i : ι) (s : Bool) {U : Set X} (hx : t i s ∉ U)
    {O : Set (Space t)} (hO : IsOpen O) (hxo : base t (t i s) ∈ O) :
    ∃ W : Set (Space t), IsOpen W ∧ (O ∩ W).Nonempty ∧
      Disjoint W (tailPatch t U ⊥).set := by
  classical
  have hV := hO.preimage (continuous_copy t i)
  have ha : MisraE0.apex s ∈ copy t i ⁻¹' O := by
    simpa only [mem_preimage, copy_apex] using hxo
  obtain ⟨δ, hδ⟩ := hV.2 s ha
  obtain ⟨α, hα⟩ := exists_gt δ
  obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
  let z := MisraE0.cell s α β
  have hz : IsClopen ({z} : Set MisraE0) :=
    ⟨isClosed_singleton, MisraE0.isOpen_singleton_cell s α β⟩
  have hn : ∀ b, MisraE0.apex b ∉ ({z} : Set MisraE0) := by simp [z]
  let P := singlePatch t i {z} hn
  refine ⟨P.set, (isClopen_singlePatch t i hz hn).isOpen,
    ⟨copy t i z, hβ, ?_⟩, ?_⟩
  · simp [P, singlePatch]
  · apply Patch.disjoint
    · exact disjoint_bot_left
    · intro j
      by_cases hj : j = i
      · subst j
        change Disjoint (if i = i then {z} else ∅) (⋃ b, ⋃ (_ : t i b ∈ U), MisraE0.apexNhd b ⊥)
        simp only [ite_true, disjoint_singleton_left, mem_iUnion, not_exists]
        intro b hb
        have hsb : s ≠ b := by
          intro heq
          exact hx (heq ▸ hb)
        simp [z, MisraE0.apexNhd, hsb]
      · simp [P, singlePatch, hj]

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Each non-apex point in a designated copy is an endpoint at the next stage. -/
theorem exists_attachment_endpoint (e : OmegaOne → OmegaOne) (n : ℕ)
    (i : (layer e n).Copies) (y : MisraE0) (hy : ∀ s, y ≠ MisraE0.apex s) :
    ∃ j, attachment e (layer e n) j false = (layer e n).copyMap i y := by
  cases y with
  | apex s => exact False.elim (hy s rfl)
  | row α => exact ⟨(i, none, true, α), rfl⟩
  | cell s α β => exact ⟨(i, some (s, α), true, β), rfl⟩

end TopologyByExample.MisraSparse
