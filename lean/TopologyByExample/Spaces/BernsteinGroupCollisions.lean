/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupSigma

/-!
# Countably many affine coincidences on a sigma connected space

Two distinct scalar-affine functions can agree at at most one
point. A disjoint countable closed cover of a nonempty sigma
connected space has a member containing every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A scalar-affine function is determined by its values at any
two distinct points. -/
theorem two_point {x y b c : V} {q r : ℝ} (hne : x ≠ y)
    (hx : q • x + b = r • x + c) (hy : q • y + b = r • y + c) :
    q = r ∧ b = c := by
  have hq : q = r := by
    apply smul_left_injective ℝ (sub_ne_zero.mpr hne)
    change q • (x - y) = r • (x - y)
    rw [smul_sub, smul_sub, ← add_sub_add_right_eq_sub (q • x) (q • y) b, hx, hy,
      add_sub_add_right_eq_sub]
  exact ⟨hq, add_left_cancel (hq ▸ hx)⟩

/-- Restricting to a countable list of intercepts and rational slopes
leaves at most countably many points of ambiguity. -/
theorem collisions {B : Set V} (hb : B.Countable) :
    ∃ C : Set V, C.Countable ∧
      ∀ x ∉ C, Injective (fun i : ℚ × B ↦ (i.1 : ℝ) • x + i.2.val) := by
  have : Countable B := hb.to_subtype
  let I := ℚ × B
  let J := {p : I × I // p.1 ≠ p.2}
  let g (x : V) (i : I) := (i.1 : ℝ) • x + i.2.val
  let D (p : J) := {x | g x p.val.1 = g x p.val.2}
  have hd (p : J) : (D p).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    by_contra hn
    obtain ⟨hq, he⟩ := two_point hn (show g x p.val.1 = g x p.val.2 from hx) hy
    exact p.property (Prod.ext (Rat.cast_injective hq) (Subtype.ext he))
  refine ⟨⋃ p, D p, countable_iUnion hd, fun x hx i j he ↦ ?_⟩
  by_contra hn
  exact hx (mem_iUnion.mpr ⟨⟨(i, j), hn⟩, he⟩)

/-- A disjoint countable closed cover of a nonempty sigma connected
space has only one nonempty member. -/
theorem unique_label {I Y : Type} [Countable I] [TopologicalSpace Y] [Nonempty Y]
    (h : RadialMore.SigmaConnected Y) (F : I → Set Y) (hc : ∀ i, IsClosed (F i))
    (hu : ∀ x, ∃! i, x ∈ F i) : ∃ i, ∀ x, x ∈ F i := by
  choose f hf he using hu
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat I
  have closed (n) : IsClosed {x | (g ∘ f) x = n} := by
    by_cases hn : n ∈ range g
    · obtain ⟨i, rfl⟩ := hn
      have eqv : {x | (g ∘ f) x = g i} = F i := by
        ext x
        exact ⟨fun hx ↦ hg hx ▸ hf x, fun hx ↦ congrArg g (he x i hx).symm⟩
      exact eqv.symm ▸ hc i
    · have eqv : {x | (g ∘ f) x = n} = ∅ :=
        eq_empty_iff_forall_notMem.mpr fun x hx ↦ hn ⟨f x, hx⟩
      rw [eqv]
      exact isClosed_empty
  obtain ⟨y⟩ : Nonempty Y := inferInstance
  exact ⟨f y, fun x ↦ hg (h.out _ closed x y) ▸ hf x⟩

end TopologyByExample.BernsteinGroup
