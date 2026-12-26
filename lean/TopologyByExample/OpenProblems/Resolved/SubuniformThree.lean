/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformColumns

/-!
# Three successive cardinals

For no infinite cardinal `α` is the algebra of subsets of `α` modulo sets of size less than `α`
isomorphic both to the algebra of subsets of `α⁺` and to the algebra of subsets of `α⁺⁺` modulo sets
of size less than `α`. For `α = ω` this is a part of a theorem of B. Balcar and R. Frankiewicz.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

variable {α : Cardinal.{0}}

/-- Rank functions for the initial segments of the successor of `α`. -/
theorem exists_segment_ranks (hα : ℵ₀ ≤ α) : ∃ s : (Order.succ α).ord.ToType →
    (Order.succ α).ord.ToType → Idx α, ∀ ζ k, #{x | x < ζ ∧ s ζ x ≤ k} < α := by
  classical
  have h1 (ζ : (Order.succ α).ord.ToType) : #(Iio ζ) ≤ α :=
    Order.lt_succ_iff.1 ((mk_Iio_succ ζ).trans_eq (mk_ord_toType _))
  choose r hr using fun ζ ↦ exists_rank hα (h1 ζ)
  obtain ⟨i₀⟩ : Nonempty (Idx α) :=
    mk_ne_zero_iff.1 (mk_idx.trans_ne (regular_cof hα).pos.ne')
  refine ⟨fun ζ x ↦ if h : x < ζ then r ζ ⟨x, h⟩ else i₀, fun ζ k ↦ ?_⟩
  refine lt_of_le_of_lt ?_ (hr ζ k)
  refine mk_le_of_injective (f := fun x ↦ ⟨⟨x.val, x.property.1⟩, ?_⟩) fun x y hxy ↦ ?_
  · have h2 : (if h : x.val < ζ then r ζ ⟨x.val, h⟩ else i₀) ≤ k := x.property.2
    rwa [dite_eq_left x.property.1] at h2
  · exact Subtype.ext (congrArg (fun z : {x | r ζ x ≤ k} ↦ z.val.val) hxy)

/-- The algebras of `α`, `α⁺` and `α⁺⁺` modulo sets of size less than `α` are not all isomorphic. -/
theorem not_three (hα : ℵ₀ ≤ α) (h : Similar (Order.succ α) α α α)
    (h' : Similar (Order.succ (Order.succ α)) α α α) : False := by
  classical
  let K := (Order.succ α).ord.ToType
  let K' := (Order.succ (Order.succ α)).ord.ToType
  have hK : #K = Order.succ α := mk_ord_toType _
  have hK' : #K' = Order.succ (Order.succ α) := mk_ord_toType _
  have hKr : (#K).IsRegular := hK ▸ isRegular_succ hα
  have hKr' : (#K').IsRegular := hK' ▸ isRegular_succ (hα.trans (Order.le_succ α))
  have hαK : α < #K := hK ▸ Order.lt_succ α
  have hKK' : #K < #K' := by
    rw [hK, hK']
    exact Order.lt_succ _
  obtain ⟨R, hR, hRπ⟩ := exists_columns (K := K) hα hα hαK (mk_columns hα) mk_fibre (hK ▸ h)
  obtain ⟨R', hR', hRπ'⟩ := exists_columns (K := K') hα hα (hαK.trans hKK') (mk_columns hα)
    mk_fibre (hK' ▸ h')
  obtain ⟨T, -, hT2, hT3⟩ := exists_tower hα hKr mk_Iio_succ hαK rfl hR hRπ
  obtain ⟨T', hT1', hT2', hT3'⟩ := exists_tower hα hKr' mk_Iio_succ (hαK.trans hKK') rfl hR' hRπ'
  obtain ⟨ν, -, hν1, hν2⟩ := exists_thresholds hα
  obtain ⟨r, hr⟩ := exists_rank hα (mk_columns hα).le
  -- an unbounded family of functions
  choose f hf using fun ζ i ↦ hν2 _ _ r (hT2 i ζ) i
  have step1 (g : Idx α → Idx α) : ∃ ζ, ∀ i₀, ∃ i, i₀ ≤ i ∧ g i < f ζ i := by
    by_contra! hcon
    obtain ⟨ζ, hζ⟩ := hT3 {x | r x ≤ g x.1} fun i ↦ by
      refine (mk_le_mk_of_subset ?_).trans_lt (hr (g i))
      rintro x ⟨hx, hxi⟩
      have h1 : x.1 = i := hxi
      exact h1 ▸ hx
    obtain ⟨i₀, hi₀⟩ := hcon ζ
    refine absurd (hν1 _ Prod.fst _ fun i ↦ ⟨max i i₀, le_max_left _ _, ?_⟩) (not_le.2 hζ)
    refine (hf ζ (max i i₀)).trans (mk_le_mk_of_subset ?_)
    rintro x ⟨⟨hx, hxT⟩, hxr⟩
    have h1 : x.1 = max i i₀ := hx
    refine ⟨⟨?_, hxT⟩, hx⟩
    change r x ≤ g x.1
    rw [h1]
    exact le_trans hxr (hi₀ _ (le_max_right _ _))
  -- few small sets which meet every set with full columns
  obtain ⟨s, hs⟩ := exists_segment_ranks hα
  let B (ζ η : K) : Set (Idx α × K) := {x | x.2 < ζ ∧ s ζ x.2 ≤ f η x.1}
  choose B' hB' using fun ζ η ↦ hR.exists_right (B ζ η)
  have hB (ζ η : K) (i : Idx α) : #(B ζ η ∩ Prod.fst ⁻¹' {i} : Set (Idx α × K)) < α := by
    refine lt_of_le_of_lt ?_ (hs ζ (f η i))
    refine mk_le_of_injective (f := fun x ↦ ⟨x.val.2, x.property.1.1, ?_⟩) fun x y hxy ↦ ?_
    · have h1 : x.val.1 = i := x.property.2
      have h2 := x.property.1.2
      rwa [h1] at h2
    · have h1 : x.val.1 = i := x.property.2
      have h2 : y.val.1 = i := y.property.2
      exact Subtype.ext (Prod.ext (h1.trans h2.symm)
        (congrArg (fun z : {x | x < ζ ∧ s ζ x ≤ f η i} ↦ z.val) hxy))
  choose τ hτ using fun ζ η ↦ hT3' (B' ζ η) fun i ↦
    (hR.small (hR.inter (hB' ζ η) (hRπ i))).1 (hB ζ η i)
  obtain ⟨η', hη'⟩ := exists_bound hKr' mk_Iio_succ (S := range fun p : K × K ↦ τ p.1 p.2) (by
    refine mk_range_le.trans_lt ?_
    rw [← mul_def, mul_eq_self hKr.aleph0_le]
    exact hKK')
  have hsmall (ζ η) : #(B' ζ η \ T' η' : Set (Idx α × α.ord.ToType)) < α := by
    refine (mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα (hτ ζ η)
      (hT1' (τ ζ η) η' (hη' ⟨(ζ, η), rfl⟩).le))
    rintro x ⟨hx, hxT⟩
    by_cases h1 : x ∈ T' (τ ζ η)
    · exact Or.inr ⟨h1, hxT⟩
    · exact Or.inl ⟨hx, h1⟩
  -- the complement of a member of the long sequence
  obtain ⟨S, hS⟩ := hR.exists_left (T' η')ᶜ
  have hSi (i : Idx α) : α ≤ #(S ∩ Prod.fst ⁻¹' {i} : Set (Idx α × K)) := by
    refine not_lt.1 fun h1 ↦ not_lt.2 (hT2' i η') ?_
    rw [Set.sdiff_eq, inter_comm]
    exact (hR.small (hR.inter hS (hRπ i))).1 h1
  choose P hP hPα using fun i ↦ Cardinal.le_mk_iff_exists_subset.1 (hSi i)
  obtain ⟨ζ, hζ⟩ := exists_bound hKr mk_Iio_succ (S := Prod.snd '' ⋃ i, P i) (by
    refine lt_of_le_of_lt (mk_image_le.trans ((mk_iUnion_le _).trans (mul_le_of_le hα ?_
      (ciSup_le' fun i ↦ (hPα i).le)))) hαK
    exact mk_idx.trans_le (Ordinal.cof_ord_le α))
  have hSζ (i : Idx α) :
      α ≤ #(S ∩ Prod.fst ⁻¹' {i} ∩ Prod.snd ⁻¹' Iio ζ : Set (Idx α × K)) := by
    exact (hPα i).symm.le.trans <| mk_le_mk_of_subset fun x hx ↦
      ⟨hP i hx, hζ (mem_image_of_mem _ (mem_iUnion.2 ⟨i, hx⟩))⟩
  choose k hk using fun i ↦ hν2 _ _ (fun x ↦ s ζ x.2) (hSζ i) i
  obtain ⟨η, hη⟩ := step1 k
  have h1 : α ≤ #(S ∩ B ζ η : Set (Idx α × K)) := by
    refine hν1 _ Prod.fst _ fun i ↦ ?_
    obtain ⟨j, hij, hj⟩ := hη i
    refine ⟨j, hij, (hk j).trans (mk_le_mk_of_subset ?_)⟩
    rintro x ⟨⟨⟨hxS, hxj⟩, hxζ⟩, hxk⟩
    have h2 : x.1 = j := hxj
    refine ⟨⟨hxS, hxζ, ?_⟩, hxj⟩
    rw [h2]
    exact le_trans hxk hj.le
  refine not_lt.2 h1 ((hR.small (hR.inter hS (hB' ζ η))).2 ?_)
  rw [inter_comm, ← Set.sdiff_eq]
  exact hsmall ζ η

end TopologyByExample.OpenProblems.Resolved.Subuniform

end
