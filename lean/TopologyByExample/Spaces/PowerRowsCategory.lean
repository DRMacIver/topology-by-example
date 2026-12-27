/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsLocal
import all TopologyByExample.Spaces.PowerRowsLocal
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Order.Interval.Set.Infinite

/-!
# Category of row spaces

The request to make some cone in a disjoint sequence constant is dense.
It traps all sufficiently late rows in a countable union of closed
nowhere dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof OrdinalCombinatorics

private def cell (d i : I) : Set Column := {x | x ∩ Iio d = {i} ∩ Iio d}

private theorem cell_infinite {d i : I} (h : i < d) : (cell d i).Infinite := by
  have hi : InjOn (fun a ↦ ({a, i} : Column)) (Ioi d) := by
    intro a ha b _ he
    have hne := (h.trans (mem_Ioi.mp ha)).ne'
    change ({a, i} : Column) = {b, i} at he
    have hh : a ∈ ({b, i} : Column) := he ▸ (show a ∈ ({a, i} : Column) by simp)
    simpa [hne] using hh
  apply ((Ioi_infinite d).image hi).mono
  rintro _ ⟨a, ha, rfl⟩
  change ({a, i} : Column) ∩ Iio d = {i} ∩ Iio d
  exact insert_inter_of_notMem (not_lt.mpr (mem_Ioi.mp ha).le)

open Classical in
private noncomputable def query (d : I) (f : ℕ ↪ I) (w : ℕ × Bool) : Condition :=
  lock d {({f w.1} : Column)} (fun _ ↦ w.2)

private theorem decide_cell {d : I} {f : ℕ ↪ I} (hf : ∀ n, f n < d) {y : Row}
    (h : Decides y (range (query d f))) :
    ∃ w : ℕ × Bool, ∀ x ∈ cell d (f w.1), y x = w.2 := by
  classical
  rcases h with ⟨_, ⟨w, rfl⟩, hq⟩ | ⟨p, hp, hn⟩
  · exact ⟨w, fun x hx ↦ hq (rule d {f w.1} w.2)
      (by simp [query, lock]) x hx⟩
  let S (r : Rule) := {n | d < r.ht ∧ (r.cone ∩ cell d (f n)).Nonempty}
  have hs (r : Rule) : (S r).Subsingleton := by
    rintro n ⟨hr, x, hx, hx'⟩ k ⟨_, z, hz, hz'⟩
    have he := cut_mono hr.le (show x ∩ Iio r.ht = z ∩ Iio r.ht from
      (show x ∩ Iio r.ht = r.stem.val from hx).trans (Eq.symm hz))
    change x ∩ Iio d = {f n} ∩ Iio d at hx'
    change z ∩ Iio d = {f k} ∩ Iio d at hz'
    rw [hx', hz', singleton_inter_of_mem (hf n), singleton_inter_of_mem (hf k)] at he
    exact f.injective (singleton_eq_singleton_iff.mp he)
  obtain ⟨n, hno⟩ := (p.finite_toSet.biUnion fun r _ ↦ (hs r).finite).exists_notMem
  let c : Column := {f n}
  obtain ⟨v, hv, ht⟩ := compatible (a := d) (E := {c}) (y := y)
    (by simp) hp
    (by
      intro r hr u hu
      obtain rfl := Finset.mem_singleton.mp hu
      rintro ⟨x, hx, he⟩
      have hle : r.ht ≤ d := le_of_not_gt fun hr' ↦
        hno (mem_iUnion₂.mpr ⟨r, hr, hr', x, hx, he⟩)
      exact hp r hr c ((cut_mono hle he).symm.trans hx))
  exact (hn _ (mem_range_self (f := query d f) (n, y c)) v hv
    (by simpa [query, lock, c] using ht)).elim

variable (m : Matrix)

private theorem agree_meagre {D : Set Column} (hd : D.Infinite) (y : Row) :
    IsMeagre {v : m.space | ∀ x ∈ D, v.val x = y x} := by
  have hc : IsClosed {v : m.space | ∀ x ∈ D, v.val x = y x} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply x).comp continuous_subtypeVal) continuous_const
  apply IsNowhereDense.isMeagre
  rw [hc.isNowhereDense_iff, ← not_nonempty_iff_eq_empty]
  intro hu
  obtain ⟨E, he⟩ := change_bit m isOpen_interior hu
  obtain ⟨x, hx, hn⟩ := hd.exists_notMem_finset E
  obtain ⟨z, hz, hbit⟩ := he x hn (!y x)
  have h := hbit.symm.trans (interior_subset hz x hx)
  cases hxy : y x <;> simp [hxy] at h

theorem meagre_row : IsMeagre (univ : Set m.space) := by
  let f := Infinite.natEmbedding I
  obtain ⟨d, hd⟩ := exists_bound_of_countable (countable_range f)
  have hf (n : ℕ) : f n < d := hd (mem_range_self n)
  obtain ⟨a, ha⟩ := m.decides ⟨_, countable_range (query d f)⟩
  have h₁ := isMeagre_iUnion fun w : ℕ × Bool ↦
    agree_meagre m (cell_infinite (hf w.1)) (fun _ ↦ w.2)
  have h₂ := isMeagre_biUnion (countable_Iic a) fun i _ ↦
    agree_meagre m (cell_infinite (hf 0)) (m.row i)
  apply (h₁.union h₂).mono
  rintro ⟨_, i, rfl⟩ _
  rcases le_or_gt i a with hi | hi
  · exact .inr (mem_iUnion₂.mpr ⟨i, hi, fun _ _ ↦ rfl⟩)
  obtain ⟨w, hw⟩ := decide_cell hf (ha i hi)
  exact .inl (mem_iUnion.mpr ⟨w, hw⟩)

/-- Every power of positive exponent is meagre. -/
theorem meagre_power (A : Type) [Nonempty A] :
    IsMeagre (univ : Set (A → m.space)) := by
  have h : IsMeagre ((fun f : A → m.space ↦ f (Classical.arbitrary A)) ⁻¹' (univ : Set m.space)) :=
    (meagre_row m).preimage_of_isOpenMap (f := fun f : A → m.space ↦ f (Classical.arbitrary A))
      (continuous_apply _) (isOpenMap_eval _)
  exact h

end TopologyByExample.PowerRows
