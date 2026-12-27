/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerStretch
public import TopologyByExample.Spaces.GammaTowerSeparation

/-!
# Reflecting complete normality from a stretched space

The block starts record all the original traces. Disjoint intervals
still give disjoint intervals when their ends are moved to those starts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Function Blocks PsiPartitions GammaTowers.Tree


/-- Move both endpoints to the starts of their blocks. -/
def stretchPair (p : OmegaOne × OmegaOne) := (place p.1 0, place p.2 0)

theorem start_mem {x : OmegaOne} {p : OmegaOne × OmegaOne} :
    place x 0 ∈ interval (stretchPair p) ↔ x ∈ interval p := by
  change (place x 0 ≤ place p.1 0 ∧
    (place p.2 0 < place p.1 0 → place p.2 0 < place x 0)) ↔ _
  simp only [starts.le_iff_le, starts.lt_iff_lt, interval, mem_ofPred_eq]

theorem stretch_disjoint {A B : Set (OmegaOne × OmegaOne)}
    (h : Disjoint (domain A) (domain B)) :
    Disjoint (domain (stretchPair '' A)) (domain (stretchPair '' B)) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨_, ⟨p, hp, rfl⟩, hxp⟩ := mem_iUnion₂.mp hx
  obtain ⟨_, ⟨q, hq, rfl⟩, hxq⟩ := mem_iUnion₂.mp hy
  rcases le_total (stretchPair p).1 (stretchPair q).1 with he | he
  · have hm : p.1 ∈ interval q := start_mem.mp (between hxq hxp.1 he)
    exact disjoint_left.mp h (mem_iUnion₂.mpr ⟨p, hp, apex p⟩) (mem_iUnion₂.mpr ⟨q, hq, hm⟩)
  have hm : q.1 ∈ interval p := start_mem.mp (between hxp hxq.1 he)
  exact disjoint_left.mp h (mem_iUnion₂.mpr ⟨p, hp, hm⟩) (mem_iUnion₂.mpr ⟨q, hq, apex q⟩)

variable (C : Chain) (r : OmegaOne → Bits)

theorem stretch_label (p : OmegaOne × OmegaOne) :
    (C.stretch r).label (stretchPair p) = wordLabel ⁻¹' C.label p := by
  ext k
  simp only [label, stretchPair, stretch_start, starts.lt_iff_lt, mem_preimage, mem_ofPred_eq]

theorem reflect_captures {A : Set (OmegaOne × OmegaOne)} {Z : Set ℕ}
    (h : (C.stretch r).Captures (stretchPair '' A) Z) :
    C.Captures A (surjInv words.onto ⁻¹' Z) := by
  intro p hp
  have hm := h _ (mem_image_of_mem stretchPair hp)
  rw [stretch_label] at hm
  apply (hm.preimage (injective_surjInv words.onto).injOn).subset
  intro k hk
  refine ⟨?_, hk.2⟩
  change words.read (surjInv words.onto k) ∈ C.label p
  rw [surjInv_eq words.onto]
  exact hk.1

theorem reflect_completelyNormal (h : CompletelyNormalSpace (C.stretch r).Space) :
    CompletelyNormalSpace C.Space := by
  refine C.completelyNormal_of_splits fun A B hd ↦ ?_
  obtain ⟨Z, hz, hw⟩ := (C.stretch r).splits_of_completelyNormal h _ _ (stretch_disjoint hd)
  exact ⟨_, C.reflect_captures r hz, C.reflect_captures r hw⟩

end TopologyByExample.GammaTowers.Chain
