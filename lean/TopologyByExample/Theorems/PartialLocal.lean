/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLabels
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Neighbourhoods of partial label sequences

Finite restrictions of a sequence converge to it. The prescribed labels
of a finite restriction define its least open neighbourhood. Projection
to the orbits preserves these least neighbourhoods, which are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PartialLabels

variable {G : Type*}

/-- A sequence specialises to exactly its restrictions. -/
theorem specializes_iff {x y : Total G} :
    x ⤳ y ↔ ∀ n a, y.val n = some a → x.val n = some a := by
  refine ⟨fun h n a ha ↦ h.mem_open (open_slice n a) ha, fun h ↦ ?_⟩
  rw [specializes_iff_pure]
  change pure x ≤ @nhds (Total G) (generateFrom {U | ∃ n a, U = slice n a}) y
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨hy, n, a, rfl⟩
  exact le_principal_iff.mpr (h n a hy)

/-- All extensions of a finite partial sequence form an open set. -/
theorem open_nhdsKer_of_finite {x : Total G} (hf : {n | x.val n ≠ none}.Finite) :
    IsOpen (nhdsKer {x}) := by
  have he : nhdsKer {x} =
      ⋂ n ∈ {n | x.val n ≠ none}, {y : Total G | y.val n = x.val n} := by
    ext y
    rw [mem_nhdsKer_singleton, specializes_iff, mem_iInter₂]
    constructor
    · intro h n hn
      obtain ⟨a, ha⟩ := Option.ne_none_iff_exists'.mp hn
      exact (h n a ha).trans ha.symm
    · intro h n a ha
      exact (show y.val n = x.val n from h n (by simp [ha])).trans ha
  rw [he]
  refine hf.isOpen_biInter fun n hn ↦ ?_
  obtain ⟨a, ha⟩ := Option.ne_none_iff_exists'.mp hn
  rw [ha]
  exact open_slice n a

/-- Every neighbourhood contains a finite restriction of the given sequence. -/
theorem exists_finite_restriction (x : Total G) {U : Set (Total G)} (hu : U ∈ 𝓝 x) :
    ∃ a ∈ U, {n | a.val n ≠ none}.Finite ∧ x ⤳ a ∧ IsOpen (nhdsKer {a}) := by
  obtain ⟨k, b, hk⟩ := x.nonblank
  let f (m : ℕ) : Total G :=
    ⟨fun n ↦ if n ≤ k + m then x.val n else none, k, b, by simp [hk]⟩
  have ht : Tendsto f atTop (𝓝 x) := by
    change Tendsto f atTop (@nhds (Total G) (generateFrom {U | ∃ n a, U = slice n a}) x)
    apply tendsto_nhds_generateFrom_iff.mpr
    rintro _ ⟨n, a, rfl⟩ hx
    filter_upwards [eventually_ge_atTop n] with m hm
    change (if n ≤ k + m then x.val n else none) = some a
    rw [ite_eq_left (by omega)]
    exact hx
  obtain ⟨m, hm⟩ := (ht.eventually hu).exists
  have hf : {n | (f m).val n ≠ none}.Finite := by
    apply (finite_Iic (k + m)).subset
    intro n hn
    by_contra h
    exact hn (ite_eq_right h)
  refine ⟨f m, hm, hf, specializes_iff.mpr ?_, open_nhdsKer_of_finite hf⟩
  intro n a ha
  change (if n ≤ k + m then x.val n else none) = some a at ha
  split at ha
  · exact ha
  · cases ha

variable [Group G]

/-- The image of a least open neighbourhood is the least open neighbourhood
of the corresponding orbit. -/
theorem project_nhdsKer {a : Total G} (ho : IsOpen (nhdsKer {a})) :
    project '' nhdsKer {a} = nhdsKer {project a} := by
  have hi := quotient_covering.isCoveringMap.isOpenMap _ ho
  refine Subset.antisymm ?_ (hi.nhdsKer_subset.mpr (singleton_subset_iff.mpr
    (mem_image_of_mem _ (subset_nhdsKer (mem_singleton a)))))
  rintro _ ⟨z, hz, rfl⟩
  exact mem_nhdsKer_singleton.mpr ((mem_nhdsKer_singleton.mp hz).map
    quotient_covering.continuous)

/-- The orbit of a sequence with an open saturation has open saturation. -/
theorem open_project_nhdsKer {a : Total G} (ho : IsOpen (nhdsKer {a})) :
    IsOpen (nhdsKer {project a}) := by
  rw [← project_nhdsKer ho]
  exact quotient_covering.isCoveringMap.isOpenMap _ ho

/-- The open saturations of individual orbits form a basis. -/
theorem bSpace : BSpace (Space G) where
  exists_open_saturation U hU x hx := by
    obtain ⟨y, rfl⟩ := quotient_covering.surjective x
    obtain ⟨a, ha, -, hs, ho⟩ := exists_finite_restriction y
      ((hU.preimage quotient_covering.continuous).mem_nhds hx)
    refine ⟨project a, ha, ?_⟩
    rw [show saturation {project a} = nhdsKer {project a} from (nhdsKer_def _).symm]
    exact ⟨open_project_nhdsKer ho, mem_nhdsKer_singleton.mpr
      (hs.map quotient_covering.continuous)⟩

/-- An open saturation is its own interior. -/
theorem cSpace : CSpace (Space G) := by
  have : BSpace (Space G) := bSpace
  exact cSpace_of_bSpace

/-- Each principal saturation is compact. -/
theorem prespectral : PrespectralSpace (Space G) := by
  have : BSpace (Space G) := bSpace
  exact prespectralSpace_of_bSpace

end TopologyByExample.PartialLabels
