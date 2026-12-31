/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Trimming
import Mathlib.Data.Nat.Pairing

/-!
# Coordinatewise limits across different rows

Trim a countable family of sequences indexed by pairs. A selection whose
first or second index tends to infinity preserves any coordinatewise limit
of the corresponding row limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

namespace Coordinates

variable {X : Type} [TopologicalSpace X] (F : Coordinates X)

/-- Truncate each row far enough to control selections across the rows. -/
theorem truncate (x : ℕ → X) (u : ℕ → ℕ → X) (hu : ∀ i, Tendsto (u i) atTop (𝓝 (x i))) :
    ∃ r : ℕ → ℕ → ℕ, (∀ i, Tendsto (r i) atTop atTop) ∧
      ∀ (a b : ℕ → ℕ) (y : X), Tendsto a atTop atTop → F.Along (x ∘ a) y →
        F.Along (fun n ↦ u (a n) (r (a n) (b n))) y := by
  obtain ⟨d, hd⟩ := F.trim x u hu
  exact ⟨fun i j ↦ j + d i, fun i ↦ tendsto_add_atTop_nat _, fun a b y ha ↦
    hd a _ y ha (fun _ ↦ Nat.le_add_left _ _)⟩

/-- Countably many small rows with a prescribed limit in each. -/
theorem rows [T2Space X] (p : ℕ → ℕ → X) (V : ℕ → ℕ → Set X)
    (hp : ∀ i j, p i j ∈ seqClosure (V i j)) :
    ∃ B : ℕ → ℕ → Set X,
      (∀ i j, B i j ⊆ V i j ∧ p i j ∈ closure (B i j) ∧
        closure (B i j) ⊆ insert (p i j) (V i j)) ∧
      ∀ (a b : ℕ → ℕ) (u : ℕ → X) (y : X),
        (Tendsto a atTop atTop ∨ Tendsto b atTop atTop) →
        (∀ n, u n ∈ B (a n) (b n)) → F.Along (fun n ↦ p (a n) (b n)) y → F.Along u y := by
  choose w hw ht using hp
  let x (n : ℕ) := p n.unpair.1 n.unpair.2
  let v (n : ℕ) := w n.unpair.1 n.unpair.2
  obtain ⟨d, hd⟩ := F.trim x v (fun _ ↦ ht _ _)
  let W (i j k : ℕ) := w i j (k + d (Nat.pair i j))
  refine ⟨fun i j ↦ range (W i j), fun i j ↦ ?_, fun a b u y hab hu hy ↦ ?_⟩
  · have hm : range (W i j) ⊆ V i j := range_subset_iff.mpr fun _ ↦ hw _ _ _
    have hlim : Tendsto (W i j) atTop (𝓝 (p i j)) :=
      (ht i j).comp (tendsto_add_atTop_nat _)
    exact ⟨hm, mem_closure_of_tendsto hlim (.of_forall fun k ↦ mem_range_self k),
      (closure_minimal (subset_insert _ _) hlim.isCompact_insert_range.isClosed).trans
        (insert_subset_insert hm)⟩
  · choose k hk using hu
    let c := fun n ↦ Nat.pair (a n) (b n)
    have hc : Tendsto c atTop atTop := hab.elim
      (tendsto_atTop_mono fun n ↦ Nat.left_le_pair (a n) (b n))
      (tendsto_atTop_mono fun n ↦ Nat.right_le_pair (a n) (b n))
    have hxc : x ∘ c = fun n ↦ p (a n) (b n) := by
      funext n
      simp only [comp_apply, x, c, Nat.unpair_pair]
    have he : u = fun n ↦ v (c n) (k n + d (c n)) := by
      funext n
      simpa only [v, c, Nat.unpair_pair] using (hk n).symm
    rw [he]
    exact hd c _ y hc (fun _ ↦ Nat.le_add_left _ _) (hxc.symm ▸ hy)

end Coordinates

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
