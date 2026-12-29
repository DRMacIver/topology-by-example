/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Perturb

/-!
# Arranging a vD family in small neighborhoods

To fit the rows inside prescribed neighborhoods, move points into the
gaps between successive neighborhoods. Each gap lies away from the
identity, so it contains no injective convergent sequence. The new rows
retain the vD property and admit uniform bounds on translated ranks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

variable {G : Type} [Group G] [TopologicalSpace G] {D : ℕ → Set G}

/-- Regroup the rows so that each lies in a prescribed neighborhood.
The neighborhoods need not form a local base. -/
theorem Concentrated.regroup (h : Concentrated D) (V : ℕ → Set G)
    (hv : ∀ i, V i ∈ 𝓝 (1 : G)) :
    ∃ E : ℕ → Set G, VD 1 E ∧ (∀ i, NoSeq (E i)) ∧
      (∀ i, E i ⊆ V i) ∧ ∀ i, (1 : G) ∉ E i := by
  let S := ⋃ i, D i
  let E (i : ℕ) := V i ∩ (D i ∪ (S \ V (i + 1)))
  have he (i : ℕ) : E i ⊆ S := fun _ hy ↦
    hy.2.elim (fun hd ↦ mem_iUnion.mpr ⟨i, hd⟩) (fun hd ↦ hd.1)
  refine ⟨E, ?_, ?_, fun _ ↦ inter_subset_left, fun i h1 ↦ h.avoids (he i h1)⟩
  · intro U hu
    obtain ⟨i, hi⟩ := h.vd _ (inter_mem hu (hv 0))
    by_contra! hn
    have aux (n : ℕ) : (D i ∩ (U ∩ V n)).Infinite := by
      induction n with
      | zero => exact hi
      | succ n ih =>
        refine (ih.sdiff (hn n)).mono ?_
        intro y hy
        refine ⟨hy.1.1, hy.1.2.1, ?_⟩
        by_contra h'
        exact hy.2 ⟨⟨hy.1.2.2, .inr ⟨mem_iUnion.mpr ⟨i, hy.1.1⟩, h'⟩⟩, hy.1.2.1⟩
    exact aux i ((hn i).subset fun _ hy ↦ ⟨⟨hy.2.2, .inl hy.1⟩, hy.2.1⟩)
  · intro i s x hi hs ht
    have hx := h.only s x hi (fun n ↦ he i (hs n)) ht
    subst x
    obtain ⟨n, hn, hn'⟩ := (((h.rows i).avoids hi ht).and
      (ht.eventually (eventually_mem_set.mpr (hv (i + 1))))).exists
    exact ((hs n).2.resolve_left hn).2 hn'

variable [IsTopologicalGroup G] {α : Ordinal.{0}}

/-- Arrange uniform bounds below `α` on the ranks on a row translated by
the first finitely many points of a list. -/
theorem Concentrated.arrange (h : Concentrated D) (P : Trap G α) (hα : 0 < α)
    (p : ℕ → G) (hp : ∀ i, p i ≠ 1) {U : ℕ → Set G} (hu : Shrinks (1 : G) U) :
    ∃ E : ℕ → Set G, VD 1 E ∧ (∀ i, NoSeq (E i)) ∧ (∀ i, E i ⊆ U i) ∧
      (∀ i, (1 : G) ∉ E i) ∧
      ∀ i, ∃ β < α, ∀ d ∈ E i, ∀ j ≤ i, d * p j ∈ P.carrier → P.rank (d * p j) ≤ β := by
  have aux (j : ℕ) : ∃ β < α, p j ∈ P.carrier → P.rank (p j) ≤ β := by
    by_cases hj : p j ∈ P.carrier
    · exact ⟨_, P.low _ hj (hp j), fun _ ↦ le_rfl⟩
    · exact ⟨0, hα, fun h ↦ (hj h).elim⟩
  choose b hb ht using aux
  let V (i : ℕ) := U i ∩ {x : G | ∀ j ≤ i, x * p j ∈ P.carrier → x ≠ 1 →
    P.rank (x * p j) < b j}
  have hv (i) : V i ∈ 𝓝 (1 : G) := inter_mem (hu.nhds i)
    ((eventually_all_finite (finite_le_nat i)).mpr fun j _ ↦ P.local_rank _ (ht j))
  obtain ⟨E, he, hn, hs, h1⟩ := h.regroup V hv
  refine ⟨E, he, hn, fun i ↦ (hs i).trans inter_subset_left, h1, fun i ↦ ?_⟩
  obtain ⟨k, -, hk⟩ := Finset.exists_max_image (Finset.Iic i) b ⟨i, Finset.mem_Iic.mpr le_rfl⟩
  refine ⟨b k, hb k, fun d hd j hj hjd ↦ ?_⟩
  have hd1 : d ≠ 1 := fun he ↦ h1 i (he ▸ hd)
  exact ((hs i hd).2 j hj hjd hd1).le.trans (hk j (Finset.mem_Iic.mpr hj))

end TopologyByExample.OpenProblems.Resolved.IdealGroups
