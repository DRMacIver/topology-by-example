/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaAnticompact

/-!
# Finite compact traces in Lindelöf Σ-spaces

Localize the finite-intersection argument of LindelofSigmaAnticompact
to a subset. The compact set controlling an approximation need not
meet that subset except at the point being covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LindelofSigma

variable {X : Type*} [TopologicalSpace X]

/-- In a Lindelöf Σ-space, any subset meeting each compact set
in only finitely many points is countable. -/
theorem countable_of_finite_compact_traces (h : LindelofSigma X) {D : Set X}
    (hd : ∀ K : Set X, IsCompact K → (D ∩ K).Finite) : D.Countable := by
  classical
  obtain ⟨N,hn,h⟩ := h
  have : Countable N := hn.to_subtype
  let C (s : Finset N) := D ∩ ⋂ V ∈ s, V.val
  have hc := (to_countable {s | (C s).Finite}).biUnion fun s hs ↦
    (show (C s).Finite from hs).countable
  refine hc.mono fun x hx ↦ ?_
  by_contra ho
  obtain ⟨K,hxk,hk,hu⟩ := h x
  let A := {V : N | K ⊆ V.val}
  obtain ⟨V,hv,hkv,-⟩ := hu univ univ_mem
  have : Nonempty A := ⟨⟨⟨V,hv⟩,hkv⟩⟩
  obtain ⟨e,he⟩ := exists_surjective_nat A
  let s (n : ℕ) := (Finset.range n).image (fun i ↦ (e i).val)
  have hi (n : ℕ) : (C (s n)).Infinite := by
    refine fun hf ↦ ho (mem_iUnion₂.mpr ⟨s n,hf,hx,mem_iInter₂.mpr ?_⟩)
    intro W hw
    obtain ⟨i,-,rfl⟩ := Finset.mem_image.mp hw
    exact (e i).property hxk
  choose F hs hf hn using fun n ↦ (hi n).exists_subset_ncard_eq n
  have hu' : IsCompact (K ∪ ⋃ n, F n) := by
    refine isCompact_union_iUnion hk hf fun U hU ↦ ?_
    obtain ⟨W,hw,hkw,hwu⟩ := hu U hU
    obtain ⟨i,hi⟩ := he ⟨⟨W,hw⟩,hkw⟩
    filter_upwards [eventually_gt_atTop i] with n hh y hy
    have hm : (e i).val ∈ s n := Finset.mem_image_of_mem _ (Finset.mem_range.mpr hh)
    have ht := mem_iInter₂.mp (hs n hy).2 (e i).val hm
    rw [hi] at ht
    exact hwu ht
  let E := D ∩ (K ∪ ⋃ n, F n)
  have hm (n) : F n ⊆ E := fun _ hy ↦ ⟨(hs n hy).1,Or.inr (mem_iUnion.mpr ⟨n,hy⟩)⟩
  exact (Nat.not_succ_le_self E.ncard)
    ((hn _).symm.trans_le (ncard_le_ncard (hm _) (hd _ hu')))

/-- In particular such a space has no uncountable subset all of whose
countable subsets are closed in the ambient space. -/
theorem countable_of_closed_countable_parts (h : LindelofSigma X) {D : Set X}
    (hd : ∀ E ⊆ D, E.Countable → IsClosed E) : D.Countable := by
  refine h.countable_of_finite_compact_traces fun K hk ↦ ?_
  by_contra hn
  obtain ⟨E,he,hc,hi⟩ := Set.Infinite.exists_subset_countable_infinite hn
  have hsub : E ⊆ D := he.trans inter_subset_left
  have hke := hk.of_isClosed_subset (hd E hsub hc) (he.trans inter_subset_right)
  refine hi (hke.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_))
  refine ⟨_,(hd (E \ {x}) (sdiff_subset.trans hsub) (hc.mono sdiff_subset)).isOpen_compl,
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨fun hh ↦ hh.2 rfl,hx⟩)⟩
  exact fun _ hy ↦ by_contra fun hh ↦ hy.1 ⟨hy.2,hh⟩

end TopologyByExample.LindelofSigma
