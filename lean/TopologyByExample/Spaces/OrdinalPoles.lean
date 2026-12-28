/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeqCompactNonUrysohn
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.TinyBundle027
import TopologyByExample.Theorems.SparseTwin004
import TopologyByExample.Operators.OnePoint

/-!
# Compactness and inversion at the two ordinal poles

The even and odd tails together leave only a compact initial rectangle
after taking closures. No compact set contains all high limit points,
yet the even pole is approached by isolated points on a compact copy
of the ordinal interval. This obstructs continuous inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.OrdinalPoles

open OpenProblems.Solutions.T2NotUrysohnSeqCompact Pt

private theorem initial (b : OmegaOne) : IsCompact (old '' (Iic b ×ˢ univ)) :=
  ((OmegaOne.isCompact_Iic b).prod isCompact_univ).image continuous_old

/-- Closures of the two tails cover every row beyond the larger cut. -/
theorem hClosed : HClosedSpace Pt := by
  refine ⟨inferInstance, fun 𝒰 ho hc ↦ ?_⟩
  choose U hu hp using fun i ↦ mem_sUnion.mp (hc.symm ▸ mem_univ (pole i) : pole i ∈ ⋃₀ 𝒰)
  choose b hb using fun i ↦ (ho _ (hu i)).2 i (hp i)
  let c := max (b false) (b true)
  have hlt (i : Bool) {a : OmegaOne} (h : c < a) : b i < a := by
    cases i
    · exact (max_lt_iff.mp h).1
    · exact (max_lt_iff.mp h).2
  obtain ⟨F, hf, hf', hs⟩ := (initial c).elim_finite_subcover_image
    (c := fun V ↦ V) ho (by rw [← sUnion_eq_biUnion, hc]; exact subset_univ _)
  refine ⟨range U ∪ F, union_subset (range_subset_iff.mpr hu) hf, (finite_range _).union hf', ?_⟩
  rintro (⟨a, y⟩ | i)
  · rcases le_or_gt a c with h | h
    · obtain ⟨V, hv, hm⟩ := mem_iUnion₂.mp (hs
        (show old (a, y) ∈ old '' (Iic c ×ˢ univ) from ⟨(a, y), ⟨h, trivial⟩, rfl⟩))
      exact ⟨V, .inr hv, subset_closure hm⟩
    induction y using OnePoint.rec with
    | infty =>
      exact ⟨U false, .inl (mem_range_self _),
        closure_mono (image_subset_iff.mpr (hb false)) (old_mem_closure_tail false (hlt _ h))⟩
    | coe n =>
      have hi : ∃ i : Bool, n % 2 = i.toNat := by
        rcases Nat.mod_two_eq_zero_or_one n with he | he
        · exact ⟨false, he⟩
        exact ⟨true, he⟩
      obtain ⟨i, hi⟩ := hi
      exact ⟨U i, .inl (mem_range_self _), subset_closure (hb i
        (show (a, (n : OnePoint ℕ)) ∈ tail i (b i) from ⟨hlt i h, n, hi, rfl⟩))⟩
  exact ⟨U i, .inl (mem_range_self _), subset_closure (hp i)⟩

/-- Initial compact rectangles contain the old points in every countable set. -/
theorem omegaBounded (S : Set Pt) (hs : S.Countable) : IsCompact (closure S) := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((hs.preimage old_injective).image Prod.fst)
  have h : S ⊆ old '' (Iic b ×ˢ univ) ∪ range pole := by
    rintro (z | i) hz
    · exact .inl ⟨z, ⟨hb (mem_image_of_mem _ hz), trivial⟩, rfl⟩
    exact .inr (mem_range_self i)
  have hk := (initial b).union (finite_range pole).isCompact
  exact hk.of_isClosed_subset isClosed_closure (closure_minimal h hk.isClosed)

private def point (a : OmegaOne) : Pt := old (a, ((0 : ℕ) : OnePoint ℕ))

private def segment : Set Pt := insert (pole false) (range point)

private theorem point_tail {a b : OmegaOne} (h : b < a) :
    (a, ((0 : ℕ) : OnePoint ℕ)) ∈ tail false b :=
  ⟨h, 0, rfl, rfl⟩

private theorem compact_segment : IsCompact segment := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨b, hb⟩ := (ho i).2 false hi
  have hp : Continuous point := continuous_old.comp (continuous_id.prodMk continuous_const)
  have hk := (OmegaOne.isCompact_Iic b).image hp
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho
    (fun _ hz ↦ hc (.inr (image_subset_range _ _ hz)))
  refine ⟨insert i s, ?_⟩
  rintro _ (rfl | ⟨a, rfl⟩)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  rcases le_or_gt a b with h | h
  · obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp (hs (mem_image_of_mem point h))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hz⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hb (point_tail h)⟩

private theorem avoid {K : Set Pt} (hk : IsCompact K) :
    ∃ b : OmegaOne, ∀ a > b, old (a, ∞) ∉ K := by
  have he : IsOpenEmbedding old := .of_continuous_injective_isOpenMap
    continuous_old old_injective fun _ h ↦ isOpen_image_old h
  let V := poleNhd false ⊥ ∪ poleNhd true ⊥
  have ho : IsOpen V := (isOpen_poleNhd _ _).union (isOpen_poleNhd _ _)
  have hr : K \ V ⊆ range old := by
    rintro (z | i) hz
    · exact mem_range_self _
    cases i
    · exact (hz.2 (.inl (.inl rfl))).elim
    exact (hz.2 (.inr (.inl rfl))).elim
  have hc := (he.isInducing.isCompact_preimage_iff hr).mpr (hk.diff ho)
  obtain ⟨b, hb⟩ := (hc.image continuous_fst).bddAbove
  refine ⟨b, fun a ha hm ↦ ha.not_ge (hb ⟨(a, ∞), ⟨hm, ?_⟩, rfl⟩)⟩
  have hn (i : Bool) : old (a, ∞) ∉ poleNhd i ⊥ := by
    rintro (h | ⟨w, hw, he⟩)
    · cases h
    cases old_injective he
    obtain ⟨n, _, hn⟩ := hw.2
    exact OnePoint.coe_ne_infty n hn
  exact fun h ↦ h.elim (hn false) (hn true)

private theorem isolated (a : OmegaOne) (n : ℕ) :
    IsOpen ({old (Order.succ a, (n : OnePoint ℕ))} : Set Pt) := by
  have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
  simpa using isOpen_image_old ((isOpen_singleton_succ a).prod ho)

private theorem escape (i : Bool) {V K : Set Pt} (ho : IsOpen V) (hi : pole i ∈ V)
    (hk : IsCompact K) : ∃ d, IsOpen ({d} : Set Pt) ∧ d ∈ V ∧ d ∉ K := by
  obtain ⟨b, hb⟩ := ho.2 i hi
  obtain ⟨c, hc⟩ := avoid hk
  let a := max b c
  have hl := old_mem_closure_tail i ((le_max_left b c).trans_lt (Order.lt_succ a))
  let W := old '' ({Order.succ a} ×ˢ (univ : Set (OnePoint ℕ)))
  have hw : IsOpen W := isOpen_image_old ((isOpen_singleton_succ a).prod isOpen_univ)
  obtain ⟨d, ⟨⟨z, hz, rfl⟩, hd⟩, ht⟩ := mem_closure_iff.mp hl _ (hw.sdiff hk.isClosed)
    ⟨⟨(Order.succ a, ∞), ⟨rfl, trivial⟩, rfl⟩, hc _ ((le_max_right b c).trans_lt (Order.lt_succ a))⟩
  have hzt : z ∈ tail i b := (old_injective.mem_set_image).mp ht
  refine ⟨old z, ?_, hb hzt, hd⟩
  obtain ⟨n, _, hn⟩ := hzt.2
  rw [show z = (Order.succ a, (n : OnePoint ℕ)) from Prod.ext hz.1 hn.symm]
  exact isolated a n

/-- Compact-open inversion fails at the identity by moving isolated
points near both poles. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup Pt := by
  apply HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape
    (x := pole false) (x' := pole true) compact_segment
  · refine mem_closure_iff.mpr fun V ho hx ↦ ?_
    obtain ⟨b, hb⟩ := ho.2 _ hx
    exact ⟨point (Order.succ b), hb (point_tail (Order.lt_succ b)),
      .inr (mem_range_self _), isolated b 0⟩
  · rintro (h | ⟨a, h⟩)
    · cases h
    cases h
  rintro _ (rfl | rfl) V L ho hx hk <;> exact escape _ ho hx hk

end TopologyByExample.OrdinalPoles
