/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealStars
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Clopen traces on the roots of real stars

Every clopen set has constant membership on the roots, but a
continuous real-valued map separates all the roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RealStars

open Node Leaf Space

variable {v : Bool}

private noncomputable def value : Space v → ℝ
  | node (root x) => x
  | node (arm e _) => e.y
  | leaf (single x) => x
  | leaf (row e _ _) => e.y

private theorem continuous_value : Continuous (value : Space v → ℝ) := by
  rw [continuous_def]
  intro U ho p hp
  cases p with
  | root x =>
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp ho x hp
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, ?_⟩
    intro l ha
    cases l with
    | single y =>
      have hy : x = y := ha.2
      subst y
      exact hp
    | row e c j =>
      cases c with
      | none => exact False.elim ha
      | some b =>
        obtain ⟨h, hd⟩ := (show x = e.atSide b ∧ n ≤ e.depth b from ha)
        subst x
        cases b with
        | false =>
          apply hb
          have hle : (n : ℝ) + 1 ≤ e.k + 1 := by
            have : n ≤ e.k := hd
            exact_mod_cast Nat.add_le_add_right this 1
          exact e.close.trans (lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hn)
        | true => exact hp
  | arm e b =>
    refine ⟨0, ?_⟩
    rintro (x | ⟨f, c, j⟩) ha
    · contradiction
    obtain rfl := (show e = f from ha.1)
    exact hp

private theorem arm_mem {U : Set (Space v)} (hu : IsClopen U) (e : Edge) (b : Bool)
    (h : ∀ j, leaf (row e (some b) j) ∈ U) : node (arm e b) ∈ U := by
  by_contra hn
  obtain ⟨n, hh⟩ := hu.1.isOpen_compl _ hn
  exact hh (row e (some b) n) ⟨rfl, .inr rfl, .inr le_rfl⟩ (h n)

private theorem trace_open {U : Set (Space v)} (hu : IsClopen U) :
    IsOpen ((node ∘ root) ⁻¹' U) := by
  refine Metric.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨k, hk⟩ := hu.2 (root x) hx
  refine ⟨1 / ((k : ℝ) + 1), by positivity, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨m, hm⟩ := hu.1.isOpen_compl (root y) hn
  let e : Edge := ⟨x, y, k, m, hy⟩
  have hl := arm_mem hu e false (fun j ↦ hk _ ⟨rfl, le_rfl⟩)
  have hr := arm_mem hu.compl e true (fun j ↦ hm _ ⟨rfl, le_rfl⟩)
  obtain ⟨n, hn⟩ := hu.2 _ hl
  obtain ⟨r, hr⟩ := hu.1.isOpen_compl _ hr
  exact hr (row e none (max n r)) ⟨rfl, .inl rfl, .inr (le_max_right _ _)⟩
    (hn _ ⟨rfl, .inl rfl, .inr (le_max_left _ _)⟩)

theorem not_stronglyZeroDimensional (v : Bool) : ¬ StronglyZeroDimensionalSpace (Space v) := by
  intro h
  let f : Space v → ℝ := value
  have hd : Disjoint (f ⁻¹' {0}) (f ⁻¹' {1}) := by
    exact disjoint_left.mpr fun x h₀ h₁ ↦ zero_ne_one
      ((show f x = 0 from h₀).symm.trans h₁)
  obtain ⟨U, hu, h₀, h₁⟩ := h.out _ _ ⟨f, continuous_value, rfl⟩
    ⟨fun x ↦ f x - 1, continuous_value.sub continuous_const, by ext; simp [sub_eq_zero]⟩ hd
  have hc : IsClopen ((node ∘ root) ⁻¹' U) :=
    ⟨isOpen_compl_iff.mp (trace_open hu.compl), trace_open hu⟩
  rcases isClopen_iff.mp hc with he | he
  · exact notMem_empty (0 : ℝ) (he.subset (h₀ (show node (root 0) ∈ f ⁻¹' {0} from rfl)))
  exact h₁ (show node (root 1) ∈ f ⁻¹' {1} from rfl) (he.symm.subset (mem_univ 1))

end TopologyByExample.RealStars
