/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HighRank.Labels
public import TopologyByExample.Spaces.Wallace.BlockFilters

/-!
# Lifting labels to the block density filters

The limit ultrafilter for a sequence must be fixed before any particular
countable subsystem is considered. We refine all the density filters
obtained from large label sets at once. Disjoint representatives can then
be chosen separately for each countable subsystem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open Wallace

variable {I : Type}

/-- A free ultrafilter refining block density one along every large label set. -/
theorem density_extension (B : BlockSystem) {q : Ultrafilter ℕ} (hq : (q : Filter ℕ) ≤ cofinite) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧
      ∀ S ∈ q, (p : Filter ℕ) ≤ B.densityFilter S := by
  let f (S : q.sets) := B.densityFilter S.val
  have mono {S T : q.sets} (h : S.val ⊆ T.val) : f S ≤ f T :=
    fun _ hA ↦ (show Tendsto _ _ _ from hA).mono_left
      (inf_le_inf_left _ (principal_mono.mpr h))
  have hd : Directed (· ≥ ·) f := fun S T ↦
    ⟨⟨_, inter_mem S.property T.property⟩, mono inter_subset_left, mono inter_subset_right⟩
  have hn : NeBot (iInf f) := by
    apply iInf_neBot_of_directed hd
    intro S
    apply B.densityFilter_neBot
    intro h
    obtain ⟨a, ha, ha'⟩ := Filter.nonempty_of_mem (inter_mem S.property (hq h.compl_mem_cofinite))
    exact ha' ha
  let p : Ultrafilter ℕ := Ultrafilter.of (iInf f)
  have hp (S) (h : S ∈ q) : (p : Filter ℕ) ≤ B.densityFilter S :=
    (Ultrafilter.of_le _).trans (iInf_le f ⟨S, h⟩)
  exact ⟨p, (hp univ univ_mem).trans (B.densityFilter_le_cofinite _), hp⟩

/-- A fixed family of limit ultrafilters with locally disjoint block labels. -/
structure Limits (I : Type) (B : BlockSystem) where
  /-- The ultrafilter for each code. -/
  p : I → Ultrafilter ℕ
  /-- Each ultrafilter is free. -/
  free : ∀ i, (p i : Filter ℕ) ≤ cofinite
  /-- The local block labelling property. -/
  thin : ∀ D : Set I, D.Countable → ∃ W : D → Set ℕ,
    (∀ i, (p i.val : Filter ℕ) ≤ B.densityFilter (W i)) ∧
    Pairwise fun i j ↦ Disjoint (W i) (W j)

theorem limits_exist (B : BlockSystem) (F : I ↪ Set ℝ) : Nonempty (Limits I B) := by
  obtain ⟨q, hq, h⟩ := local_disjoint F
  choose p hp ht using fun i ↦ density_extension B (hq i)
  refine ⟨⟨p, hp, fun D hD ↦ ?_⟩⟩
  obtain ⟨W, hw, hd⟩ := h D hD
  exact ⟨W, fun i ↦ ht _ _ (hw i), hd⟩

end TopologyByExample.OpenProblems.Resolved.HighRank
