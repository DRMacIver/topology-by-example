/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileRowSeparation
import Mathlib.Tactic

/-!
# Row filters and auxiliary columns

Each row filter requires arbitrarily high intervals and excludes countable
sets of columns or link targets. For the first space we include auxiliary
columns to realize all free ultrafilters on suitable infinite sets of rows.
If this ultrafilter is an average of columns of the other space, we link
the new column to all its contributing columns on sparse sets.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

namespace Family

@[expose] public section

/-- The labels of the ordinary columns on a specified side. -/
abbrev Tag (F : Family) (s : Bool) := {i : Column // i ∈ F.F ∧ i.side = s}

/-- The ultrafilters of the second family. -/
abbrev q (F : Family) (j : F.Tag true) := j.val.p

/-- An auxiliary column carries all the links needed at its endpoint. -/
structure Aux (F : Family) where
  /-- The ultrafilter assigned to this endpoint. -/
  p : Ultrafilter ℕ
  free : (p : Filter ℕ) ≤ cofinite
  /-- Upper ends of the row intervals. -/
  h : ℕ → ℕ
  /-- Countable support in the second family. -/
  H : Set (F.Tag true)
  count : H.Countable
  /-- The marked rows of this column. -/
  C : Set ℕ
  /-- The rows linked in each column of the second family. -/
  D : F.Tag true → Set ℕ
  small : ∀ j, ∀ m ∈ D j, j ∈ H
  gap : ∀ n ∈ C, ∀ j, ∀ m ∈ D j, n ≠ m → h n < m ∨ j.val.h m < n
  link : ∀ t : Ultrafilter (F.Tag true), (∃ T ∈ t, T.Countable) → p = t.bind F.q →
    C ∈ p ∧ {j | D j ∈ F.q j} ∈ t

end

variable (F : Family)

/-- Build an auxiliary column over a prescribed ultrafilter. -/
public theorem auxiliary {h : ℕ → ℕ} {S : Set ℕ} (hs : Spaced h S)
    {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite) (hm : S ∈ p) :
    ∃ a : Aux F, a.p = p ∧ a.h = h ∧ ∀ j ∈ a.H, S ∈ F.q j := by
  classical
  by_cases hu : ∃ t : Ultrafilter (F.Tag true), (∃ T ∈ t, T.Countable) ∧ p = t.bind F.q
  · obtain ⟨t, ⟨T, ht, hc⟩, rfl⟩ := hu
    let H := T ∩ {j | S ∈ F.q j}
    have hH : H ∈ t := inter_mem ht hm
    have hC : H.Countable := hc.mono inter_subset_left
    obtain ⟨D, hd, hsep⟩ := F.disjointize (hC.image Subtype.val) (by
      rintro _ ⟨i, -, rfl⟩
      exact i.property.1)
    let L (j : F.Tag true) := {m ∈ D j.val | m ∈ S ∧ j ∈ H}
    have hl (j) (hj : j ∈ H) : L j ∈ F.q j :=
      mem_of_superset (inter_mem (hd j.val ⟨j, hj, rfl⟩) hj.2) fun _ hn ↦ ⟨hn.1, hn.2, hj⟩
    let C := ⋃ j, L j
    have hm' : C ∈ t.bind F.q := by
      change {j | C ∈ F.q j} ∈ t
      exact mem_of_superset hH fun j hj ↦ mem_of_superset (hl j hj) (subset_iUnion L j)
    refine ⟨⟨_, hp, h, H, hC, C, L, fun _ _ hy ↦ hy.2.2, ?_, ?_⟩,
      rfl, rfl, fun _ hj ↦ hj.2⟩
    · intro n hn j m hm' he
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      rcases lt_or_gt_of_ne he with he' | he'
      · exact .inl (hs _ hi.2.1 _ hm'.2.1 he')
      have hx := hsep _ ⟨i, hi.2.2, rfl⟩ _ ⟨j, hm'.2.2, rfl⟩ n hi.1 m hm'.1
      exact .inr ((hx.resolve_left fun h' ↦ he h'.2).resolve_left
        (he'.le.trans (i.val.high n)).not_gt)
    · rintro v ⟨B, hb, hb'⟩ he
      refine ⟨hm', ?_⟩
      have hv := F.transfer Subtype.val Subtype.val hH hb hC hb'
        (fun i _ ↦ ⟨i.property.1, rfl⟩) (fun j _ ↦ j.property.1) he
      apply mem_of_superset hv
      rintro j ⟨i, hi, he'⟩
      obtain rfl : i = j := Subtype.ext he'
      exact hl i hi
  exact ⟨⟨p, hp, h, ∅, countable_empty, ∅, fun _ ↦ ∅, by simp, by simp,
    fun t ht he ↦ (hu ⟨t, ht, he⟩).elim⟩, rfl, rfl, by simp⟩


variable {I J : Type} (d : I → ℕ → ℕ) (H : I → Set J)

/-- The row filter may exclude countably many columns and link targets,
and require an arbitrary lower bound on the height at this row. -/
@[expose] public def rowFilter (n : ℕ) : Filter I where
  sets := {S | ∃ E : Set I, E.Countable ∧ ∃ Z : Set J, Z.Countable ∧ ∃ m : ℕ,
    ∀ i ∉ E, (∀ j ∈ H i, j ∉ Z) → m ≤ d i n → i ∈ S}
  univ_sets := ⟨∅, countable_empty, ∅, countable_empty, 0, by simp⟩
  sets_of_superset := by
    rintro _ _ ⟨E, he, Z, hz, m, hm⟩ hs
    exact ⟨E, he, Z, hz, m, fun i hi h h' ↦ hs (hm i hi h h')⟩
  inter_sets := by
    rintro _ _ ⟨E, he, Z, hz, m, hm⟩ ⟨D, hd, W, hw, k, hk⟩
    exact ⟨E ∪ D, he.union hd, Z ∪ W, hz.union hw, max m k, fun i hi h h' ↦
      ⟨hm i (fun he' ↦ hi (.inl he')) (fun j hj he' ↦ h j hj (.inl he'))
        (le_trans (le_max_left _ _) h'),
       hk i (fun he' ↦ hi (.inr he')) (fun j hj he' ↦ h j hj (.inr he'))
        (le_trans (le_max_right _ _) h')⟩⟩

/-- Combine all the countable exclusions and height requirements at once. -/
public theorem requirements (S : ℕ → Set I) (hs : ∀ n, S n ∈ rowFilter d H n) :
    ∃ E : Set I, E.Countable ∧ ∃ Z : Set J, Z.Countable ∧ ∃ h : ℕ → ℕ,
      ∀ i ∉ E, (∀ j ∈ H i, j ∉ Z) → (∀ n, h n ≤ d i n) → ∀ n, i ∈ S n := by
  change ∀ n, ∃ E : Set I, E.Countable ∧ ∃ Z : Set J, Z.Countable ∧ ∃ m : ℕ,
    ∀ i ∉ E, (∀ j ∈ H i, j ∉ Z) → m ≤ d i n → i ∈ S n at hs
  choose E he Z hz h hm using hs
  exact ⟨⋃ n, E n, countable_iUnion he, ⋃ n, Z n, countable_iUnion hz, h, fun i hi h' h'' n ↦
    hm n i (fun hu ↦ hi (mem_iUnion.mpr ⟨n, hu⟩))
      (fun j hj hu ↦ h' j hj (mem_iUnion.mpr ⟨n, hu⟩)) (h'' n)⟩

variable (s : Bool) (p : I → Ultrafilter ℕ) (e : F.Tag s → I)

private theorem tag {E : Set I} (hc : E.Countable) (he : Injective e)
    (h : ℕ → ℕ) {A : Set ℕ} (ha : A.Infinite) :
    ∃ i : F.Tag s, e i ∉ E ∧ (∀ n, h n ≤ i.val.h n) ∧ A ∈ i.val.p := by
  have hu := (hc.preimage he).image (fun i ↦ i.val.color)
  obtain ⟨c, -, hc'⟩ := not_subset.mp
    (show ¬ univ ⊆ _ from fun hx ↦ not_countable_univ (hu.mono hx))
  obtain ⟨i, hi, hs, he', hh, hm⟩ := F.many s c h A ha
  exact ⟨⟨i, hi, hs⟩, fun h' ↦ hc' ⟨⟨i, hi, hs⟩, h', he'⟩, hh, hm⟩

/-- The row and column system for one side. -/
@[expose] public def board (hp : ∀ i, (p i : Filter ℕ) ≤ cofinite) (he : Injective e)
    (hd : ∀ i, d (e i) = i.val.h) (hh : ∀ i, H (e i) = ∅) (hq : ∀ i, p (e i) = i.val.p) :
    System I where
  ord := range e
  p := p
  free := hp
  L := rowFilter d H
  proper := by
    intro n
    rw [Filter.neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨E, hc, Z, -, m, hm⟩
    obtain ⟨i, hi, ht, -⟩ := F.tag s e hc he (fun _ ↦ m) (infinite_univ : (univ : Set ℕ).Infinite)
    exact hm (e i) hi (by simp [hh]) (by rw [hd]; exact ht n)
  avoid := fun n S hs ↦ ⟨S, hs, ∅, countable_empty, 0, fun i hi _ _ ↦ hi⟩
  many := by
    intro A ha S hs
    obtain ⟨E, hc, Z, -, h, hm⟩ := requirements d H S hs
    obtain ⟨i, hi, ht, ha'⟩ := F.tag s e hc he h ha
    exact ⟨e i, hm _ hi (by simp [hh]) (by rw [hd]; exact ht), mem_range_self i,
      by rw [hq]; exact ha'⟩

end Family

end TopologyByExample.OpenProblems.Resolved.MarkerRows
