/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPRows
public import TopologyByExample.Spaces.RankedPHeights

/-!
# Reading a countable support by successive tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I : Type} (K : Set I → Set I) {x y : Set I}

/-- At a stage with recorded positives `S` observe all positives of `x` on `K S`. -/
def readSet (K : Set I → Set I) (x S : Set I) := x ∩ K S

/-- The total set of recorded positives in a run. -/
def output (K : Set I → Set I) (x : Set I) := ⋃ r : OmegaOne, stage (readSet K x) r

/-- Every coordinate inspected in this run. -/
def inspected (K : Set I → Set I) (x : Set I) :=
  ⋃ r : OmegaOne, K (before (readSet K x) r)

theorem output_subset (x : Set I) : output K x ⊆ x := by
  apply iUnion_subset
  intro r
  induction r using WellFoundedLT.induction with
  | ind r ih =>
    rw [stage_eq]
    exact union_subset (iUnion_subset fun s ↦ ih s.val s.property) inter_subset_left

theorem before_subset (x : Set I) (r : OmegaOne) : before (readSet K x) r ⊆ output K x :=
  iUnion_subset fun s ↦ subset_iUnion _ s.val

theorem output_stop (hx : x.Countable) :
    ∃ r : OmegaOne, ∀ t ≥ r, before (readSet K x) t = output K x := by
  have := (hx.mono (output_subset K x)).to_subtype
  obtain ⟨r, hr⟩ := stage_capture (f := readSet K x) (K := output K x) Subset.rfl bound_countable
  refine ⟨r, fun t ht ↦ Subset.antisymm (before_subset K x t) (hr.trans ?_)⟩
  exact iUnion_subset fun s ↦ stage_prior (s.property.trans_le ht)

theorem inspected_countable (hc : ∀ S, (K S).Countable) (hx : x.Countable) :
    (inspected K x).Countable := by
  obtain ⟨r, hr⟩ := output_stop K hx
  have h := (OmegaOne.countable_Iio r).biUnion
    (fun s _ ↦ hc (before (readSet K x) s))
  refine (h.union (hc (output K x))).mono ?_
  apply iUnion_subset
  intro s i hi
  rcases lt_or_ge s r with hlt | hge
  · exact Or.inl (mem_biUnion hlt hi)
  exact Or.inr (hr s hge ▸ hi)

theorem inspected_output (hx : x.Countable) : K (output K x) ⊆ inspected K x := by
  obtain ⟨r, hr⟩ := output_stop K hx
  intro i hi
  exact mem_iUnion.mpr ⟨r, by rwa [hr r le_rfl]⟩

theorem output_agree (x : Set I) : Agree (output K x) x (inspected K x) := by
  intro i hi
  obtain ⟨r, hr⟩ := mem_iUnion.mp hi
  refine ⟨fun h ↦ output_subset K x h, fun h ↦ mem_iUnion.mpr ⟨r, ?_⟩⟩
  rw [stage_eq]
  exact Or.inr ⟨h, hr⟩

theorem output_eq (ha : Agree y x (inspected K x)) : output K y = output K x := by
  apply iUnion_congr
  intro r
  induction r using WellFoundedLT.induction with
  | ind r ih =>
    have he : before (readSet K y) r = before (readSet K x) r :=
      iUnion_congr fun s ↦ ih s.val s.property
    rw [stage_eq, stage_eq (f := readSet K x), he]
    congr 1
    exact Set.ext fun i ↦ ⟨fun h ↦ ⟨(ha i (mem_iUnion.mpr ⟨r, h.2⟩)).mp h.1, h.2⟩,
      fun h ↦ ⟨(ha i (mem_iUnion.mpr ⟨r, h.2⟩)).mpr h.1, h.2⟩⟩

end TopologyByExample.RankedP
