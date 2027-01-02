/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Families

/-!
# Assemble a rank from its first labels

At a face with smallest label n use the rank on the link at n
restricted to larger labels. A fixed row sees finitely many possible
first labels and initial segments, as required for the incidence rank.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

private def first (F : Finset ℕ) := if h : F.Nonempty then F.min' h else 0

private theorem first_mem {F : Finset ℕ} (h : F.Nonempty) : first F ∈ F := by
  simp only [first, h, ↓reduceDIte]
  exact Finset.min'_mem _ _

private theorem first_le {F : Finset ℕ} {i : ℕ} (hi : i ∈ F) : first F ≤ i := by
  simp only [first, show F.Nonempty from ⟨i, hi⟩, ↓reduceDIte]
  exact Finset.min'_le _ _ hi

private def segment (F : Finset ℕ) (i : ℕ) := F.filter fun j ↦ first F < j ∧ j ≤ i

/-- A strict bound on each link over the remaining tail gives
a weak bound on the whole rank. -/
theorem bound_of_links {R : Family} {M : Set ℕ} {β : Ordinal.{0}}
    (hr : Antitone R)
    (h : ∀ n ∈ M, R {n} → ∃ γ < β, NerveRank γ (within (link R {n}) (M ∩ Ioi n))) :
    NerveRank β (within R M) := by
  classical
  have ex (n : ℕ) (hn : n ∈ M) (hs : R {n}) :
      ∃ r : Finset ℕ → Ordinal.{0}, r ∅ < β ∧
        ∀ F G, F ⊂ G → within (link R {n}) (M ∩ Ioi n) G → r G < r F := by
    obtain ⟨γ, hg, r, hb, hd⟩ := h n hn hs
    exact ⟨r, hb.trans_lt hg, hd⟩
  choose! r hd using ex
  let s := members (within R M)
  have start {i F} (hi : F ∈ s i) : first F ∈ M ∧ R {first F} := by
    have hm := first_mem (show F.Nonempty from ⟨i, hi.1⟩)
    exact ⟨hi.2.1 hm, hr (Finset.singleton_subset_iff.mpr hm) hi.2.2⟩
  have tail {i F} (hi : F ∈ s i) :
      within (link R {first F}) (M ∩ Ioi (first F)) (segment F i) := by
    refine ⟨?_, hr ?_ hi.2.2⟩
    · intro j hj
      obtain ⟨hj, he, -⟩ := Finset.mem_filter.mp hj
      exact ⟨hi.2.1 hj, he⟩
    exact Finset.union_subset (Finset.singleton_subset_iff.mpr (first_mem ⟨i, hi.1⟩))
      (Finset.filter_subset _ _)
  suffices hs : Ranked β s from nerveRank_antitone β
    (fun F hf ↦ ⟨F, fun _ hi ↦ ⟨hi, hf⟩⟩) (ranked_iff_nerve.mp hs)
  refine ⟨fun F i ↦ r (first F) (segment F i), ?_, ?_, ?_⟩
  · intro i
    have hu := (finite_Iic i).prod ((Finset.range (i + 1)).powerset.finite_toSet)
    refine (hu.image fun p ↦ r p.1 p.2).subset ?_
    rintro _ ⟨F, hi, rfl⟩
    refine ⟨(first F, segment F i), ⟨first_le hi.1, Finset.mem_powerset.mpr ?_⟩, rfl⟩
    exact fun j hj ↦ Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.mem_filter.mp hj).2.2)
  · intro i F hi
    change r (first F) (segment F i) < β
    obtain ⟨hb, hl⟩ := hd _ (start hi).1 (start hi).2
    rcases (segment F i).eq_empty_or_nonempty with he | ⟨j, hj⟩
    · rwa [he]
    exact (hl ∅ _ ⟨Finset.empty_subset _, fun h ↦ Finset.notMem_empty _ (h hj)⟩
      (tail hi)).trans hb
  intro F i j hi hj hij
  refine (hd _ (start hi).1 (start hi).2).2 _ _ ⟨?_, ?_⟩ (tail hj)
  · intro k hk
    obtain ⟨hk, hl, hu⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨hk, hl, hu.trans hij.le⟩
  intro he
  have hm : j ∈ segment F j :=
    Finset.mem_filter.mpr ⟨hj.1, (first_le hi.1).trans_lt hij, le_rfl⟩
  exact hij.not_ge (Finset.mem_filter.mp (he hm)).2.2

end TopologyByExample.Alpha.Overlap
