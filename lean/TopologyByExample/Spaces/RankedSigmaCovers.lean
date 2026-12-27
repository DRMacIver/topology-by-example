/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaPlan
public import TopologyByExample.Spaces.RankedPDegree

/-!
# The Lindelöf degree bound with small coordinate fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A I : Type} {E : Set (Set I)} (π : I → Label A)

theorem cylinders (hs : SmallFibres π) (he : ∀ S ∈ E, π '' S ∈ supports A)
    (ht : ∀ S ∈ E, ∀ M, S ∩ π ⁻¹' M ∈ E) {ι : Type} (U : ι → Set (Row E))
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ B : Set I, #B ≤ 𝔠 ∧ ∀ x : Row E,
      ∃ P ∈ parts B, ∃ N ∈ parts B, P ⊆ x.val ∧ Disjoint N x.val ∧ ∃ i, Fits U P N i := by
  obtain ⟨M, hm, hcl⟩ := completion_hull π U hs
  let B := π ⁻¹' M
  refine ⟨B, hs M hm, fun x ↦ ?_⟩
  obtain ⟨P, hp, N, hn, hv, hpx, hnB, i, hi⟩ :=
    initial_test π U he ho hc B x (ht _ x.mem _)
  have hnb : N ∩ B ∈ parts B := ⟨hn.mono inter_subset_left, inter_subset_right⟩
  have hN : N ∩ B ∪ (N \ B) = N := by grind
  by_cases hex : (N \ B).Nonempty
  · obtain ⟨t, heq⟩ := (hn.mono sdiff_subset).exists_eq_range hex
    have hm' (j) : t j ∈ N \ B := heq.symm ▸ mem_range_self j
    have hw : t ∈ Completions π U P (N ∩ B) :=
      ⟨fun j ↦ hv _ (hm' j).1, i, by rwa [← heq, hN]⟩
    obtain ⟨u, hu, hsub, hu'⟩ := hcl P hp _ hnb t hw (fun j ↦ (hm' j).2) _ (he _ x.mem)
    refine ⟨P, hp, N ∩ B ∪ range u, ⟨hnb.1.union (countable_range _),
      union_subset hnb.2 hsub⟩, hpx, disjoint_union_left.mpr ⟨hnB, ?_⟩, hu.2⟩
    exact Set.disjoint_left.mpr fun _ ⟨j, hj⟩ h ↦ hu' j (mem_image_of_mem _ (hj.symm ▸ h))
  rw [not_nonempty_iff_eq_empty.mp hex, union_empty] at hN
  exact ⟨P, hp, N ∩ B, hnb, hpx, hnB, i, hN.symm ▸ hi⟩

/-- The upper bound requires only a common support ideal for the label images. -/
theorem cover_bound (hs : SmallFibres π) (he : ∀ S ∈ E, π '' S ∈ supports A)
    (ht : ∀ S ∈ E, ∀ M, S ∩ π ⁻¹' M ∈ E) : CoverBound (Row E) 𝔠 := by
  intro ι U ho hc
  obtain ⟨B, hb, hm⟩ := cylinders π hs he ht U ho hc
  let T := {t : parts B × parts B | ∃ i, Fits U t.1.val t.2.val i}
  have hT : #T ≤ 𝔠 := by
    apply (mk_set_le T).trans
    rw [mk_prod, lift_id]
    exact (mul_le_mul' (parts_le hb) (parts_le hb)).trans_eq (mul_eq_self aleph0_le_continuum)
  choose i hi using fun t : T ↦ t.property
  refine ⟨range i, mk_range_le.trans hT, fun x ↦ ?_⟩
  obtain ⟨P, hp, N, hn, hpx, hnx, hex⟩ := hm x
  let t : T := ⟨(⟨P, hp⟩, ⟨N, hn⟩), hex⟩
  exact ⟨i t, mem_range_self _, hi t x hpx hnx⟩

theorem support_bound (A : Type) : CoverBound (Space A) 𝔠 := by
  apply cover_bound (id : Label A → Label A)
  · exact fun _ h ↦ h
  · exact fun S h ↦ by simpa only [image_id] using h
  exact fun _ h _ ↦ restrict_mem h inter_subset_left

end TopologyByExample.RankedSigma
