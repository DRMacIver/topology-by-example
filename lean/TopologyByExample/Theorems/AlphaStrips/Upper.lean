/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Family
public import TopologyByExample.Theorems.AlphaQuotients.Adjoin
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Cofinitely many column tests force the first α-property

Amalgamate once against the columns. The heights of the resulting
set in the tested columns have a common bound, so all sufficiently
late strips already meet the set finitely. Applying the first
property once more, using only the early strips, finishes the job.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips

open CardinalCharacteristics Orthogonal

private theorem columns_one (C : Set ℕ) : @Space .one ℕ (topology (column '' C)) :=
  one_of_small (mk_image_le.trans_lt (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber))

/-- A simultaneous height bound in all columns included among the tests. -/
theorem height {C S : Set ℕ} (hs : Avoids (column '' C) S) :
    ∃ f : ℕ → ℕ, ∀ p ∈ S, p.unpair.1 ∈ C → p.unpair.2 ≤ f p.unpair.1 := by
  have hb (n : ℕ) : ∃ k : ℕ, n ∈ C → ∀ p ∈ S ∩ column n, p.unpair.2 ≤ k := by
    by_cases hn : n ∈ C
    · obtain ⟨k, hk⟩ := ((hs _ (mem_image_of_mem column hn)).image
        (fun p ↦ p.unpair.2)).bddAbove
      exact ⟨k, fun _ _ hp ↦ hk (mem_image_of_mem _ hp)⟩
    exact ⟨0, fun h ↦ (hn h).elim⟩
  choose f hf using hb
  exact ⟨f, fun p hp hn ↦ hf _ hn _ ⟨hp, mem_column.mpr rfl⟩⟩

namespace System

variable (s : System) {C S : Set ℕ} {J : Set BoundingIndex}

/-- The small case, without any restriction on the columns. -/
theorem one_of_small (hj : #J < boundingNumber) (C : Set ℕ) :
    @Space .one ℕ (topology (s.family J C)) := by
  rw [family, union_comm]
  exact adjoin_small (columns_one C) (mk_image_le.trans_lt hj)

/-- A set passing cofinitely many column tests passes all strip tests
above some index. -/
theorem late (hc : Cᶜ.Finite) (hs : Avoids (column '' C) S) :
    ∃ i, ∀ j ≥ i, (S ∩ s.strip j).Finite := by
  obtain ⟨f, hf⟩ := height hs
  obtain ⟨i, hi⟩ := s.high f
  refine ⟨i, fun j hij ↦ ?_⟩
  have hj : ∀ᶠ n in atTop, f n < s.lower j n := by
    rcases hij.eq_or_lt with rfl | h
    · exact hi
    filter_upwards [hi, s.sep h] with n hn he
    exact (hn.trans_le (s.le i n)).trans he
  obtain ⟨k, hk⟩ := eventually_atTop.1 hj
  apply (s.finite_of_columns j (hc.union (finite_Iio k))).subset
  rintro p ⟨hp, hm⟩
  refine ⟨hm, or_iff_not_imp_left.mpr fun hn ↦ mem_Iio.mpr (lt_of_not_ge fun h ↦ ?_)⟩
  exact (hk _ h).not_ge (hm.1.trans (hf p hp (not_not.mp hn)))

/-- With finitely many columns missing, every remaining choice of strips
has the first property. -/
theorem one_of_cofinite (J : Set BoundingIndex) (hc : Cᶜ.Finite) :
    @Space .one ℕ (topology (s.family J C)) := by
  apply space_iff_zero.mpr
  intro r hr hd
  have h (n) := (converges_iff _ _).mp (hr n).2.2
  obtain ⟨D, hD, hd', -, hdc, hh⟩ := (columns_one C).out 0 r (fun n ↦
    ⟨(hr n).1, (hr n).2.1, (converges_iff _ _).mpr fun a ha ↦ h n a (.inr ha)⟩) hd
  obtain ⟨i, hi⟩ := s.late hc ((converges_iff _ _).mp hdc)
  have he := s.one_of_small ((mk_le_mk_of_subset (inter_subset_right (s := J))).trans_lt
    (cardinal_initial_boundingIndex i)) C
  obtain ⟨E, -, -, -, hec, hf⟩ := he.out 0 r (fun n ↦
    ⟨(hr n).1, (hr n).2.1, (converges_iff _ _).mpr fun a ha ↦ h n a
      (union_subset_union (image_mono inter_subset_left) Subset.rfl ha)⟩) hd
  have ht (n) : (r n \ (D ∩ E)).Finite := by
    rw [sdiff_inter]
    exact (hh n).union (hf n)
  refine ⟨D ∩ E, inter_subset_left.trans hD, hd'.mono inter_subset_left,
    fun h' ↦ (hr 0).2.1 (.of_sdiff (ht 0) h'), (converges_iff _ _).mpr ?_, ht⟩
  rintro a (⟨j, hj, rfl⟩ | ha)
  · rcases lt_or_ge j i with hji | hji
    · exact ((converges_iff _ _).mp hec _ (.inl (mem_image_of_mem _ ⟨hj, hji⟩))).subset
        (inter_subset_inter inter_subset_right Subset.rfl)
    exact (hi j hji).subset (inter_subset_inter inter_subset_left Subset.rfl)
  exact ((converges_iff _ _).mp hdc a ha).subset
    (inter_subset_inter inter_subset_left Subset.rfl)

end System

end TopologyByExample.Alpha.Strips
