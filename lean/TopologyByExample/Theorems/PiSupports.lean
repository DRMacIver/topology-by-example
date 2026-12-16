/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotone

/-!
# Supports of unbounded inverse stars

A set of centers supports a point when neighborhoods reaching it have
arbitrarily large ranks at every depth. Selecting the first support
available at some nearby center splits the supported locus into
relatively clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X] [LinearOrder ι]

/-- Points reached at every depth by centers in the given set of arbitrarily high rank. -/
def Support (W : X → ℕ → Set X) (f : X → ι) (S : Set X) : Set X :=
  {x | ∀ n i, ∃ y ∈ S, i < f y ∧ x ∈ W y n}

variable (W : X → ℕ → Set X) (f : X → ι)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

omit [TopologicalSpace X] in
include hr hcross in
private theorem support_up {S : Set X} {x y : X} (hx : x ∈ Support W f S)
    (hy : x ∈ W y 1) : y ∈ Support W f S := by
  intro n i
  obtain ⟨z, hz, he, hz'⟩ := hx (n + 1) (max i (f y))
  exact ⟨z, hz, (max_lt_iff.mp he).1,
    (hcross _ _ _ 0 n hy hz').resolve_right fun h ↦ (max_lt_iff.mp he).2.not_ge (hr _ _ h)⟩

include ho hr hcross in
/-- The support of any family of centers is closed. -/
theorem isClosed_support (S : Set X) : IsClosed (Support W f S) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
  exact support_up W f hr hcross hy' hy

omit [TopologicalSpace X] in
include ha hr hcross in
private theorem move_witness {S : Set X} {x y z : X} (hx : x ∈ Support W f univ)
    (hy : x ∈ W y 1) (hz : y ∈ W z 1) (hs : z ∈ Support W f S) :
    ∃ t ∈ Support W f S, x ∈ W t 1 := by
  obtain ⟨t, -, he, ht⟩ := hx 3 (max (f y) (f z))
  have hyt := (hcross _ _ _ 0 2 hy ht).resolve_right fun h ↦
    (max_lt_iff.mp he).1.not_ge (hr _ _ h)
  have hzt := (hcross _ _ _ 0 1 hz hyt).resolve_right fun h ↦
    (max_lt_iff.mp he).2.not_ge (hr _ _ h)
  exact ⟨t, support_up W f hr hcross hs hzt, ha t (by decide : 1 ≤ 3) ht⟩

/-- Combine closed shrinkings of individual supports so that after their
removal the remaining centers have bounded rank at some depth at every point. -/
theorem close_supports (U : ι → Set X)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hs : ∀ x ∈ Support W f univ, ∃ S, x ∈ Support W f S ∧ ∃ F : ι → Set X,
      (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ z ∈ Support W f S, ∃ i, z ∈ F i) :
    ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
      ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F k) → x ∈ W y n → f y ≤ i := by
  classical
  let A := Support W f univ
  choose S hS F hF hcov using fun a : A ↦ hs a a.property
  let B (a : A) := Support W f (S a)
  let O (a : A) := ⋃ z ∈ B a, W z 1
  have hop (a : A) : IsOpen (O a) :=
    isOpen_iUnion fun z ↦ isOpen_iUnion fun _ ↦ (ho z 1).1
  have hbo (a : A) : B a ⊆ O a := fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, (ho z 1).2⟩
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  let L (x : X) := {a : A | x ∈ O a}
  let G (i : ι) := {x | ∃ a : A, x ∈ B a ∧ x ∈ F a i ∧ ∀ b ∈ L x, ¬ WellOrderingRel b a}
  refine ⟨G, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨y, hy, a, hya, -, -⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
    have hl : (L x).Nonempty := ⟨a, hbo a (support_up W f hr hcross hya hy)⟩
    let b := wf.min _ hl
    have hb : x ∈ O b := wf.min_mem _ hl
    have hm : ∀ c ∈ L x, ¬ WellOrderingRel c b := fun c hc ↦ wf.not_lt_min _ hc
    have he : x ∈ B b ∩ F b i := by
      apply ((isClosed_support W f ho hr hcross (S b)).inter (hF b i).1).closure_subset
      refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
      obtain ⟨w, ⟨⟨hwv, hwo⟩, hww⟩, c, hwc, hwf, hmin⟩ := mem_closure_iff.mp hx _
        ((hv.inter (hop b)).inter (ho x 1).1) ⟨⟨hxv, hb⟩, (ho x 1).2⟩
      have hxc := hbo c (support_up W f hr hcross hwc hww)
      have eq : c = b := by
        rcases trichotomous_of WellOrderingRel c b with h|h|h
        · exact (hm c hxc h).elim
        · exact h
        · exact (hmin b hwo h).elim
      subst c
      exact ⟨w, hwv, hwc, hwf⟩
    exact ⟨b, he.1, he.2, hm⟩
  · rintro x ⟨a, -, hx, -⟩
    exact (hF a i).2 hx
  · intro x
    by_cases hx : x ∈ A
    · have hl : (L x).Nonempty := ⟨⟨x, hx⟩, hbo _ (hS ⟨x, hx⟩)⟩
      let a := wf.min _ hl
      obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp (show x ∈ O a from wf.min_mem _ hl)
      refine ⟨2, f z, fun y hy hxy ↦ le_of_not_gt fun h ↦ ?_⟩
      have hzy := (hcross _ _ _ 0 1 hzx hxy).resolve_right fun he ↦ h.not_ge (hr _ _ he)
      have hya := support_up W f hr hcross hz hzy
      obtain ⟨i, hi⟩ := hcov a y hya
      refine hy i ⟨a, hya, hi, fun b hb ↦ wf.not_lt_min _ ?_⟩
      obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (show y ∈ O b from hb)
      obtain ⟨s, hsb, hsx⟩ := move_witness W f ha hr hcross hx (ha y (by decide : 1 ≤ 2) hxy)
        ht' ht
      exact mem_iUnion₂.mpr ⟨s, hsb, hsx⟩
    · unfold A Support at hx
      simp only [mem_ofPred_eq, mem_univ, true_and] at hx
      push Not at hx
      obtain ⟨n, i, hi⟩ := hx
      exact ⟨n, i, fun y _ hy ↦ le_of_not_gt fun h ↦ hi y h hy⟩

end TopologyByExample.MonotoneCover
