/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchNodes

/-!
# Naming the branches on countable lists

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} {B : Set (ℕ → I)}

/-- A branch must be named on a countable list at one of its own prefixes. -/
def Listed (B : Set (ℕ → I)) : Prop :=
  ∃ L : Node I → Set (ℕ → I), (∀ t, (L t).Countable) ∧ ∀ x ∈ B, ∃ n, x ∈ L (seg x n)

/-- The same condition in terms of uniform prefix separation. -/
def Split (B : Set (ℕ → I)) : Prop :=
  ∃ A : ℕ → Set (ℕ → I), B ⊆ ⋃ n, A n ∧ ∀ n, ∃ k, Set.InjOn (fun x ↦ seg x k) (A n)

theorem listed_iff [Nonempty I] : Listed B ↔ Split B := by
  classical
  constructor
  · rintro ⟨L, hc, ht⟩
    have pick (t : Node I) : ∃ g : ℕ → ℕ → I, L t ⊆ range g := by
      exact countable_iff_exists_subset_range.mp (hc t)
    choose g hg using pick
    let A (m : ℕ) := {x ∈ B | g (seg x m.unpair.1) m.unpair.2 = x}
    refine ⟨A, fun x hx ↦ mem_iUnion.mpr ?_, fun m ↦ ⟨m.unpair.1, ?_⟩⟩
    · obtain ⟨n, hn⟩ := ht x hx
      obtain ⟨j, hj⟩ := hg (seg x n) hn
      exact ⟨Nat.pair n j, hx, by simpa only [Nat.unpair_pair] using hj⟩
    intro x hx y hy h
    exact hx.2.symm.trans ((congrArg (fun t ↦ g t m.unpair.2) h).trans hy.2)
  rintro ⟨A, ha, ht⟩
  choose k hk using ht
  let D (t : Node I) (n : ℕ) := {x ∈ A n | seg x (k n) = t}
  refine ⟨fun t ↦ ⋃ n, D t n, fun t ↦ countable_iUnion fun n ↦ ?_, ?_⟩
  · have h : (D t n).Subsingleton :=
      fun _ hx _ hy ↦ hk n hx.1 hy.1 (hx.2.trans hy.2.symm)
    exact h.countable
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hx)
  exact ⟨k n, mem_iUnion.mpr ⟨n, hn, rfl⟩⟩

theorem Listed.thin (h : Listed B) : Thin B := by
  obtain ⟨L, hc, ht⟩ := h
  intro S hs
  apply ((over_countable hs).biUnion fun t _ ↦ hc t).mono
  intro x hx
  obtain ⟨n, hn⟩ := ht x hx.1
  exact mem_iUnion₂.mpr ⟨seg x n, path_over hx.2 (mem_range_self _), hn⟩

theorem Listed.size [Infinite I] (h : Listed B) : #B ≤ #I := by
  obtain ⟨A, ha, ht⟩ := listed_iff.mp h
  apply (mk_le_mk_of_subset ha).trans
  apply (mk_iUnion_le A).trans
  rw [mk_nat]
  apply (mul_le_mul' le_rfl _).trans (aleph0_mul_eq (aleph0_le_mk I)).le
  apply ciSup_le'
  intro n
  obtain ⟨k, hk⟩ := ht n
  exact (mk_le_of_injective (f := fun x : A n ↦ seg x k)
    (fun x y h ↦ Subtype.ext (hk x.property y.property h))).trans_eq (node_size I)

end TopologyByExample.ThinBranch
