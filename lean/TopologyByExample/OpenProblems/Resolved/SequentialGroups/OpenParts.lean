/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Shift
public import TopologyByExample.OpenProblems.Definitions

/-!
# Sequential closure of open parts of a subgroup

For a subgroup carrying a two-step witness and a small separating family on
the ambient group, a double sequence with each row in an open part of the
subgroup gives a sequence from the union of those parts. This uses the
product construction of Shibakov, *No interesting sequential groups*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

namespace Witness

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {H : Subgroup G} (W : Witness H) (F : Coordinates G) (hs : HasFiniteSequentialOrderLe G 2)

include W F hs

/-- A double sequence with rows in relatively open sets of the subgroup
can be replaced by a single sequence from their union. -/
theorem diagonal {x : ℕ → G} {y : G} (hx : Tendsto x atTop (𝓝 y)) {U : ℕ → Set G}
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ i, x i ∈ seqClosure ((H : Set G) ∩ U i)) :
    y ∈ seqClosure (⋃ i, (H : Set G) ∩ U i) := by
  choose u p hu hp hshift using fun i ↦ W.shift (ho i) (hm i)
  obtain ⟨r, hr, htail⟩ := F.truncate x p hp
  let V (i : ℕ) := (H : Set G) ∩ U i
  let A (i j : ℕ) := {z | z ∈ V i ∧ (u i (r i j))⁻¹ * z ∈ W.A}
  obtain ⟨B, hb, hcross⟩ := F.rows (fun i j ↦ p i (r i j)) A fun i j ↦
    (hshift i (r i j)).2
  let D (i : ℕ) := ⋃ j, B i j
  have hD (i : ℕ) : seqClosure (D i) ⊆ V i := by
    refine W.layer F ((hu i).comp (hr i)) ((hp i).comp (hr i)) (B i)
      (fun j ↦ (hb i j).2.2.trans ?_) (fun j z hz ↦ ((hb i j).1 hz).2)
      (fun b v h h' ↦ hcross (fun _ ↦ i) b v (x i) (.inr h) h')
    exact insert_subset (hshift i (r i j)).1 fun _ h ↦ h.1
  have hcl (i : ℕ) : x i ∈ closure (D i) := by
    refine isClosed_closure.mem_of_tendsto ((hp i).comp (hr i))
      (.of_forall fun j ↦ ?_)
    exact closure_mono (subset_iUnion _ j) (hb i j).2.1
  have hy : y ∈ closure (⋃ i, D i) := isClosed_closure.mem_of_tendsto hx
    (.of_forall fun i ↦ closure_mono (subset_iUnion _ i) (hcl i))
  by_cases h : y ∈ seqClosure (⋃ i, D i)
  · obtain ⟨v, hv, ht⟩ := h
    refine ⟨v, fun n ↦ ?_, ht⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv n)
    exact mem_iUnion.mpr ⟨i, hD i (subset_seqClosure hi)⟩
  have he : seqClosure (seqClosure (⋃ i, D i)) = closure (⋃ i, D i) := hs _
  obtain ⟨v, hv, ht⟩ := he.symm ▸ hy
  refine ⟨v, fun n ↦ ?_, ht⟩
  obtain ⟨w, hw, hw'⟩ := hv n
  choose a ha using fun k ↦ mem_iUnion.mp (hw k)
  rcases recurring_or_tendsto a with ⟨i, hi⟩ | ha'
  · exact mem_iUnion.mpr ⟨i, hD i (mem_seqClosure_of_frequently hw'
      (hi.mono fun k hk ↦ hk ▸ ha k))⟩
  choose b hmem using fun k ↦ mem_iUnion.mp (ha k)
  have heq := F.unique hw' (hcross a b w y (.inl ha') hmem
    (htail a b y ha' (F.along (hx.comp ha'))))
  exact (h (heq ▸ hv n)).elim

/-- Every point in the closure of an open part of the subgroup is the limit
of a sequence from that part. -/
theorem from_open {U : Set G} (ho : IsOpen U) :
    closure ((H : Set G) ∩ U) ⊆ seqClosure ((H : Set G) ∩ U) := by
  intro y hy
  have he : seqClosure (seqClosure ((H : Set G) ∩ U)) = closure ((H : Set G) ∩ U) := hs _
  obtain ⟨x, hx, ht⟩ := he.symm ▸ hy
  simpa only [iUnion_const] using W.diagonal F hs ht (U := fun _ ↦ U) (fun _ ↦ ho) hx

end Witness

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
