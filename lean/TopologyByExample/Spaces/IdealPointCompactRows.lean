/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCompactProjection

/-!
# Closed rows with disjoint compact transversals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- Private coordinates make each row closed in the ideal. -/
theorem row_closed (a : OmegaOne) : IsClosed (range (P.bits a)) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro z hz
  obtain ⟨b, hb, hs⟩ := z.property
  obtain ⟨i, hi⟩ := P.T.missing a ⟨b, hb⟩
  let d := P.T.tag (a, i)
  let U := {x : family.bits | x.val d ≠ true}
  have hu : IsOpen U :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply d).comp continuous_subtypeVal)
  let A := P.bits a '' Iio i
  refine ⟨U ∩ Aᶜ, ?_, hu.inter ((finite_Iio i).image _).isClosed.isOpen_compl,
    ⟨fun h ↦ hi (hs d h), fun h ↦ hz (image_subset_range _ _ h)⟩⟩
  rintro _ ⟨h, hn⟩ ⟨n, rfl⟩
  apply h
  apply (P.active _ _ _).mpr
  rw [P.children]
  exact Or.inl ⟨i, mem_Iic.mpr (le_of_not_gt fun l ↦
    hn (mem_image_of_mem (P.bits a) (mem_Iio.mpr l))), rfl⟩

/-- On a compact set only countably many rows can be represented. -/
theorem countable_rows {K : Set family.bits} (hk : IsCompact K) :
    {a | ∃ n, P.bits a n ∈ K}.Countable := by
  have hc (n) : {a | P.bits a n ∈ K}.Countable :=
    (P.compact_hits n (hk.image (P.continuous_trace n)) (image_subset_range _ _)).mono
      fun _ ha ↦ mem_image_of_mem (P.trace n) ha
  simpa only [mem_ofPred_eq, ofPred_exists] using countable_iUnion hc

/-- On countably many rows, use different columns. Each label occurs in
at most one chosen support, so adding the zero tuple makes a compact set. -/
theorem compact_transversal {A : Set OmegaOne} (ha : A.Countable) :
    ∃ K : Set family.bits, IsCompact K ∧ ∀ a ∈ A, ∃ n, P.bits a n ∈ K := by
  have := ha.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat A
  let g (a : A) := P.bits a.val (f a)
  let z : family.bits := ⟨fun _ ↦ false, by simpa [System.bits] using family.empty⟩
  have hg : Tendsto g cofinite (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro d
    have h : {a | (g a).val d = true}.Subsingleton := by
      intro a ha b hb
      by_contra hn
      exact disjoint_left.mp (P.disjoint_cells (Subtype.val_injective.ne hn) (hf.ne hn))
        ((P.active _ _ _).mp ha) ((P.active _ _ _).mp hb)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [h.finite.eventually_cofinite_notMem] with a ha
    exact (Bool.eq_false_iff.mpr ha).symm
  exact ⟨_, hg.isCompact_insert_range_of_cofinite, fun a ha ↦
    ⟨f ⟨a, ha⟩, mem_insert_of_mem _ (mem_range_self (f := g) ⟨a, ha⟩)⟩⟩

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
