/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionLimits

/-!
# Uniformly small oscillation on pseudocompact products

We adapt the compact-product argument of the compact Ellis theorem. In place
of cluster points in the first factor we use continuous pointwise limits of
sections. In the second factor only countably many sections, including that
limit, have to converge simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PseudocompactSpace Y]
  (f : X → Y → ℝ) (hx : ∀ y, Continuous (fun x ↦ f x y)) (hy : ∀ x, Continuous (f x))

include hx hy in
private theorem find_pair
    (bad : ¬∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ a ∈ U, ∀ b ∈ U, ∀ y, dist (f a y) (f b y) < 1)
    (U : Set X) (hU : IsOpen U) (hne : U.Nonempty) (F : Finset X) :
    ∃ p : Y × Y, (∀ x ∈ F, dist (f x p.1) (f x p.2) < 1 / 8) ∧
      ∃ a ∈ U, 1 / 4 < dist (f a p.1) (f a p.2) := by
  by_contra! h
  let e (z : Y) (x : F) := f x.val z
  have hk := compact_range (show Continuous e from continuous_pi fun x ↦ hy x.val)
  let V (y : Y) := ⋂ x : F, {v : F → ℝ | dist (v x) (f x.val y) < 1 / 8}
  have ho (y : Y) : IsOpen (V y) := isOpen_iInter_of_finite fun x ↦
    isOpen_lt ((continuous_apply x).dist continuous_const) continuous_const
  have cover : range e ⊆ ⋃ y, V y := by
    rintro _ ⟨z, rfl⟩
    exact mem_iUnion.mpr ⟨z, mem_iInter.mpr fun x ↦ by simp [e]⟩
  obtain ⟨T, hT⟩ := hk.elim_finite_subcover V ho cover
  obtain ⟨c, hc⟩ := hne
  let W := U ∩ ⋂ y ∈ T, {x | dist (f x y) (f c y) < 1 / 8}
  have hW : IsOpen W := hU.inter (isOpen_biInter_finset fun y _ ↦
    isOpen_lt ((hx y).dist continuous_const) continuous_const)
  apply bad
  refine ⟨W, hW, ⟨c, hc, mem_iInter₂.mpr fun y _ ↦ by simp⟩, ?_⟩
  intro a ha b hb z
  obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (hT (mem_range_self z))
  have h' := h (z, y) (fun x hx ↦ mem_iInter.mp hzy ⟨x, hx⟩)
  have ha' : dist (f a y) (f c y) < 1 / 8 := mem_iInter₂.mp ha.2 y hyt
  have hb' : dist (f b y) (f c y) < 1 / 8 := mem_iInter₂.mp hb.2 y hyt
  have haz : dist (f a z) (f a y) ≤ 1 / 4 := h' a ha.1
  have hbz : dist (f b z) (f b y) ≤ 1 / 4 := h' b hb.1
  linarith [dist_triangle_right (f a z) (f b z) (f c y),
    dist_triangle (f a z) (f a y) (f c y), dist_triangle (f b z) (f b y) (f c y)]

include hx hy in
/-- On some nonempty open set the sections differ by less than one
at every point of the second factor, uniformly in the choice of that point. -/
theorem small_product [PseudocompactSpace X] [Nonempty X] (ht : TraceHypothesis Y) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ a ∈ U, ∀ b ∈ U, ∀ y, dist (f a y) (f b y) < 1 := by
  classical
  by_contra bad
  let S := {U : Set X // IsOpen U ∧ U.Nonempty} × Finset X
  have step (s : S) : ∃ (t : S) (x : X) (p : Y × Y),
      x ∈ s.1.val ∧ t.1.val ⊆ s.1.val ∧ x ∈ t.2 ∧ s.2 ⊆ t.2 ∧
      (∀ a ∈ s.2, dist (f a p.1) (f a p.2) < 1 / 8) ∧
      ∀ a ∈ t.1.val, 1 / 4 < dist (f a p.1) (f a p.2) := by
    obtain ⟨p, hp, a, ha, h⟩ := find_pair f hx hy bad _ s.1.property.1 s.1.property.2 s.2
    let V := s.1.val ∩ {z | 1 / 4 < dist (f z p.1) (f z p.2)}
    have ho : IsOpen V := s.1.property.1.inter
      (isOpen_lt continuous_const ((hx p.1).dist (hx p.2)))
    exact ⟨(⟨V, ho, a, ha, h⟩, insert a s.2), a, p, ha, inter_subset_left,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, hp, fun _ hz ↦ hz.2⟩
  choose next a p h using step
  let s : ℕ → S := Nat.rec (⟨univ, isOpen_univ, univ_nonempty⟩, ∅) (fun _ ↦ next)
  have hU : Antitone (fun n ↦ (s n).1.val) := antitone_nat_of_succ_le fun n ↦ (h (s n)).2.1
  have hF : Monotone (fun n ↦ (s n).2) := monotone_nat_of_le_succ fun n ↦ (h (s n)).2.2.2.1
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have hu : (u : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨g, hg, ht'⟩ := continuous_limit ht u (a ∘ s) f hx hy
  let k : Option ℕ → Y → ℝ
    | none => g
    | some n => f (a (s n))
  have hk : ∀ i, Continuous (k i)
    | none => hg
    | some n => hy _
  obtain ⟨y, h₁⟩ := realize u (fun n ↦ (p (s n)).1) k hk
  obtain ⟨z, h₂⟩ := realize u (fun n ↦ (p (s n)).2) k hk
  have low : dist (g y) (g z) ≤ 1 / 8 := by
    refine le_of_tendsto ((ht' y).dist (ht' z)) (Eventually.of_forall fun n ↦ ?_)
    refine le_of_tendsto ((h₁ (some n)).dist (h₂ (some n)))
      ((eventually_ge_atTop (n + 1)).filter_mono hu |>.mono fun m hm ↦ ?_)
    exact ((h (s m)).2.2.2.2.1 _ (hF hm (h (s n)).2.2.1)).le
  have high : 1 / 4 ≤ dist (g y) (g z) := by
    refine ge_of_tendsto ((h₁ none).dist (h₂ none)) (Eventually.of_forall fun n ↦ ?_)
    refine ge_of_tendsto ((ht' (p (s n)).1).dist (ht' (p (s n)).2))
      ((eventually_ge_atTop (n + 1)).filter_mono hu |>.mono fun m hm ↦ ?_)
    exact ((h (s n)).2.2.2.2.2 _ (hU hm (h (s m)).1)).le
  linarith

end TopologyByExample.Alpha.SemitopologicalGroups
