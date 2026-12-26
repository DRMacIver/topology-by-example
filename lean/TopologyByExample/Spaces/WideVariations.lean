/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidePackets

/-!
# Finite changes on countably many columns

Fix a height distinguishing the columns. For each of finitely many exceptional
columns prescribe opposite values on the two successors of its initial segment.
Interchanging these successors gives all changes to the exceptional bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- A test fixes bits on cones up to the specified height and leaves a finite
set of columns unconstrained. -/
structure Test (D : Set Column) (a : I) where
  /-- The constraints. -/
  p : Condition
  /-- The unconstrained columns. -/
  A : Finset Column
  /-- All these columns occur in the projection. -/
  sub : (A : Set Column) ⊆ D
  /-- The constraints are consistent. -/
  consistent : ∃ w, Realizes w p
  /-- The rules refer to cones meeting the prescribed columns. -/
  relevant : ∀ r ∈ p, r.ht ≤ a ∧ ∃ x ∈ D, x ∈ r.cone
  /-- The prescribed columns avoid all constraints. -/
  free : ∀ x ∈ A, ∀ r ∈ p, x ∉ r.cone

variable {D : Set Column} {a : I}

private theorem cone_of_cut {r : Rule} (hl : r.ht ≤ a) {z x : Column}
    (he : z ∩ Iio a = x ∩ Iio a) (hz : z ∈ r.cone) : x ∈ r.cone :=
  (cut_mono hl he.symm).trans hz

open Classical in
private def bit (a : I) (x : Column) : Bool := decide (a ∈ x)

private theorem seed (t : Test D a) : ∃ p : Seed, ∀ y, Realizes y p.val →
    Realizes y t.p ∧ ∀ x ∈ t.A, y x = bit a x ∧ y (toggle a x) = !(bit a x) := by
  classical
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨w, hw⟩ := t.consistent
  let g (x : Column) := bit a x
  let support := t.A ∪ t.A.image (toggle a)
  let f (x : Column) := if ∃ z ∈ t.A, x ∩ Iio a = z ∩ Iio a then g x else w x
  have fp : Realizes f (t.p ∪ lock b support g) := by
    intro r hr x hx
    rcases Finset.mem_union.mp hr with h | h
    · have hne : ¬ ∃ z ∈ t.A, x ∩ Iio a = z ∩ Iio a := by
        rintro ⟨z, hz, he⟩
        exact t.free z hz r h (cone_of_cut (t.relevant r h).1 he hx)
      exact (ite_eq_right hne).trans (hw r h x hx)
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp h
    have he : x ∩ Iio b = z ∩ Iio b := hx
    have hc : ∃ u ∈ t.A, x ∩ Iio a = u ∩ Iio a := by
      rcases Finset.mem_union.mp hz with h | h
      · exact ⟨z, h, cut_mono hb.le he⟩
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp h
      exact ⟨v, hv, (cut_mono hb.le he).trans (by
        ext i
        by_cases hi : i = a
        · simp [hi]
        simp [toggle, hi])⟩
    have ha : a ∈ x ↔ a ∈ z := by simpa [hb] using Set.ext_iff.mp he a
    change f x = g z
    simp only [f, ite_eq_left hc, g, bit, ha]
  refine ⟨⟨_, f, fp⟩, fun y hy ↦ ⟨fun r hr ↦ hy r (Finset.mem_union_left _ hr), ?_⟩⟩
  have hg : Realizes y (lock b support g) := fun r hr ↦ hy r (Finset.mem_union_right _ hr)
  intro x hx
  refine ⟨hg.agree x (Finset.mem_union_left _ hx), ?_⟩
  rw [hg.agree _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hx))]
  simp [g, bit, toggle]

open Classical in
/-- A single finite set of rows realizes all changes on the exceptional columns,
keeping the remaining columns of the projection fixed. -/
theorem Test.variations {m : Matrix} (h : m.HasVariations)
    (hd : InjOn (fun x : Column ↦ x ∩ Iio a) D) (t : Test D a) :
    ∃ y, Realizes y t.p ∧ ∃ V : Finset m.space, ∀ z : Row, ∃ v ∈ V, ∀ x ∈ D,
      v.val x = if x ∈ t.A then z x else y x := by
  classical
  obtain ⟨p, hp⟩ := seed t
  let F := lock a t.A (fun _ ↦ false)
  obtain ⟨y, hy, hu⟩ := h p a F
  obtain ⟨hr, hv⟩ := hp y hy
  let f (u : ↥F.powerset) : m.space :=
    ⟨y ∘ switch a u.val, hu _ (Finset.mem_powerset.mp u.property)⟩
  refine ⟨y, hr, Finset.univ.image f, fun z ↦ ?_⟩
  let B := t.A.filter fun x ↦ bit a x ≠ z x
  let u := lock a B (fun _ ↦ false)
  have hs : u ⊆ F := Finset.image_mono _ (Finset.filter_subset _ _)
  let U : ↥F.powerset := ⟨u, Finset.mem_powerset.mpr hs⟩
  refine ⟨f U, Finset.mem_image_of_mem _ (Finset.mem_univ _), fun x hx ↦ ?_⟩
  have hiff : (∃ r ∈ u, x ∩ Iio a = r.stem.val) ↔ x ∈ t.A ∧ bit a x ≠ z x := by
    constructor
    · rintro ⟨r, h, he⟩
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp h
      have hwb := Finset.mem_filter.mp hw
      have : x = w := hd hx (t.sub hwb.1) he
      exact this.symm ▸ hwb
    · intro h
      exact ⟨_, Finset.mem_image_of_mem _ (show x ∈ B from Finset.mem_filter.mpr h), rfl⟩
  change y (switch a u x) = _
  rw [switch]
  by_cases ha : x ∈ t.A
  · obtain ⟨hvx, hvt⟩ := hv x ha
    rw [ite_eq_left ha]
    by_cases he : bit a x = z x
    · rw [ite_eq_right (fun h ↦ (hiff.mp h).2 he), hvx, he]
    rw [ite_eq_left (hiff.mpr ⟨ha, he⟩), hvt]
    revert he
    cases bit a x <;> cases z x <;> decide
  rw [ite_eq_right (fun h ↦ ha (hiff.mp h).1), ite_eq_right ha]

/-- There are only countably many tests on a countable set of columns. -/
theorem countable_test (hd : D.Countable) (a : I) : Countable (Test D a) := by
  let rules := {r : Rule | r.ht ≤ a ∧ ∃ x ∈ D, x ∈ r.cone}
  have hc : rules.Countable := by
    refine ((((countable_Iic a).prod hd).prod (to_countable (univ : Set Bool))).image
      (fun t ↦ rule t.1.1 t.1.2 t.2)).mono ?_
    rintro ⟨b, t, c⟩ ⟨hb, x, hx, he⟩
    refine ⟨((b, x), c), ⟨⟨hb, hx⟩, mem_univ _⟩, ?_⟩
    change x ∩ Iio b = t.val at he
    simp only [rule, Rule.mk.injEq, true_and, and_true]
    exact Subtype.ext he
  let f (t : Test D a) := ((t.p : Set Rule), (t.A : Set Column))
  have hf : Function.Injective f := by
    rintro ⟨p, A, _, _, _, _⟩ ⟨q, B, _, _, _, _⟩ he
    simpa [f] using he
  apply countable_univ_iff.mp
  refine (((countable_ofPred_finite_subset hc).prod
    (countable_ofPred_finite_subset hd)).preimage hf).mono ?_
  exact fun t _ ↦ ⟨⟨t.p.finite_toSet, fun r hr ↦ t.relevant r hr⟩, t.A.finite_toSet, t.sub⟩

private theorem shadows (hd : InjOn (fun x : Column ↦ x ∩ Iio a) D)
    (p : Condition) :
    {x ∈ D | ∃ r ∈ p, a < r.ht ∧ ∃ z ∈ r.cone, z ∩ Iio a = x ∩ Iio a}.Finite := by
  let sh (r : Rule) := {x ∈ D | a < r.ht ∧ ∃ z ∈ r.cone, z ∩ Iio a = x ∩ Iio a}
  have h (r : Rule) : (sh r).Subsingleton := by
    rintro x ⟨hx, hr, z, hz, he⟩ y ⟨hy, _, w, hw, hw'⟩
    have eq : z ∩ Iio r.ht = w ∩ Iio r.ht := Eq.trans hz (Eq.symm hw)
    exact hd hx hy (he.symm.trans ((cut_mono hr.le eq).trans hw'))
  exact (p.finite_toSet.biUnion fun r _ ↦ (h r).finite).subset
    fun _ ⟨hx, r, hr, hs⟩ ↦ mem_iUnion₂.mpr ⟨r, hr, hx, hs⟩

/-- Each consistent condition has a test such that every lock avoiding the
exceptional columns and respecting the test is compatible with the condition. -/
theorem exists_compatible_test (hd : InjOn (fun x : Column ↦ x ∩ Iio a) D)
    {p : Condition} {w : Row} (hp : Realizes w p) :
    ∃ t : Test D a, ∀ y, Realizes y t.p → ∀ E : Finset Column, (E : Set Column) ⊆ D →
      (∀ x ∈ E, x ∉ t.A) → ∃ v, Realizes v p ∧ Realizes v (lock a E y) := by
  classical
  let P := p.filter fun r ↦ r.ht ≤ a ∧ ∃ x ∈ D, x ∈ r.cone
  let S := (shadows hd p).toFinset
  let A := S.filter fun x ↦ ∀ r ∈ P, x ∉ r.cone
  have hS (x) : x ∈ S ↔ x ∈ D ∧ ∃ r ∈ p, a < r.ht ∧
      ∃ z ∈ r.cone, z ∩ Iio a = x ∩ Iio a := Set.Finite.mem_toFinset _
  refine ⟨⟨P, A, fun x hx ↦ ((hS _).mp (Finset.mem_filter.mp hx).1).1,
    ⟨w, fun r hr ↦ hp r (Finset.mem_filter.mp hr).1⟩,
    fun r hr ↦ (Finset.mem_filter.mp hr).2, fun x hx ↦ (Finset.mem_filter.mp hx).2⟩,
    fun y hy E hE hA ↦ compatible (hd.mono hE) hp ?_⟩
  rintro r hr x hx ⟨z, hz, he⟩
  rcases le_or_gt r.ht a with h | h
  · have hxr := cone_of_cut h he hz
    exact hy r (Finset.mem_filter.mpr ⟨hr, h, x, hE hx, hxr⟩) x hxr
  have hxs : x ∈ S := (hS x).mpr ⟨hE hx, r, hr, h, z, hz, he⟩
  have hn : ¬ ∀ s ∈ P, x ∉ s.cone := fun hall ↦
    hA x hx (Finset.mem_filter.mpr ⟨hxs, hall⟩)
  push Not at hn
  obtain ⟨s, hs, hxs'⟩ := hn
  obtain ⟨hs', hl, _⟩ := Finset.mem_filter.mp hs
  exact (hy s hs x hxs').trans ((hp s hs' z (cone_of_cut hl he.symm hxs')).symm.trans
    (hp r hr z hz))

end TopologyByExample.WideLindelof
