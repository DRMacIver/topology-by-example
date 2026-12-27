/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsDensity
public import TopologyByExample.Spaces.InitialRowsSpread

/-!
# All initial segments with no restriction on the rows

At the first uncountable ordinal all binary words of countable length
give continuum many points. Testing a single nonzero bit isolates each
member of an uncountable discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L]

open Classical in
/-- A prescribed set of ones, extended by zeros elsewhere. -/
noncomputable def ones (s : Set L) : (univ : Set (L → Bool)) :=
  ⟨fun i ↦ decide (i ∈ s), trivial⟩

omit [LinearOrder L] in
theorem ones_eq {s : Set L} {i : L} : (ones s).val i = true ↔ i ∈ s := by
  simp only [ones, decide_eq_true_eq]

theorem full_not_spread [NoMaxOrder L] [Uncountable L] :
    ¬ CountableSpread (Point (univ : Set (L → Bool))) := by
  intro h
  choose a ha using fun i : L ↦ exists_gt i
  let p (i : L) := truncate (a i) (ones {i})
  refine not_countable (α := L) (CountableSpread.countable_index p
    (fun i ↦ window _ {i} (fun _ ↦ true)) (fun _ ↦ window_open _ _) ?_)
  intro i j
  constructor
  · intro h
    obtain ⟨hi, he⟩ := h i (Finset.mem_singleton_self _)
    change i < a j at hi
    change (if i < a j then (ones {j}).val i else false) = true at he
    rwa [ite_eq_left hi, ones_eq, mem_singleton_iff] at he
  intro he
  subst j
  intro k hk
  have he := Finset.mem_singleton.mp hk
  subst k
  exact ⟨ha i, (ite_eq_left (ha i)).trans (ones_eq.mpr (mem_singleton _))⟩

private theorem small_full (hl : #L ≤ 𝔠) (hc : ∀ i : L, (Iio i).Countable) :
    #(Point (univ : Set (L → Bool))) ≤ 𝔠 := by
  let f (s : Σ i : L, Set (Iio i)) := truncate s.1 (ones (Subtype.val '' s.2))
  have hf : Surjective f := by
    intro p
    let S := {j : Iio p.ht | p.bit j.val = true}
    refine ⟨⟨p.ht, S⟩, Point.ext rfl (funext fun i ↦ ?_)⟩
    change (if i < p.ht then (ones (Subtype.val '' S)).val i else false) = p.bit i
    split
    · rename_i hi
      exact Bool.eq_iff_iff.mpr (ones_eq.trans
        ⟨by rintro ⟨j, hj, rfl⟩; exact hj, fun h ↦ ⟨⟨i, hi⟩, h, rfl⟩⟩)
    exact (p.pad i (le_of_not_gt ‹¬ i < p.ht›)).symm
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le aleph0_le_continuum hl
    (ciSup_le' fun i ↦ ?_))
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr (hc i))

theorem full_size (hl : #L ≤ 𝔠) (hc : ∀ i : L, (Iio i).Countable)
    (h : ℵ₀ < Order.cof L) : #(Point (univ : Set (L → Bool))) = 𝔠 := by
  have : Infinite L := aleph0_le_mk_iff.mp (h.le.trans (Order.cof_le_cardinalMk L))
  let e := Infinite.natEmbedding L
  have hn : ¬ IsCofinal (range e) := fun hco ↦
    h.not_ge ((Order.cof_le hco).trans (le_aleph0_iff_set_countable.mpr (countable_range e)))
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp hn
  refine le_antisymm (small_full hl hc) ?_
  rw [← two_power_aleph0, ← mk_nat, ← mk_set]
  apply mk_le_of_injective (f := fun S : Set ℕ ↦ truncate a (ones (e '' S)))
  intro S T he
  ext i
  have hh := congrArg (fun p : Point (univ : Set (L → Bool)) ↦ p.bit (e i)) he
  change (if e i < a then (ones (e '' S)).val (e i) else false) =
    (if e i < a then (ones (e '' T)).val (e i) else false) at hh
  rw [ite_eq_left (ha _ (mem_range_self i)), ite_eq_left (ha _ (mem_range_self i))] at hh
  simpa only [ones_eq, e.injective.mem_set_image] using
    (show (ones (e '' S)).val (e i) = true ↔ (ones (e '' T)).val (e i) = true by rw [hh])

end TopologyByExample.InitialRows
