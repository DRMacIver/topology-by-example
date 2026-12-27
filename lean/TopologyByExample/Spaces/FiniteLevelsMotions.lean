/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsSequence
public import TopologyByExample.Theorems.CompactOpenShifts

/-!
# Failure of continuity of inversion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Infinite D] {k n : ℕ}

/-- Disjoint blocks give an escaping sequence of isolated points. -/
theorem escaping (hp : 0 < k) (h : k ≤ n) :
    ∃ e : ℕ → Point D k n, Injective e ∧ (∀ i, IsOpen ({e i} : Set (Point D k n))) ∧
      ∀ x, ∃ W ∈ 𝓝 x, {i | e i ∈ W}.Finite := by
  obtain ⟨b⟩ : Nonempty ((ℕ × Fin n) ↪ D) :=
    (mk_le_aleph0 (α := ℕ × Fin n)).trans (aleph0_le_mk D)
  let c (i : ℕ) : Fin n ↪ D := ⟨fun j ↦ b (i, j), fun _ _ he ↦
    congrArg Prod.snd (b.injective he)⟩
  let F (i : ℕ) := Finset.univ.map (c i)
  have hc (i) : (F i).card = n := by simp [F]
  let e (i) : Point D k n := ⟨F i, h.trans_eq (hc i).symm, (hc i).le⟩
  have unique {i j : ℕ} {d : D} (hi : d ∈ (e i).val) (hj : d ∈ (e j).val) : i = j := by
    obtain ⟨a, _, ha⟩ := Finset.mem_map.mp (show d ∈ F i from hi)
    obtain ⟨a', _, ha'⟩ := Finset.mem_map.mp (show d ∈ F j from hj)
    exact congrArg Prod.fst (b.injective (show b (i, a) = b (j, a') from ha.trans ha'.symm))
  have ne (x : Point D k n) := Finset.card_pos.mp (hp.trans_le x.lower)
  refine ⟨e, ?_, fun i ↦ top_open _ (hc i), fun x ↦ ?_⟩
  · intro i j he
    obtain ⟨d, hd⟩ := ne (e i)
    exact unique hd (he ▸ hd)
  obtain ⟨d, hd⟩ := ne x
  refine ⟨star x.val, (clopen _).isOpen.mem_nhds (Finset.Subset.refl _),
    Set.Subsingleton.finite ?_⟩
  exact fun _ hi _ hj ↦ unique (hi hd) (hj hd)

theorem not_compact_open (hp : 0 < k) (h : k < n) :
    ¬CompactOpenHomeoGroup (Point D k n) := by
  obtain ⟨_, _, _, hi, ho, _, ht⟩ := isolate_limit (D := D) h
  obtain ⟨_, hj, he, hl⟩ := escaping (D := D) hp h.le
  exact CompactOpenShifts.not_compactOpenHomeoGroup hi hj ho he ht hl

end Point

end TopologyByExample.FiniteLevels
