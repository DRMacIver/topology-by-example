/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Action
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Two obstructions in the space with paired leaves

Selectors give compact saturated sets with noncompact intersection. Combining
a translation with a single bit flip produces a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node Set Function
open scoped symmDiff

variable {I : Type} [LinearOrder I]

private theorem compact_above (x : Node I) : IsCompact (Ici x) := by
  have e : saturation {x} = Ici x := by
    ext y
    rw [saturation_singleton_eq, mem_ofPred_eq, specLE_iff_specializes,
      Topology.IsUpperSet.specializes_iff_le, mem_Ici]
  exact e ▸ isCompact_saturation_singleton x

private def bit (a : Subsets I) : Bool := decide (a = ∅)

/-- The two selectors agreeing off the empty set have an infinite discrete set
of common upper bounds. -/
theorem not_coherent [Infinite I] : ¬CoherentSpace (Node I) := by
  intro h
  let x : Node I := pick (fun _ ↦ false)
  let y : Node I := pick bit
  have hne : x ≠ y := by
    intro he
    have he' := congrFun (Node.pick.inj he) ∅
    simp [bit] at he'
  have hc := h.isCompact_inter (Ici x) (Ici y)
    (compact_above x) (IsOpen.isSaturated (open_above _))
    (compact_above y) (IsOpen.isSaturated (open_above _))
  obtain ⟨t, ht, hcov⟩ := hc.elim_nhds_subcover Ici fun p _ ↦
    (open_above p).mem_nhds self_mem_Ici
  let l (i : I) := leaf (upper {Sum.inl i}) false
  have sub : range l ⊆ (t : Set (Node I)) := by
    rintro _ ⟨i, rfl⟩
    have hi : l i ∈ Ici x ∩ Ici y :=
      ⟨⟨rfl, rfl⟩, ⟨rfl, by simp [bit]⟩⟩
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hcov hi)
    have hx : x ≤ z := (ht z hz).1
    have hy : y ≤ z := (ht z hz).2
    cases z with
    | core p => cases hx
    | leaf p b => rwa [← leaf_le.mp (mem_Ici.mp hz')]
    | pick f => exact (hne ((congrArg pick hx).trans (congrArg pick hy).symm)).elim
  exact infinite_range_of_injective (f := l)
    (fun _ _ he ↦ by simpa [l, upper] using congrArg Point.set (Node.leaf.inj he).1)
    (t.finite_toSet.subset sub)

/-- Moving the underlying set twice cancels, but flips the selector at the empty set. -/
theorem not_fixed [Nonempty I] : ¬HomeomorphismFixedPointProperty (Node I) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  let g : Subsets I := {Sum.inl i}
  have hmove (p : Point I) (he : Point.translate g p = p) : False := by
    have hh := congrArg Point.set he
    simp [g] at hh
  obtain ⟨x, hx⟩ := h.out ((translate g).trans (flip bit))
  cases x with
  | core p =>
    rw [Homeomorph.trans_apply, translate_core, flip_core] at hx
    exact hmove p (Node.core.inj hx)
  | leaf p b =>
    rw [Homeomorph.trans_apply, translate_leaf, flip_leaf] at hx
    exact hmove p (Node.leaf.inj hx).1
  | pick f =>
    rw [Homeomorph.trans_apply, translate_pick, flip_pick] at hx
    have hg : g ≠ ∅ := by simp [g]
    have h₀ : f g = !f ∅ := by
      simpa [bit, show g ∆ ∅ = g from symmDiff_bot g] using congrFun (Node.pick.inj hx) ∅
    have h₁ : f ∅ = f g := by simpa [bit, hg] using congrFun (Node.pick.inj hx) g
    rw [h₁] at h₀
    cases e : f g <;> simp [e] at h₀

end TopologyByExample.FiniteSubsetOrder.LeafPairs
