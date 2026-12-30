/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Action

/-!
# Simultaneous density of prescribed suborbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces

variable {G : Type} [Group G] (e : G ≃ ℕ)

/-- For a prescribed infinite set of labels a generic starting point
visits every open set along those labels. -/
theorem dense_generic {B : Set G} (hB : B.Infinite) :
    ∀ᶠ x in residual Branch, Dense ((fun g ↦ shift e g x) '' B) := by
  have h : ∀ᶠ x in residual Branch, ∀ i, ∃ g ∈ B, shift e g x ∈ cells i := by
    apply eventually_countable_forall.mpr
    intro i
    apply residual_of_dense_open
    · rw [show {x | ∃ g ∈ B, shift e g x ∈ cells i} =
          ⋃ g ∈ B, shift e g ⁻¹' cells i by ext; simp]
      exact isOpen_biUnion fun _ _ ↦ (cells_clopen i).1.2.preimage (shift e _).continuous
    refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    have hm := shift_mixing e U _ ho hn (cells_clopen i).1.2 (cells_clopen i).2
    obtain ⟨g, hg, h⟩ := hB.exists_notMem_finite (eventually_cofinite.mp hm)
    obtain ⟨x, hx, hx'⟩ := not_not.mp h
    exact ⟨x, hx, g, hg, hx'⟩
  refine h.mono fun x hx ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨i, hi⟩ := cells_refine U ho hn
  obtain ⟨g, hg, hm⟩ := hx i
  exact ⟨_, hi hm, g, hg, rfl⟩

/-- Nonidentity shifts have nowhere dense fixed sets. -/
theorem fixed_free_generic {g : G} (hg : g ≠ 1) :
    ∀ᶠ x in residual Branch, shift e g x ≠ x := by
  apply residual_of_dense_open (isOpen_ne_fun (shift e g).continuous continuous_id)
  refine dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_
  obtain ⟨n, hn⟩ := cyl_basis (ho.mem_nhds hx)
  let j := e (e.symm n * g)
  have hj : j ≠ n := by
    intro h
    have h' : e.symm n * g = e.symm n := by simpa [j] using congrArg e.symm h
    exact hg (mul_left_cancel (h'.trans (mul_one _).symm))
  refine ⟨update x n (x j + 1), hn (PiNat.update_mem_cylinder x n _), fun h ↦ ?_⟩
  have he := congrFun h n
  rw [shift_apply, update_of_ne hj, id_eq, update_self] at he
  exact (Nat.lt_succ_self _).ne he

variable [Countable G]

theorem free_generic :
    ∀ᶠ x in residual Branch, Injective (fun g ↦ shift e g x) := by
  have h : ∀ᶠ x in residual Branch, ∀ g, g ≠ 1 → shift e g x ≠ x := by
    apply eventually_countable_forall.mpr
    intro g
    by_cases hg : g ≠ 1
    · exact (fixed_free_generic e hg).mono fun _ h₁ _ ↦ h₁
    exact Eventually.of_forall fun _ h₁ ↦ (hg h₁).elim
  refine h.mono fun x hx g k he ↦ ?_
  change shift e g x = shift e k x at he
  by_contra hn
  apply hx (k⁻¹ * g) (by simpa [ne_eq, inv_mul_eq_one] using Ne.symm hn)
  rw [shift_mul, he, ← shift_mul, inv_mul_cancel, shift_one]

/-- A single free orbit can meet countably many simultaneous density
requirements as well as any further generic condition. -/
theorem exists_action_extra [Infinite G] {F : Set (Set G)} (hc : F.Countable)
    (hi : ∀ B ∈ F, B.Infinite) (P : (G → Branch) → Prop)
    (hp : ∀ᶠ x in residual Branch, P (fun g ↦ shift e g x)) :
    ∃ a : Action G, a.move = shift e ∧ (∀ B ∈ F, Dense (a.orbit '' B)) ∧ P a.orbit := by
  have h : ∀ᶠ x in residual Branch, ∀ B ∈ F, Dense ((fun g ↦ shift e g x) '' B) :=
    (eventually_countable_ball hc).mpr fun B hB ↦ dense_generic e (hi B hB)
  obtain ⟨x, ⟨hx, hy⟩, hf, hd⟩ := (dense_of_mem_residual ((h.and hp).and
    ((free_generic e).and (dense_generic e (infinite_univ (α := G)))))).nonempty
  rw [image_univ] at hd
  exact ⟨⟨shift e, shift_one e, shift_mul e, shift_mixing e, x, hf, hd⟩,
    rfl, hx, hy⟩

/-- There are no compatibility assumptions on the infinite sets. -/
theorem exists_action [Infinite G] {F : Set (Set G)} (hc : F.Countable)
    (hi : ∀ B ∈ F, B.Infinite) : ∃ a : Action G, ∀ B ∈ F, Dense (a.orbit '' B) := by
  obtain ⟨a, _, ha, _⟩ := exists_action_extra (Classical.choice nonempty_equiv_of_countable)
    hc hi (fun _ ↦ True) (Eventually.of_forall fun _ ↦ trivial)
  exact ⟨a, ha⟩

end TopologyByExample.ShiftOrbit
