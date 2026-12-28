/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsLower
public import TopologyByExample.Spaces.FiniteLevelsSize

/-!
# A sequence of isolated one-element extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Infinite D] {k n : ℕ}

/-- Take a sequence of distinct single-coordinate extensions of a point
one level below the isolated points. -/
theorem isolate_limit (h : k < n) :
    ∃ (x : Point D k n) (f : ℕ → Point D k n), x.val.card + 1 = n ∧
      Injective f ∧ (∀ i, IsOpen ({f i} : Set (Point D k n))) ∧
      (∀ i, f i ≠ x) ∧ Tendsto f atTop (𝓝 x) := by
  classical
  obtain ⟨x, hx⟩ := exists_size (D := D) (n - 1) (by omega : k ≤ _) (by omega : _ ≤ n)
  have hx' : x.val.card + 1 = n := by omega
  let e := (infinite_univ (α := D) |>.sdiff x.val.finite_toSet).natEmbedding _
  have hout (i) : (e i).val ∉ x.val := (e i).property.2
  have he (i) := (Finset.card_insert_of_notMem (hout i)).trans hx'
  let f (i : ℕ) : Point D k n :=
    ⟨insert (e i).val x.val, h.le.trans_eq (he i).symm, (he i).le⟩
  refine ⟨x, f, hx', ?_, fun i ↦ top_open (f i) (he i), ?_, ?_⟩
  · intro i j hij
    have hm : (e i).val ∈ insert (e j).val x.val :=
      show (e i).val ∈ (f j).val from hij ▸ (show (e i).val ∈ (f i).val from
        Finset.mem_insert_self _ _)
    exact e.injective (Subtype.ext ((Finset.mem_insert.mp hm).resolve_right (hout i)))
  · intro i hi
    exact (show (f i).val.card ≠ x.val.card by
      change (insert (e i).val x.val).card ≠ _
      rw [he]
      omega) (congrArg (fun z ↦ z.val.card) hi)
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨F, hf⟩ := control hu
  have hi : Injective (fun i ↦ (e i).val) := Subtype.val_injective.comp e.injective
  have hc := (F.finite_toSet.preimage hi.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hc
  filter_upwards [hc] with i hi
  exact hf _ fun d hd ↦ Finset.mem_insert.trans
    (or_iff_right (ne_of_mem_of_not_mem hd (show (e i).val ∉ F from hi)))

end Point

end TopologyByExample.FiniteLevels
