/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Chain

/-!
# Filling a cycle through a sequence of maps

Between two successive images of each ordered simplex, insert a prism.
Its boundary consists of the two ends and the prisms on the boundary.
Over a cycle the latter cancel. A final cone fills the constant image.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type}

/-- The elementary prism on an ordered simplex between two vertex maps. -/
def prism (f g : α → α) : List α → List (List α)
  | [] => []
  | x :: l => (f x :: g x :: l.map g) :: (prism f g l).map (List.cons (f x))

private theorem prism_head (f g : α → α) (x : α) (l : List α) (h : List α → ZMod 2) :
    pair (prism f g (x :: l)) h =
      h (f x :: g x :: l.map g) + pair (prism f g l) (fun t ↦ h (f x :: t)) := by
  simp [prism, pair, Function.comp_def]

private theorem prism_stokes (f g : α → α) (l : List α) (h : List α → ZMod 2) :
    pair (prism f g l) (cob h) + cob (fun t ↦ pair (prism f g t) h) l =
      h (l.map f) + h (l.map g) := by
  induction l generalizing h with
  | nil => simp [cob, prism, faces, pair, ZModModule.add_self]
  | cons x l ih =>
    specialize ih (fun t ↦ h (f x :: t))
    rw [prism_head, cob_head, cob_head]
    simp only [prism_head, cob_head, pair_plus, cob_plus, List.map_cons]
    rw [cob_map (fun t ↦ h (f x :: g x :: t)) g l]
    linear_combination (norm := abel) ih +
      ZModModule.add_self (pair (prism f g l) h) +
      ZModModule.add_self (cob (fun t ↦ h (f x :: g x :: t.map g)) l) +
      ZModModule.add_self (h (f x :: l.map g))

/-- Prisms between successive images of a chain. -/
def walk (H : ℕ → α → α) (c : List (List α)) : ℕ → List (List α)
  | 0 => []
  | k + 1 => walk H c k ++ c.flatMap (prism (H k) (H (k + 1)))

private theorem walk_boundary (H : ℕ → α → α) (c : List (List α))
    (hc : ∀ h, pair c (cob h) = 0) (k : ℕ) (h : List α → ZMod 2) :
    pair (walk H c k) (cob h) =
      pair c (fun l ↦ h (l.map (H 0))) + pair c (fun l ↦ h (l.map (H k))) := by
  induction k with
  | zero => rw [ZModModule.add_self]; rfl
  | succ k ih =>
    have hs : pair (c.flatMap (prism (H k) (H (k + 1)))) (cob h) =
        pair c (fun l ↦ h (l.map (H k))) + pair c (fun l ↦ h (l.map (H (k + 1)))) := by
      rw [pair_flat]
      change pair c _ = _
      rw [← add_zero (pair c _), ← hc (fun t ↦ pair (prism (H k) (H (k + 1)) t) h),
        ← pair_plus]
      simp_rw [prism_stokes]
      exact pair_plus ..
    rw [walk, pair_append, ih, hs, add_assoc, ← add_assoc (pair c (fun l ↦ h (l.map (H k)))),
      ZModModule.add_self, zero_add]

/-- Contract a chain through `K` stages and cone off its final image. -/
def fill (H : ℕ → α → α) (v : α) (K : ℕ) (c : List (List α)) : List (List α) :=
  walk H c K ++ c.map (fun l ↦ v :: l.map (H K))

/-- A contraction fills every cycle. -/
theorem fill_boundary (H : ℕ → α → α) (v : α) (K : ℕ) (h₀ : H 0 = id)
    (c : List (List α)) (hc : ∀ h, pair c (cob h) = 0) (h : List α → ZMod 2) :
    pair (fill H v K c) (cob h) = pair c h := by
  rw [fill, pair_append, walk_boundary H c hc, pair_map]
  simp only [cob_head, cob_map, pair_plus, hc, h₀, List.map_id]
  rw [add_zero, add_assoc, ZModModule.add_self, add_zero]

private theorem mem_prism {f g : α → α} {l s : List α} (hs : s ∈ prism f g l)
    {x : α} (hx : x ∈ s) : ∃ a ∈ l, x = f a ∨ x = g a := by
  induction l generalizing s with
  | nil => simp [prism] at hs
  | cons a l ih =>
    rw [prism, List.mem_cons] at hs
    rcases hs with rfl | hs
    · simp only [List.mem_cons, List.mem_map] at hx
      rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
      · exact ⟨a, .head _, .inl rfl⟩
      · exact ⟨a, .head _, .inr rfl⟩
      · exact ⟨b, .tail _ hb, .inr rfl⟩
    · obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hs
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨a, .head _, .inl rfl⟩
      obtain ⟨b, hb, e⟩ := ih hw hx
      exact ⟨b, .tail _ hb, e⟩

private theorem mem_walk {H : ℕ → α → α} {c : List (List α)} {k : ℕ} {s : List α}
    (hs : s ∈ walk H c k) :
    ∃ t < k, ∃ l ∈ c, s ∈ prism (H t) (H (t + 1)) l := by
  induction k with
  | zero => simp [walk] at hs
  | succ k ih =>
    rw [walk, List.mem_append] at hs
    rcases hs with hs | hs
    · obtain ⟨t, ht, h⟩ := ih hs
      exact ⟨t, Nat.lt_succ_of_lt ht, h⟩
    · exact ⟨k, Nat.lt_succ_self k, List.mem_flatMap.mp hs⟩

/-- All vertices in a simplex of the filling come from one time step of one original
simplex, or are equal to the endpoint of the contraction. -/
theorem mem_fill {H : ℕ → α → α} {v : α} {K : ℕ} {c : List (List α)} {s : List α}
    (he : H K = fun _ ↦ v) (hs : s ∈ fill H v K c) :
    (∀ x ∈ s, x = v) ∨ ∃ t < K, ∃ l ∈ c, ∀ x ∈ s,
      ∃ a ∈ l, ∃ i : ℕ, t ≤ i ∧ i ≤ t + 1 ∧ x = H i a := by
  rcases List.mem_append.mp hs with hs | hs
  · obtain ⟨t, ht, l, hl, h⟩ := mem_walk hs
    right
    refine ⟨t, ht, l, hl, fun x hx ↦ ?_⟩
    obtain ⟨a, ha, hxa⟩ := mem_prism h hx
    rcases hxa with hxa | hxa
    · exact ⟨a, ha, t, le_rfl, Nat.le_succ _, hxa⟩
    · exact ⟨a, ha, t + 1, Nat.le_succ _, le_rfl, hxa⟩
  · obtain ⟨l, _, rfl⟩ := List.mem_map.mp hs
    left
    intro x hx
    rcases List.mem_cons.mp hx with e | hx
    · exact e
    · obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
      rw [he]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
