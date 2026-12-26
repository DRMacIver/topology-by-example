/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Topology

/-!
# Fixed points and infinite order in the two actions

Take the generator with letter zero and one interchanging two prescribed
pairs of roots. Iterating the composite at a fresh root produces
alternating words of unbounded length. Its factors have different values
everywhere when no vertices are reserved. If special fixed vertices have
been reserved instead, normalising the six anchors shows that each
homeomorphism agrees with a word off the anchors and has a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.PairAction

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [c : Config]

attribute [local instance] topology

private theorem root_special {i a b : ℕ} (h : step i (root a) = root b) :
    root a ∈ special i := by
  by_contra hn
  rw [step_free ⟨hn, by simp [root], by simp [root, reserved]⟩] at h
  simp [add, root] at h

private theorem root_generator :
    ∃ j : ℕ, 0 < j ∧ ∀ x ∈ special j, x.2 = [] ∧ (step j x).2 = [] := by
  obtain ⟨j, ha, hb⟩ := pair_moves (root 0) (root 1) (root 2) (root 3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have hc : step j (root 2) = root 0 := by rw [← ha, involutive]
  have hd : step j (root 3) = root 1 := by rw [← hb, involutive]
  let s : Finset X := {root 0, root 1, root 2, root 3}
  have hs : s ⊆ special j := by
    intro x hx
    simp only [s, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact root_special ha
    · exact root_special hb
    · exact root_special hc
    · exact root_special hd
  have he : s = special j := Finset.eq_of_subset_of_card_le hs
    ((card_special j).trans (by decide))
  refine ⟨j, (special_old (root_special ha)).1, fun x hx ↦ ?_⟩
  rw [← he] at hx
  simp only [s, Finset.mem_insert, Finset.mem_singleton] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> constructor
  · rfl
  · rw [ha]; rfl
  · rfl
  · rw [hb]; rfl
  · rfl
  · rw [hc]; rfl
  · rfl
  · rw [hd]; rfl

private theorem shorter {i : ℕ} {x : X} (hs : x ∉ special i) (hh : x.2.head? = some i) :
    (step i x).2.length ≤ x.2.length := by
  rw [step, ite_eq_right hs, ite_eq_left hh]
  split
  · simp
  · exact le_rfl

private theorem different (hc : c.stationary = false) {j : ℕ} (hj : 0 < j)
    (hs : ∀ x ∈ special j, x.2 = [] ∧ (step j x).2 = []) (x : X) :
    step 0 x ≠ step j x := by
  have hz : x ∉ special 0 := fun h ↦ Nat.not_lt_zero _ (special_old h).1
  have hr (i) : ¬ reserved i x := by simp [reserved, hc]
  by_cases h : x ∈ special j
  · obtain ⟨he, hn⟩ := hs x h
    intro heq
    rw [← heq, step_free ⟨hz, by simp [he], hr _⟩] at hn
    simp [add] at hn
  intro he
  by_cases hx : x.2.head? = some 0
  · have hh := shorter hz hx
    rw [he, step_free ⟨h, by simp [hx, hj.ne], hr _⟩] at hh
    simp [add] at hh
  rw [step_free ⟨hz, hx, hr _⟩] at he
  by_cases hy : x.2.head? = some j
  · have hh := shorter h hy
    rw [← he] at hh
    simp [add] at hh
  rw [step_free ⟨h, hy, hr _⟩] at he
  exact hj.ne (List.cons.inj (congrArg Prod.snd he)).1

/-- There is a homeomorphism without a fixed point. -/
theorem not_homeomorphismFixedPointProperty (hc : c.stationary = false) :
    ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨j, hj, hs⟩ := root_generator
  let f := action ⟨_, Set.mem_range_self [0, j]⟩
  intro h
  obtain ⟨x, hx⟩ := h.out f
  change step 0 (step j x) = x at hx
  exact different hc hj hs x ((congrArg (step 0) hx).symm.trans (involutive 0 _))

private theorem long_word {j : ℕ} (hj : 0 < j) (n : ℕ) :
    ∃ l : List ℕ, l.length = 2 * n ∧ l.head? ≠ some j ∧
      ((fun x ↦ step 0 (step j x))^[n] (root (j + 1))) = (j + 1, l) := by
  induction n with
  | zero => exact ⟨[], rfl, by simp, rfl⟩
  | succ n ih =>
    obtain ⟨l, hl, hh, he⟩ := ih
    refine ⟨0 :: j :: l, by simp [hl, Nat.mul_add], by simp [hj.ne], ?_⟩
    rw [iterate_succ_apply', he]
    have hf : free j (j + 1, l) :=
      ⟨fun h ↦ (Nat.not_lt_of_ge (Nat.le_succ j)) (special_old h).1, hh, by simp [reserved]⟩
    have hf' : free 0 (add j (j + 1, l)) :=
      ⟨fun h ↦ Nat.not_lt_zero _ (special_old h).1, by simp [add, hj.ne'],
        by simp [reserved, add]⟩
    exact (congrArg (step 0) (step_free hf)).trans (step_free hf')

/-- The homeomorphism group is not torsion. -/
theorem not_torsionHomeomorphismGroup : ¬ TorsionHomeomorphismGroup X := by
  obtain ⟨j, hj, -⟩ := root_generator
  let f := action ⟨_, Set.mem_range_self [0, j]⟩
  intro h
  obtain ⟨n, hn, he⟩ := h.out f
  obtain ⟨l, hl, -, hh⟩ := long_word hj n
  have hu : (j + 1, l) = root (j + 1) :=
    hh.symm.trans (congrFun he (root (j + 1)))
  have hh' : l = [] := congrArg Prod.snd hu
  rw [hh', List.length_nil] at hl
  omega

private theorem fixed_off_anchors (hc : c.stationary = true) (g : G) :
    ∃ x ∉ anchors, g.val x = x := by
  obtain ⟨l, hl⟩ := g.prop
  obtain ⟨j, hj⟩ := l.finite_toSet.bddAbove
  let x : X := (0, [j, j])
  have hfixed (i : ℕ) (hi : i ≤ j) : step i x = x := by
    have hs : x ∉ special i := fun h ↦ hi.not_gt ((special_old h).2 j (by simp [x]))
    have hr : reserved i x := ⟨hc, j, hi, rfl⟩
    rw [step, ite_eq_right hs, ite_eq_left hr]
    split
    · rename_i he
      have hij : j = i := Option.some.inj he
      subst i
      simp [free, x]
    · rfl
  refine ⟨x, ?_, ?_⟩
  · intro hx
    obtain ⟨n, -, hn⟩ := Finset.mem_image.mp hx
    simp [root, x] at hn
  · rw [← hl]
    clear hl
    induction l with
    | nil => rfl
    | cons i l ih =>
      rw [run_cons, ih (fun _ h ↦ hj (List.mem_cons_of_mem _ h))]
      exact hfixed i (hj List.mem_cons_self)

/-- In the action with reserved vertices every homeomorphism has a fixed point. -/
theorem homeomorphismFixedPointProperty (hc : c.stationary = true) :
    HomeomorphismFixedPointProperty X := by
  constructor
  intro f
  obtain ⟨g, hg⟩ := normalize_anchors f.toEquiv (good_image f.continuous)
    (good_image f.symm.continuous)
  let p := f.trans (action g)
  obtain ⟨x, hx, he⟩ := fixed_off_anchors hc g
  have hi := identity_off p.toEquiv (good_image p.continuous) (good_image p.symm.continuous)
    hg x hx
  exact ⟨x, g.val.injective (hi.trans he.symm)⟩

end TopologyByExample.PairAction
