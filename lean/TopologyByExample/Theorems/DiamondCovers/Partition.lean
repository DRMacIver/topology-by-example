/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Clopen
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Decomposition into clopen σ-compact subspaces

Take differences along the club of closed initial unions. The union of the
strictly earlier initial unions is closed, by continuity of the filtration
and closure of the club.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Cover

variable (V : Cover X)

private theorem initial_mono : Monotone V.initial := fun _ _ h ↦
  biUnion_subset_biUnion_left (Iio_subset_Iio h)

private theorem earlier_closed {E : Set Stage} (hE : IsClub E)
    (hc : ∀ a ∈ E, IsClopen (V.initial a)) (a : Stage) :
    IsClosed (⋃ b ∈ E ∩ Iio a, V.initial b) := by
  by_cases hn : (E ∩ Iio a).Nonempty
  · obtain ⟨u, hu⟩ : ∃ u, IsLUB (E ∩ Iio a) u := by
      have hb : (upperBounds (E ∩ Iio a)).Nonempty := ⟨a, fun _ h ↦ (mem_Iio.mp h.2).le⟩
      exact ⟨wellFounded_lt.min _ hb, wellFounded_lt.min_mem _ hb,
        fun _ hy ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hy)⟩
    have he : (⋃ b ∈ E ∩ Iio a, V.initial b) = V.initial u := by
      refine Subset.antisymm (iUnion₂_subset fun _ hb ↦ V.initial_mono (hu.1 hb)) ?_
      intro x hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      obtain ⟨b, hb, hib, -⟩ := hu.exists_between hi
      exact mem_iUnion₂.mpr ⟨b, hb, mem_iUnion₂.mpr ⟨i, hib, hxi⟩⟩
    rw [he]
    exact (hc u (hE.isLUB_mem inter_subset_left hn hu)).isClosed
  · simp [not_nonempty_iff_eq_empty.mp hn]

include V in
/-- The first clopen initial segment containing a point defines a locally constant
function. Each fibre is closed and covered by countably many compact sets. -/
theorem partition [CountablyParacompactSpace X] (h : AllGuesses) :
    ∃ f : X → Stage, IsLocallyConstant f ∧ ∀ a, IsSigmaCompact {x | f x = a} := by
  obtain ⟨E, hE, hc⟩ := V.club_clopen h
  let A (x : X) := {a ∈ E | x ∈ V.initial a}
  have hn (x : X) : (A x).Nonempty := by
    obtain ⟨i, hi⟩ := V.covers x
    obtain ⟨j, hj⟩ := exists_gt i
    obtain ⟨k, hk, hjk⟩ := hE.isCofinal j
    exact ⟨k, hk, mem_iUnion₂.mpr ⟨i, hj.trans_le hjk, hi⟩⟩
  let f (x : X) := wellFounded_lt.min (A x) (hn x)
  have hf (x : X) : f x ∈ A x := wellFounded_lt.min_mem _ _
  have least (x : X) {a : Stage} (ha : a ∈ A x) : f x ≤ a :=
    le_of_not_gt (wellFounded_lt.not_lt_min _ ha)
  have hl : IsLocallyConstant f := by
    apply IsLocallyConstant.iff_isOpen_fiber_apply.mpr
    intro x
    have eq : f ⁻¹' {f x} = V.initial (f x) \ ⋃ b ∈ E ∩ Iio (f x), V.initial b := by
      ext y
      change f y = f x ↔ _
      constructor
      · intro he
        refine ⟨he ▸ (hf y).2, fun hy ↦ ?_⟩
        obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp hy
        exact (least y ⟨hb.1, hyb⟩).not_gt ((mem_Iio.mp hb.2).trans_eq he.symm)
      · rintro ⟨hxy, hmiss⟩
        exact le_antisymm (least y ⟨(hf x).1, hxy⟩) (le_of_not_gt fun hy ↦
          hmiss (mem_iUnion₂.mpr ⟨f y, ⟨(hf y).1, hy⟩, (hf y).2⟩))
    rw [eq]
    exact (hc _ (hf x).1).isOpen.sdiff (V.earlier_closed hE hc _)
  refine ⟨f, hl, fun a ↦ ?_⟩
  have hs := isSigmaCompact_biUnion (DiamondMetaLindelof.countable_Iio a)
    (fun i _ ↦ (V.compact i).isSigmaCompact)
  refine hs.of_isClosed_subset (hl.isClosed_fiber a) fun x hx ↦ ?_
  have hxa : x ∈ V.initial a := (show f x = a from hx) ▸ (hf x).2
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxa
  exact mem_iUnion₂.mpr ⟨i, hi, subset_closure hxi⟩

end Cover

end TopologyByExample.DiamondCovers
