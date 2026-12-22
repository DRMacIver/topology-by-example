/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.BiconnectedT0

/-!
# A biconnected space that is not `T₀` is extremally disconnected

A biconnected space that is not `T₀` has at most three points
(`TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0`), two of which, `a ≠ b`, are
inseparable. Suppose two nonempty open sets `U` and `V` were disjoint. They cannot cover the space,
which is preconnected, so there are points `x ∈ U`, `y ∈ V` and `d ∉ U ∪ V`; any two of them are
separated by `U` or `V`. Adding `a`, or `b` if `a` is one of `x, y, d`, gives four distinct points,
which is impossible. So any two nonempty open sets meet, the closure of every nonempty open set is
the whole space, and the space is extremally disconnected.

The declarations are in the namespace `TopologyByExample.BiconnectedNonT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedNonT0

variable {X : Type*} [TopologicalSpace X]

/-- Four pairwise distinct points cannot all lie among three given points. -/
theorem not_four_of_three_cover {Y : Type*} {u v w : Y} (hcov : ∀ e : Y, e = u ∨ e = v ∨ e = w)
    {p₁ p₂ p₃ p₄ : Y} (h12 : p₁ ≠ p₂) (h13 : p₁ ≠ p₃) (h14 : p₁ ≠ p₄) (h23 : p₂ ≠ p₃)
    (h24 : p₂ ≠ p₄) (h34 : p₃ ≠ p₄) : False := by
  rcases hcov p₁ with rfl | rfl | rfl <;> rcases hcov p₂ with rfl | rfl | rfl <;>
    rcases hcov p₃ with rfl | rfl | rfl <;> rcases hcov p₄ with rfl | rfl | rfl <;>
    simp_all

/-- In a biconnected space that is not `T₀`, any two nonempty open sets meet. -/
theorem inter_nonempty [BiconnectedSpace X] (h : ¬T0Space X) {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty) : (U ∩ V).Nonempty := by
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  obtain ⟨u, v, w, hcov⟩ := BiconnectedSpace.exists_three_cover_of_not_t0 h
  have hn : ¬∀ a b : X, Inseparable a b → a = b := by
    simpa only [← t0Space_iff_inseparable] using h
  push Not at hn
  obtain ⟨a, b, hab, hne⟩ := hn
  obtain ⟨x, hx⟩ := hUn
  obtain ⟨y, hy⟩ := hVn
  have hyU : y ∉ U := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) y ⟨h, hy⟩
  have hxV : x ∉ V := fun h ↦ (eq_empty_iff_forall_notMem.1 hUV) x ⟨hx, h⟩
  obtain ⟨d, hd⟩ : ∃ d, d ∉ U ∪ V := by
    by_contra! hall
    obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV (fun z _ ↦ hall z) ⟨x, trivial, hx⟩
      ⟨y, trivial, hy⟩
    exact (eq_empty_iff_forall_notMem.1 hUV) z hz
  have hdU : d ∉ U := fun h ↦ hd (Or.inl h)
  have hdV : d ∉ V := fun h ↦ hd (Or.inr h)
  have hxy : x ≠ y := by rintro rfl; exact hyU hx
  have hxd : x ≠ d := by rintro rfl; exact hdU hx
  have hyd : y ≠ d := by rintro rfl; exact hdV hy
  have key : ∀ p q : X, Inseparable p q → p ∈ ({x, y, d} : Set X) →
      q ∈ ({x, y, d} : Set X) → p = q := by
    intro p q hpq hp hq
    have h1 := hpq.mem_open_iff hU
    have h2 := hpq.mem_open_iff hV
    rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;> tauto
  by_cases ha : a ∈ ({x, y, d} : Set X)
  · have hb : b ∉ ({x, y, d} : Set X) := fun hb ↦ hne (key a b hab ha hb)
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hb
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm hb.1) hyd (Ne.symm hb.2.1)
      (Ne.symm hb.2.2)
  · simp only [mem_insert_iff, mem_singleton_iff, not_or] at ha
    exact not_four_of_three_cover hcov hxy hxd (Ne.symm ha.1) hyd (Ne.symm ha.2.1)
      (Ne.symm ha.2.2)

/-- A biconnected space that is not `T₀` is hyperconnected (`PreirreducibleSpace`). -/
theorem preirreducibleSpace [BiconnectedSpace X] (h : ¬T0Space X) :
    PreirreducibleSpace X where
  isPreirreducible_univ U V hU hV hUn hVn := by
    obtain ⟨z, hzU, hzV⟩ := inter_nonempty h hU hV (hUn.mono inter_subset_right)
      (hVn.mono inter_subset_right)
    exact ⟨z, trivial, hzU, hzV⟩

/-- A biconnected space that is not `T₀` is extremally disconnected. -/
theorem extremallyDisconnected [BiconnectedSpace X] (h : ¬T0Space X) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUn
  · simp
  convert isOpen_univ
  refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun V hV hz ↦ ?_
  rw [inter_comm]
  exact inter_nonempty h hU hV hUn ⟨z, hz⟩

end TopologyByExample.BiconnectedNonT0
