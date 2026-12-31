/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Remote
public import TopologyByExample.Theorems.LineBridges.Avoid

/-!
# Hausdorff tracks through the common point

Choose a circle of each bridge unused by the other endpoint.
For an ordinary endpoint the chosen direction avoids any
problem from sharing a side with the other endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- Test only the two shared sides of bridge n. -/
def Gaps (S : Set Space) (n : ℕ) : Prop :=
  (marked n ∈ S → ∀ t < 0, old (circle n) ((visit n).2 + t) ∉ S) ∧
    (marked (n + 1) ∈ S →
      ∀ t > 0, old (circle (n + 1)) ((visit (n + 1)).2 + t) ∉ S)

theorem separated {S : Set Space} (h : ∀ n, link n ∈ S → Gaps S n) : T2Space S := by
  apply row.hausdorff_on
  rintro ⟨⟨⟩, n⟩
  have e (k : ℕ) : row.point ((), k) = marked k := congrArg row.base (chart_zero k)
  rw [step, e, e]
  exact h n

variable {n m i j : ℕ} {A B : Set Space}

theorem Branch.gaps (h : Branch n i A) (k : Branch m j B) (hj : j ∉ ends n) :
    Gaps (A ∪ B) n := by
  constructor
  · rintro (hp | hp)
    · exact (h.first hp).elim
    exact (hj (.inl (k.where_old _ _ hp).symm)).elim
  rintro (hp | hp)
  · exact (h.last hp).elim
  exact (hj (.inr (k.where_old _ _ hp).symm)).elim

theorem double_branch (h : Branch n i A) (k : Branch m j B)
    (hi : i ∉ ends m) (hj : j ∉ ends n) : T2Space (A ∪ B : Set Space) := by
  apply separated
  rintro l (hl | hl)
  · rw [h.only l hl]
    exact h.gaps k hj
  rw [k.only l hl, union_comm]
  exact k.gaps h hi

theorem single_branch {y : Space} (h : Branch n i A) (r : Remote n y j B)
    (hi : i ≠ j) : T2Space (A ∪ B : Set Space) := by
  apply separated
  rintro l (hl | hl)
  · rw [h.only l hl]
    constructor
    · intro hp t ht hv
      have hy := hp.resolve_left h.first
      rcases hv with hv | hv
      · exact hi ((h.where_old _ _ hv).symm.trans (r.where_old _ _ hy))
      exact r.first hy t ht hv
    intro hp t ht hv
    have hy := hp.resolve_left h.last
    rcases hv with hv | hv
    · exact hi ((h.where_old _ _ hv).symm.trans (r.where_old _ _ hy))
    exact r.last hy t ht hv
  exact (r.only _ hl).elim

end BridgedEarring

end TopologyByExample.LineBridges
