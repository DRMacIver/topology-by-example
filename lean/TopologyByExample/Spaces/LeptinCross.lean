/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinImpulses

/-!
# Necessary tests for separating sets of single occupied cells

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J M N : Type}

/-- Separated sets supported on disjoint sets of cells. -/
theorem separated {f : M → J × I} {g : N → J × I} (hd : ∀ m n, f m ≠ g n) :
    Disjoint (closure (range (impulse ∘ f))) (range (impulse ∘ g)) := by
  refine Set.disjoint_left.mpr ?_
  rintro _ hx ⟨n, rfl⟩
  let z := impulse (g n)
  obtain ⟨x, hx, m, rfl⟩ := mem_closure_iff.mp hx _
    (window_open z {(g n).1} (countable_singleton (g n).2)) mem_window
  exact hd m n ((hx _ (Finset.mem_singleton_self _) _ (mem_singleton _)).mpr rfl).symm

/-- Occupy both cells. -/
def double (p q : J × I) : Power I J :=
  fun j ↦ ⟨(impulse p j).val ∪ (impulse q j).val, (finite _).union (finite _)⟩

theorem double_symm (p q : J × I) : double p q = double q p :=
  funext fun _ ↦ RankedP.Row.ext (union_comm _ _)

theorem double_mem {p q : J × I} {R : Finset J} {A : Set I}
    (h : ¬(q.1 ∈ R ∧ q.2 ∈ A)) : double p q ∈ window (impulse p) R A := by
  intro j hj i hi
  refine ⟨fun hx ↦ hx.resolve_right fun he ↦ h ?_, Or.inl⟩
  rw [← show (j, i) = q from he]
  exact ⟨hj, hi⟩

/-- Complete normality would allow assigning rectangles of finite
height and countable width such that every cross pair has one of its
cells in the rectangle at the other. -/
theorem cross [CompletelyNormalSpace (Power I J)] {f : M → J × I} {g : N → J × I}
    (hd : ∀ m n, f m ≠ g n) :
    ∃ (R : M → Finset J) (A : M → Set I) (S : N → Finset J) (B : N → Set I),
      (∀ m, (A m).Countable) ∧ (∀ n, (B n).Countable) ∧
      ∀ m n, ((g n).1 ∈ R m ∧ (g n).2 ∈ A m) ∨ ((f m).1 ∈ S n ∧ (f m).2 ∈ B n) := by
  obtain ⟨U, V, hu, hv, ha, hb, h⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (separated hd) (separated (fun n m ↦ (hd m n).symm)).symm)
  choose R A hA hU using fun m : M ↦ small (hu.mem_nhds (ha (mem_range_self m)))
  choose S B hB hV using fun n : N ↦ small (hv.mem_nhds (hb (mem_range_self n)))
  refine ⟨R, A, S, B, hA, hB, fun m n ↦ ?_⟩
  by_cases hm : (g n).1 ∈ R m ∧ (g n).2 ∈ A m
  · exact Or.inl hm
  right
  by_contra hn
  exact Set.disjoint_left.mp h (hU m (double_mem hm))
    (hV n ((double_symm (g n) (f m)) ▸ double_mem hn))

end TopologyByExample.Leptin
