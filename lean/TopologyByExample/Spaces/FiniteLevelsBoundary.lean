/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsLimits
public import TopologyByExample.Spaces.FiniteLevelsAvoid

/-!
# Continuity at the extra level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.FiniteLevels

namespace Controlled

variable {D : Type} [Uncountable D] {k n r : ℕ} {f : Finset D → ℝ}

open Classical in
/-- The common value on one-element extensions controls simultaneous
extensions within the same bound, one level short of the old ceiling. -/
theorem boundary (hr : 0 < r) (hn : k + 1 + r ≤ n) (hf : Controlled (k + 1) n r f)
    (s : Finset D) (hs : s.card = k) (c : ℝ)
    (hc : {i | f (insert i s) ≠ c}.Countable) (U : Set ℝ) (hu : U ∈ 𝓝 c) :
    ∃ F : Finset D, ∀ t : Finset D, s ⊆ t → k < t.card → t.card ≤ k + r →
      (∀ d ∈ F, d ∈ t → d ∈ s) → f t ∈ U := by
  by_contra! h
  let P (t : Finset D) := s ⊆ t ∧ k < t.card ∧ t.card ≤ k + r ∧ f t ∉ U
  have ha (F : Finset D) : ∃ t, P t ∧ ∀ d ∈ F, d ∈ t → d ∈ s := by
    obtain ⟨t, ht, hl, hb, hg, he⟩ := h F
    exact ⟨t, ⟨ht, hl, hb, he⟩, hg⟩
  obtain ⟨t, ht, he⟩ := escaping_sequence s P ha
  obtain ⟨W, hw, hcW, hwu⟩ := exists_mem_nhds_isClosed_subset hu
  have hv (j) := hf (t j) (ht j).2.1 ((ht j).2.2.1.trans (by omega)) Wᶜ
    (hcW.isOpen_compl.mem_nhds (mt (@hwu _) (ht j).2.2.2))
  choose F hF using hv
  obtain ⟨i, _, hi⟩ := not_subset.mp fun h ↦ not_countable_univ
    ((s.countable_toSet.union (hc.union (countable_iUnion fun j ↦
      (F j).countable_toSet))).mono h)
  obtain ⟨his, hi⟩ := not_or.mp hi
  obtain ⟨hic, hiF⟩ := not_or.mp hi
  have hei : (insert i s).card = k + 1 := (Finset.card_insert_of_notMem
    (show i ∉ s from his)).trans (by rw [hs])
  have hc' : f (insert i s) = c := of_not_not hic
  obtain ⟨G, hg⟩ := hf _ hei.ge (by omega) W (hc'.symm ▸ hw)
  obtain ⟨j, hj⟩ := (he G).exists
  have hb : (insert i (t j)).card ≤ k + r + 1 :=
    (Finset.card_insert_le _ _).trans (Nat.succ_le_succ (ht j).2.2.1)
  apply hF j _ (Finset.subset_insert i _) (by omega) (by
    have := Finset.card_insert_le i (t j)
    omega) (fun d hd hm ↦ (Finset.mem_insert.mp hm).resolve_left
      (ne_of_mem_of_not_mem (mem_iUnion.mpr ⟨j, hd⟩) hiF))
  apply hg _ (Finset.insert_subset_insert i (ht j).1) (by omega) (by omega)
  intro d hd hm
  exact Finset.mem_insert.mpr ((Finset.mem_insert.mp hm).imp_right (hj d hd))

end Controlled

end TopologyByExample.FiniteLevels
