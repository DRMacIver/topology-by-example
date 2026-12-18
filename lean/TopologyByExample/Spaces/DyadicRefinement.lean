/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree

/-!
# Shrinking a neighbourhood within three adjacent vertices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

variable {F : Filter ℕ}

private inductive Reach (O : Set (Tree F)) (s : List ℕ) (n : ℤ) : List ℕ → ℤ → Prop
  | root : Reach O s n s n
  | step {t : List ℕ} {k m : ℤ} {i : ℕ} (prev : Reach O s n t k)
      (lo : 2 * k - 1 ≤ m) (hi : m ≤ 2 * k + 1) (inside : band O (i :: t) m) :
      Reach O s n (i :: t) m

private theorem children {O : Set (Tree F)} (ho : IsOpen O) {t : List ℕ} {k : ℤ}
    (h : band O t k) :
    ∀ᶠ i in F, ∀ m : ℤ, 2 * k - 1 ≤ m → m ≤ 2 * k + 1 →
      band O (i :: t) m := by
  have hl := ho.2 t (k - 1) (h _ le_rfl (by omega))
  have hc := ho.2 t k (h _ (by omega) (by omega))
  have hr := ho.2 t (k + 1) (h _ (by omega) le_rfl)
  filter_upwards [hl, hc, hr] with i h₁ h₂ h₃
  intro m hm hm' j hj hj'
  by_cases a : j < 2 * k - 1
  · exact h₁ j (by omega) (by omega)
  by_cases b : j > 2 * k + 1
  · exact h₃ j (by omega) (by omega)
  exact h₂ j (by omega) (by omega)

variable [Fact (F ≤ cofinite)]
/-- An open set containing three adjacent vertices contains the closure of an open
neighbourhood of the central vertex. -/
theorem shrink_band {O : Set (Tree F)} (ho : IsOpen O) (s : List ℕ) (n : ℤ)
    (hb : band O s n) :
    ∃ W : Set (Tree F), IsOpen W ∧ node s n ∈ W ∧ closure W ⊆ O := by
  let W : Set (Tree F) := {x | match x with
    | tip => False
    | node t k => Reach O s n t k}
  have inside {t k} (h : Reach O s n t k) : band O t k := by
    cases h with
    | root => exact hb
    | step _ _ _ hi => exact hi
  have hw : IsOpen W := by
    refine ⟨fun h ↦ False.elim h, fun t k hk ↦ ?_⟩
    exact (children ho (inside hk)).mono fun _ h m lo hi ↦
      Reach.step hk lo hi (h m lo hi)
  refine ⟨W, hw, Reach.root, ?_⟩
  let E : Set (Tree F) := {x | match x with
    | tip => True
    | node t k => band Wᶜ t k}
  have he : IsOpen E := by
    constructor
    · intro _
      obtain ⟨N, hn⟩ := exists_cut s n
      have above {t k} (h : Reach O s n t k) : cut N t + 2 ≤ k := by
        induction h with
        | root => exact hn
        | step prev lo hi h ih =>
          simp only [cut]
          omega
      refine ⟨N, ?_⟩
      rintro _ (rfl | ⟨t, k, rfl, hk⟩)
      · exact trivial
      change band Wᶜ t k
      intro m hm hm' h
      have := above (t := t) (k := m) h
      omega
    intro t k hk
    change band Wᶜ t k at hk
    have avoid : ∀ᶠ i in F, i ∉ s :=
      ‹Fact (F ≤ cofinite)›.out s.finite_toSet.eventually_cofinite_notMem
    filter_upwards [avoid] with i hi
    intro m lo hu
    change band Wᶜ (i :: t) m
    intro j hj hj' h
    change Reach O s n (i :: t) j at h
    cases h with
    | root => exact hi (by simp)
    | @step _ l _ _ prev _ _ _ => exact hk l (by omega) (by omega) prev
  have dis : Disjoint E W := by
    apply disjoint_left.mpr
    rintro (_ | ⟨t, k⟩) h hw'
    · exact hw'
    exact (show band Wᶜ t k from h) k (by omega) (by omega) hw'
  intro x hx
  by_contra hx'
  have hxe : x ∈ E := by
    cases x with
    | tip => exact trivial
    | node t k =>
      change band Wᶜ t k
      intro m lo hi h
      exact hx' (inside (t := t) (k := m) h k (by omega) (by omega))
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ he hxe
  exact disjoint_left.mp dis hy hy'

end TopologyByExample.DyadicTree
