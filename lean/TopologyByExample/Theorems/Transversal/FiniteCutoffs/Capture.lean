/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Tests
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Combining traces around a centre

If all free coordinates have a safe colour at the same centre, the
traces at increasing depths combine into one set passing every test.
Thus a failure of capture gives a countable family of coordinate fibres
covering the centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open ScaleSets

namespace Tests

variable {I Y C : Type} {T : Tests I Y} {s : ℕ → Set Y} {χ : Path → C} {c : C}
    {a : Set (I × Path)} {z : I → Path}

/-- The tails discard only finitely many points from any one trace. -/
private theorem retain {A : Set Y} (ha : T.Passes A) (hi : A.Infinite) (n : ℕ) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ m ≤ n, B ⊆ T.tail m := by
  let E := ⋃ m ∈ Iic n, A \ T.tail m
  have he : E.Finite := (finite_Iic n).biUnion fun m _ ↦ ha.1 m
  refine ⟨A \ E, sdiff_subset, hi.sdiff he, fun m hm x hx ↦ ?_⟩
  exact by_contra fun hn ↦ hx.2 (mem_iUnion₂.mpr ⟨m, hm, hx.1, hn⟩)

/-- Away from the limiting labels, each acceptance condition involves
only finitely many early traces. -/
private theorem gather {t : ℕ → Set Y} (ht : ∀ n, T.Passes (t n))
    (hp : ∀ n, ∀ y ∈ t n, T.label y ∈ prefixBox z n)
    (hl : ∀ n, ∀ y ∈ t n, ∀ i, y ∈ T.accept i (z i))
    (he : ∀ n, ∀ m ≤ n, t n ⊆ T.tail m) : T.Passes (⋃ n, t n) := by
  refine ⟨fun m ↦ ?_, fun i w ↦ ?_⟩
  · refine ((finite_Iio m).biUnion fun n _ ↦ (ht n).1 m).subset fun y hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy.1
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ hy.2 (he n m h hn), hn, hy.2⟩
  by_cases hw : z i = w
  · subst w
    refine ⟨0, fun y hy _ ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact hl n y hn i
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hw
  have ev (n) : ∀ᶠ l in atTop, ∀ y ∈ t n,
      (∀ j < l, T.label y i j = w j) → y ∈ T.accept i w := by
    obtain ⟨l, h⟩ := (ht n).2 i w
    exact (eventually_ge_atTop l).mono fun _ hn y hy h' ↦
      h y hy fun j hj ↦ h' j (hj.trans_le hn)
  obtain ⟨l, hkl, hev⟩ := ((eventually_gt_atTop k).and
    ((finite_Iic k).eventually_all.mpr fun n _ ↦ ev n)).exists
  refine ⟨l, fun y hy hw' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases le_or_gt n k with h | h
  · exact hev n h y hn hw'
  exact (hk ((hp n y hn i k h).symm.trans (hw' k hkl))).elim

/-- Infinite traces at increasing depths yield capture provided one
colour on the remaining coordinates is safe for all rows. -/
theorem capture (hs : ∀ r, T.Passes (s r)) (hc : T.Safe χ s c)
    (hz : z ∈ T.centres s a) (hf : ∀ i ∈ free a, χ (z i) = c) :
    ∃ A, T.Passes A ∧ Large s A := by
  have hlarge (n) : {r | (s r ∩ T.test a z n).Infinite}.Infinite := hz.2 n
  choose r hr hl using fun n ↦ (hlarge n).exists_gt n
  choose t ht hi he using fun n ↦
    retain ((hs (r n)).mono inter_subset_left) (hr n) n
  refine ⟨⋃ n, t n, gather (fun n ↦ (hs (r n)).mono ((ht n).trans inter_subset_left))
    (fun n _ hy ↦ (ht n hy).2.2) ?_ he, ?_⟩
  · intro n y hy i
    by_cases hi : i ∈ free a
    · exact hc i _ (hf i hi) (r n) (ht n hy).1
    have : ∃ w, (i, w) ∈ a := by_contra fun h ↦ hi fun w hw ↦ h ⟨w, hw⟩
    obtain ⟨w, hw⟩ := this
    rw [hz.1 i w hw]
    exact (ht n hy).2.1 i w hw
  apply infinite_iff_exists_gt.mpr
  intro n
  exact ⟨r n, (hi n).mono fun y hy ↦ ⟨(ht n hy).1, mem_iUnion.mpr ⟨n, hy⟩⟩, hl n⟩

/-- A countable list of further assignments suffices to reach all centres. -/
theorem cover [Finite I] (hχ : Rich χ) (hc : T.Safe χ s c) (hs : ∀ r, T.Passes (s r))
    (hn : ¬∃ A, T.Passes A ∧ Large s A) (a : Set (I × Path)) :
    ∃ E : Set Path, E.Countable ∧ ∀ z ∈ T.centres s a, ∃ i ∈ free a, z i ∈ E :=
  hχ.cover c closed_centres fun _ hz hf ↦ hn (capture hs hc hz hf)

end Tests

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
