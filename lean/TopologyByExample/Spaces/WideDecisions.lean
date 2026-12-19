/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideReflection

/-!
# Agreement on one earlier finite set

After the reflection stage, any finite condition realized on a given
row can hold together with a lock on some earlier finite set. Thus
deciding the family of locks entails realizing one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- The least countable ordinal. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable {E : I → Finset Column} {Y : I → Row} {S : Set I} {d : I}

private theorem bound_rule (hd : Reflects E Y S d)
    (hs : S.Pairwise fun i j ↦ Disjoint (E i) (E j)) (r : Rule) :
    ∃ a < d, ∀ b ≥ a, ∀ i ∈ S, b < i → i < d → ∀ x ∈ E i,
      (∃ z ∈ r.cone, z ∩ Iio d = x ∩ Iio d) → r ∈ known E b ∧ x ∈ r.cone := by
  by_cases h : ∃ k ∈ S, k < d ∧ ∃ y ∈ E k, ∃ t ∈ r.cone, t ∩ Iio d = y ∩ Iio d
  · obtain ⟨k, hk, hkd, y, hy, t, ht, he⟩ := h
    rcases lt_or_ge r.ht d with hr | hr
    · have hy' : y ∈ r.cone := (cut_mono hr.le he).symm.trans ht
      refine ⟨max k r.ht, max_lt hkd hr, fun b hb i _ _ _ x _ ho ↦ ?_⟩
      obtain ⟨z, hz, he'⟩ := ho
      obtain ⟨hkb, hrb⟩ := max_le_iff.mp hb
      exact ⟨⟨hrb, y, mem_iUnion₂.mpr ⟨k, hkb, hy⟩, hy'⟩, (cut_mono hr.le he').symm.trans hz⟩
    refine ⟨k, hkd, fun b hb i hi hbi hid x hx ho ↦ ?_⟩
    obtain ⟨z, hz, he'⟩ := ho
    have hz' : t ∩ Iio r.ht = z ∩ Iio r.ht := Eq.trans ht (Eq.symm hz)
    have hxy : y = x := hd.inj (mem_iUnion₂.mpr ⟨k, hkd, hy⟩) (mem_iUnion₂.mpr ⟨i, hid, hx⟩)
      (he.symm.trans ((cut_mono hr hz').trans he'))
    exact (Finset.disjoint_left.mp (hs hk hi (hb.trans_lt hbi).ne) hy (hxy ▸ hx)).elim
  exact ⟨⊥, hd.pos, fun _ _ i hi _ hid x hx ho ↦ (h ⟨i, hi, hid, x, hx, ho⟩).elim⟩

private theorem compatible_earlier (hd : Reflects E Y S d)
    (hs : S.Pairwise fun i j ↦ Disjoint (E i) (E j))
    {j : I} (hj : j ∈ S) (hdj : d ≤ j) {p : Condition} (hp : Realizes (Y j) p) :
    ∃ i ∈ S, i < d ∧ ∃ v, Realizes v p ∧ Realizes v (lock d (E i) (Y i)) := by
  classical
  choose a ha he using bound_rule hd hs
  let b := p.sup a
  have hb : b < d := (Finset.sup_lt_iff hd.pos).mpr fun r _ ↦ ha r
  let q := p.filter (· ∈ known E b)
  have hq : (q : Set Rule) ⊆ known E b := fun _ h ↦ (Finset.mem_filter.mp h).2
  have hf : Fits E Y q j := fun r hr _ _ ↦ hp r (Finset.mem_filter.mp hr).1 _
  obtain ⟨i, hi, hbi, hid, hfit⟩ := hd.reflects b hb q hq ⟨j, hj, hb.trans_le hdj, hf⟩
  refine ⟨i, hi, hid, compatible (hd.inj.mono ?_) hp ?_⟩
  · exact fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hid, hx⟩
  intro r hr x hx ho
  obtain ⟨hknown, hcone⟩ := he r b (Finset.le_sup hr) i hi hbi hid x hx ho
  exact hfit r (Finset.mem_filter.mpr ⟨hr, hknown⟩) x hx hcone

/-- An uncountable sequence of distinct rows of the matrix cannot avoid
all earlier patterns on pairwise disjoint finite domains. -/
theorem earlier_pattern (m : Matrix) (hy : ∀ i, Y i ∈ range m.row)
    (hY : Function.Injective Y) (hu : ¬ S.Countable)
    (hs : S.Pairwise fun i j ↦ Disjoint (E i) (E j)) :
    ∃ i ∈ S, ∃ j ∈ S, i < j ∧ ∀ x ∈ E i, Y j x = Y i x := by
  obtain ⟨d, hd⟩ := reflects_some E Y S
  let Q := (fun i ↦ lock d (E i) (Y i)) '' (S ∩ Iio d)
  have hQ : Q.Countable := ((to_countable (Iio d)).mono inter_subset_right).image _
  obtain ⟨c, hc⟩ := m.decides ⟨Q, hQ⟩
  have he := (to_countable (Iio d)).union (((countable_Iic c).image m.row).preimage hY)
  obtain ⟨j, hj, h⟩ := not_subset.mp (fun h ↦ hu (he.mono h))
  obtain ⟨hjd, hjc⟩ := not_or.mp h
  have hdj := le_of_not_gt (show ¬ j < d from hjd)
  obtain ⟨k, hk⟩ := hy j
  have hck : c < k := lt_of_not_ge fun h ↦ hjc ⟨k, h, hk⟩
  have hdec : Decides (Y j) Q := hk ▸ hc k hck
  rcases hdec with ⟨q, ⟨i, ⟨hi, hid⟩, rfl⟩, hq⟩ | ⟨p, hp, hn⟩
  · exact ⟨i, hi, j, hj, lt_of_lt_of_le hid hdj, hq.agree⟩
  obtain ⟨i, hi, hid, v, hv, hv'⟩ := compatible_earlier hd hs hj hdj hp
  exact (hn _ ⟨i, ⟨hi, hid⟩, rfl⟩ v hv hv').elim

end TopologyByExample.WideLindelof
