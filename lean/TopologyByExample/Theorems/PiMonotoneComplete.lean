/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiInterleaving
public import TopologyByExample.Theorems.PiMonotoneReduction
public import TopologyByExample.Theorems.PiMonotoneStars
public import TopologyByExample.Theorems.PiMonotoneBounds

/-!
# Paracompactness of Dieudonné complete monotonically normal spaces

Group the points by the largest rank in their first inverse star cut, or
when that cut has no largest rank, by the union of all iterated cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem layers {K : Type} [Countable K] [Nonempty K]
    (U : ι → Set X) (P : K → ι → X → Prop) (hc : ∀ x, ∃ k i, P k i x)
    (hp : ∀ k i x, P k i x → ∃ O, IsOpen O ∧ x ∈ O ∧ O ⊆ U i ∧
      ∀ y ∈ O, ∀ j, P k j y → j = i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat K
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  choose O ho hx hs hj using hp
  let V (n : ℕ) (i : ι) := ⋃ (x : X) (h : P (e n) i x),
    m x (O (e n) i x h) ∩ O (e n) i x h
  refine refine_disjoint V (fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun h ↦
    (hm _ _ (ho _ _ _ h) (hx _ _ _ h)).1.inter (ho _ _ _ h)) ?_ ?_
    (fun n i ↦ iUnion_subset fun x ↦ iUnion_subset fun h ↦ inter_subset_right.trans (hs _ _ _ h))
  · intro x
    obtain ⟨k, i, hi⟩ := hc x
    obtain ⟨n, rfl⟩ := he k
    exact ⟨n, i, mem_iUnion₂.mpr ⟨x, hi, (hm _ _ (ho _ _ _ hi) (hx _ _ _ hi)).2, hx _ _ _ hi⟩⟩
  intro n i j hij
  apply disjoint_left.mpr
  intro z hi hj'
  obtain ⟨x, h, hzx, _⟩ := mem_iUnion₂.mp hi
  obtain ⟨y, g, hzy, _⟩ := mem_iUnion₂.mp hj'
  apply hij
  rcases cross _ _ (ho _ _ _ h) (hx _ _ _ h) _ _ (ho _ _ _ g) (hx _ _ _ g)
      ⟨z, hzx, hzy⟩ with hxy | hyx
  · exact hj _ _ _ g x hxy i h
  exact (hj _ _ _ h y hyx j g).symm

variable [LinearOrder ι]

private theorem assemble (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hr : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x))
    (stable : ∀ x, ∃ n : ℕ, ∀ y, x ∈ W y (n + 2) → r y ∈ D r W 1 x)
    (inc : ∀ x y, x ∈ W y 2 → D r W 1 x ⊆ D r W 1 y)
    (eq : ∀ x y, x ∈ W y 2 → r y ∈ D r W 1 x →
      (∀ i ∈ D r W 1 x, ∃ j ∈ D r W 1 x, i < j) →
      (⋃ j, D r W j x) = ⋃ j, D r W j y) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  classical
  let L (x : X) := ⋃ j, D r W j x
  let B (x : X) := D r W 1 x
  let A (x : X) (n : ℕ) := ∀ y, x ∈ W y (n + 2) → r y ∈ B x
  have pick (s : range L) : ∃ b : ℕ → ι, ∀ i ∈ s.val, ∃ j, i ≤ b j := by
    rcases s with ⟨_, x, rfl⟩
    choose b h using fun j ↦ hb j x
    exact ⟨b, fun i hi ↦ (mem_iUnion.mp hi).imp fun j hj ↦ h j hj⟩
  choose b h using pick
  let l (x : X) : range L := ⟨L x, mem_range_self x⟩
  let P : ℕ ⊕ (ℕ × ℕ) → ι → X → Prop
    | .inl n, i, x => A x n ∧ IsGreatest (B x) i
    | .inr (n, j), i, x => A x n ∧ (∀ a ∈ B x, ∃ c ∈ B x, a < c) ∧
      r x ≤ i ∧ i = b (l x) j
  apply layers U P
  · intro x
    obtain ⟨n, hn⟩ := stable x
    by_cases he : ∃ i, IsGreatest (B x) i
    · obtain ⟨i, hi⟩ := he
      exact ⟨.inl n, i, hn, hi⟩
    obtain ⟨j, hj⟩ := h (l x) (r x) (mem_iUnion.mpr ⟨0, by rw [D_zero]; exact le_rfl⟩)
    refine ⟨.inr (n, j), _, hn, fun a ha' ↦ ?_, hj, rfl⟩
    by_contra! hle
    exact he ⟨a, ha', fun _ hc ↦ hle _ hc⟩
  rintro (n | ⟨n, k⟩) i x hx
  · obtain ⟨hn, hi⟩ := (show A x n ∧ IsGreatest (B x) i from hx)
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi.1 (n + 2)
    rw [D_zero, mem_Iic] at hiz
    have hxi := hu (hi.2 (hn x (hw x _).2)) (hr x)
    refine ⟨W x 2 ∩ W z (n + 2) ∩ U i, ((hw x _).1.inter (hw z _).1).inter (ho _),
      ⟨⟨(hw x _).2, hz⟩, hxi⟩, inter_subset_right, ?_⟩
    rintro y ⟨⟨hy, hyz⟩, _⟩ j hyj
    obtain ⟨hm, hj⟩ := (show A y n ∧ IsGreatest (B y) j from hyj)
    exact le_antisymm (hi.2 (inc y x hy hj.1)) (hiz.trans (hj.2 (hm z hyz)))
  obtain ⟨_, _, hri, hbi⟩ := (show A x n ∧ _ ∧ _ ∧ _ from hx)
  refine ⟨W x (n + 2) ∩ U i, (hw x _).1.inter (ho _), ⟨(hw x _).2, hu hri (hr x)⟩,
    inter_subset_right, ?_⟩
  rintro y ⟨hy, _⟩ j hyj
  obtain ⟨hn, hl, _, hbj⟩ := (show A y n ∧ _ ∧ _ ∧ _ from hyj)
  have he : l y = l x := Subtype.ext (eq y x (ha x (by omega : 2 ≤ n + 2) hy) (hn x hy) hl)
  exact hbj.trans ((congrArg (fun s ↦ b s k) he).trans hbi.symm)

/-- Bounded iterated cuts suffice to refine an increasing cover locally finitely. -/
theorem refine_cuts [WellFoundedLT ι] (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x)) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  have he (x : X) (n : ℕ) := (hw x n).2
  have hle (x y : X) := hr y x
  refine assemble U hu ho W r ha hw hm hb (fun x ↦ ?_) (fun x y h ↦
    D_subset he hle cross 1 (ha y (by decide : 1 ≤ 2) h))
    (fun _ _ h hy hl ↦ interleave he hle cross ha h hy hl)
  obtain ⟨n, hn⟩ := D_stable ha r 0 x
  exact ⟨n, fun y hy ↦ hn (n + 2) (by omega) y hy (by rw [D_zero]; exact le_rfl)⟩

/-- A Dieudonné complete monotonically normal space is paracompact. -/
theorem paracompact [DieudonneCompleteSpace X] : ParacompactSpace X := by
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  apply paracompact_of_increasing
  intro I _ _ U hu ho hc
  obtain ⟨W, r, ha, cross, hr, hw, hm, hb⟩ := bounds U ho hc
  exact refine_cuts U hu ho W r ha cross hr hw hm hb

end TopologyByExample.MonotoneCover
