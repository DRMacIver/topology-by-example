/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RankExtension
import Mathlib.Tactic.TypeStar

/-!
# A countably tight space with unique sequential limits that is not well-filtered

On the countable ordinals take the topology whose closed sets are the whole space and the closed
sets of the order topology with only finitely many accumulation points. This topology is coarser
than the order topology and every singleton is closed.

* Every final segment `[a, ω₁)` is compact: an open set containing `a` leaves out a closed set
  with finitely many accumulation points, which is compact in the order topology. The final
  segments are nonempty, decrease and have empty intersection, so the space is not well-filtered.
* A sequence converging to a point `z` has a subsequence converging in the order topology to
  some `c`; if `z ≠ c`, the range of a tail of that subsequence together with `c` is closed with
  one accumulation point and misses `z`, which is impossible. So limits are unique.
* If a set has finitely many accumulation points, its closure is its closure in the order
  topology, where countably many points suffice by first countability. Otherwise a countable
  subset already has infinitely many accumulation points and is dense.

The space is the trace on
the ordinals of the neighbourhoods of an apex of `TopologyByExample.RankExtension`, whose lemmas
are reused.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankExtensionOrdinalTrace

/-- The countable ordinals, to be given the coarser topology described in the module
docstring. -/
structure Rank : Type where
  /-- The point with the given ordinal. -/
  mk ::
  /-- The ordinal of a point. -/
  out : OmegaOne

theorem mk_injective : Function.Injective Rank.mk := fun _ _ h ↦ congrArg Rank.out h

theorem preimage_mk_image (s : Set OmegaOne) : Rank.mk ⁻¹' (Rank.mk '' s) = s :=
  preimage_image_eq s mk_injective

theorem preimage_mk_compl_image (s : Set OmegaOne) :
    Rank.mk ⁻¹' (Rank.mk '' s)ᶜ = sᶜ := by
  rw [preimage_compl, preimage_mk_image]

instance : TopologicalSpace Rank where
  IsOpen U := U = ∅ ∨ (IsOpen (Rank.mk ⁻¹' U) ∧ (derivedSet (Rank.mk ⁻¹' U)ᶜ).Finite)
  isOpen_univ := Or.inr ⟨isOpen_univ, by
    rw [preimage_univ, compl_univ]
    exact finite_empty.subset ((isClosed_iff_derivedSet_subset _).mp isClosed_empty)⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    refine Or.inr ⟨hU.1.inter hV.1, ?_⟩
    rw [preimage_inter, compl_inter, derivedSet_union]
    exact hU.2.union hV.2
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hU⟩ := h
      have hU' := (hS U hUS).resolve_left hU
      refine Or.inr ⟨?_, hU'.2.subset (derivedSet_mono _ _
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hUS))))⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hV ↦ ?_
      rcases hS V hV with rfl | hV'
      · simp
      · exact hV'.1
    · simp only [not_exists, not_and, not_not] at h
      exact Or.inl (sUnion_eq_empty.mpr h)

theorem isOpen_iff {U : Set Rank} :
    IsOpen U ↔ U = ∅ ∨ (IsOpen (Rank.mk ⁻¹' U) ∧ (derivedSet (Rank.mk ⁻¹' U)ᶜ).Finite) :=
  Iff.rfl

theorem continuous_mk : Continuous Rank.mk := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | hU
  · simp
  · exact hU.1

theorem isClosed_mk_image {C : Set OmegaOne} (hC : IsClosed C) (hf : (derivedSet C).Finite) :
    IsClosed (Rank.mk '' C) := by
  refine isOpen_compl_iff.mp (Or.inr ⟨?_, ?_⟩)
  · rw [preimage_mk_compl_image]
    exact hC.isOpen_compl
  · rwa [preimage_mk_compl_image, compl_compl]

instance : T1Space Rank where
  t1 x := by
    have h : ({x} : Set Rank) = Rank.mk '' {x.out} := by simp
    rw [h]
    exact isClosed_mk_image isClosed_singleton
      (finite_singleton x.out |>.subset ((isClosed_iff_derivedSet_subset _).mp isClosed_singleton))

/-- Every final segment is compact. -/
theorem isCompact_tail (a : OmegaOne) : IsCompact (Rank.mk '' Ici a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_image_of_mem _ (mem_Ici.mpr (le_refl a))))
  have hj' := (hU j).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨_, hj⟩)
  have hc := ((RankExtension.compact_of_finite_derived hj'.1.isClosed_compl hj'.2).inter_right
    (isClosed_Ici (a := a))).image continuous_mk
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU
    ((image_mono inter_subset_right).trans hcov)
  refine ⟨insert j t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U j
  · exact mem_biUnion (Finset.mem_insert_self _ _) hu
  obtain ⟨x, hx, rfl⟩ := hz
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (ht ⟨x, ⟨hu, hx⟩, rfl⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hk) hkx

/-- Every subset of a T₁ space is saturated. -/
theorem isSaturated_of_t1 {X : Type*} [TopologicalSpace X] [T1Space X] (s : Set X) :
    IsSaturated s :=
  isSaturated_iff_forall_specLE.2 fun _ hx _ hxy ↦ (specLE_iff_specializes.1 hxy).eq ▸ hx

/-- The final segments witness the failure of well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace Rank := by
  intro h
  let 𝒦 : Set (Set Rank) := range fun a : OmegaOne ↦ Rank.mk '' Ici a
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨_, ⟨max a b, rfl⟩, image_mono (Ici_subset_Ici.mpr (le_max_left a b)),
      image_mono (Ici_subset_Ici.mpr (le_max_right a b))⟩
  have hempty : ⋂₀ 𝒦 ⊆ ∅ := by
    intro x hx
    obtain ⟨b, hb⟩ := exists_gt x.out
    obtain ⟨y, hy, hyx⟩ := hx _ ⟨b, rfl⟩
    rw [← hyx] at hb
    exact absurd (mem_Ici.mp hy) (not_le.mpr hb)
  obtain ⟨K, ⟨a, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset 𝒦 ⟨_, ⟨⊥, rfl⟩⟩ hdir
    (by rintro _ ⟨a, rfl⟩; exact ⟨isCompact_tail a, isSaturated_of_t1 _⟩) ∅ isOpen_empty hempty
  exact hK (mem_image_of_mem _ (mem_Ici.mpr (le_refl a)))

/-- If a sequence converges to `z` and a subsequence of its ordinals converges in the order
topology to `c`, then `z` is `c`. -/
theorem eq_of_tendsto {u : ℕ → Rank} {z : Rank} (hz : Tendsto u atTop (𝓝 z)) {ψ : ℕ → ℕ}
    (hψ : StrictMono ψ) {c : OmegaOne} (hc : Tendsto (fun n ↦ (u (ψ n)).out) atTop (𝓝 c)) :
    z = Rank.mk c := by
  by_contra hne
  have hne' : z.out ≠ c := fun h ↦ hne (by rw [← h])
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hc.eventually (isOpen_compl_singleton.eventually_mem hne'.symm))
  let w : ℕ → OmegaOne := fun n ↦ (u (ψ (n + N))).out
  have hw : Tendsto w atTop (𝓝 c) := hc.comp (tendsto_add_atTop_nat N)
  have hD := isClosed_mk_image hw.isCompact_insert_range.isClosed
    (RankExtension.finite_derived_sequence hw)
  have hzD : z ∉ Rank.mk '' insert c (range w) := by
    rintro ⟨y, hy, rfl⟩
    rcases hy with rfl | ⟨n, hn⟩
    · exact hne rfl
    · exact hN (n + N) (Nat.le_add_left N n) (by simp [← hn, w])
  have ht : Tendsto (fun n ↦ u (ψ (n + N))) atTop (𝓝 z) :=
    hz.comp ((hψ.tendsto_atTop).comp (tendsto_add_atTop_nat N))
  obtain ⟨n, hn⟩ := (ht.eventually (hD.isOpen_compl.eventually_mem hzD)).exists
  exact hn ⟨w n, mem_insert_of_mem _ (mem_range_self n), rfl⟩

instance : UniqueSequentialLimitsSpace Rank where
  eq_of_tendsto {u a b} ha hb := by
    obtain ⟨c, ψ, hψ, hc⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (u n).out
    rw [eq_of_tendsto ha hψ hc, eq_of_tendsto hb hψ hc]

theorem countable_of_infinite_derived {A : Set OmegaOne} (hd : (derivedSet A).Infinite) :
    ∃ D ⊆ A, D.Countable ∧ (derivedSet D).Infinite := by
  obtain ⟨S, hS, hc, hi⟩ := hd.exists_subset_countable_infinite
  have : Countable S := hc.to_subtype
  have hm (x : S) : x.val ∈ closure (A \ {x.val}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp (hS x.property))
  choose v hv ht using fun x : S ↦ mem_closure_iff_seq_limit.mp (hm x)
  let D := ⋃ x : S, range (v x)
  refine ⟨D, iUnion_subset fun x ↦ range_subset_iff.mpr fun n ↦ (hv x n).1,
    countable_iUnion fun _ ↦ countable_range _, hi.mono ?_⟩
  intro a ha
  let x : S := ⟨a, ha⟩
  exact accPt_principal_iff_clusterPt.mpr (mem_closure_iff_clusterPt.mp
    (mem_closure_of_tendsto (ht x) (.of_forall fun n ↦
      ⟨mem_iUnion_of_mem x (mem_range_self n), (hv x n).2⟩)))

instance : CountablyTightSpace Rank where
  out A x hx := by
    by_cases hd : (derivedSet (Rank.mk ⁻¹' A)).Finite
    · have hC := isClosed_mk_image (isClosed_closure (s := Rank.mk ⁻¹' A))
        (by rwa [derivedSet_closure])
      have hsub : A ⊆ Rank.mk '' closure (Rank.mk ⁻¹' A) :=
        fun y hy ↦ ⟨y.out, subset_closure hy, rfl⟩
      obtain ⟨a, ha, rfl⟩ := closure_minimal hsub hC hx
      obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp ha
      exact ⟨range (Rank.mk ∘ v), range_subset_iff.mpr hv, countable_range _,
        mem_closure_of_tendsto ((continuous_mk.tendsto a).comp ht)
          (.of_forall fun n ↦ mem_range_self n)⟩
    · obtain ⟨D, hs, hc, hi⟩ := countable_of_infinite_derived hd
      refine ⟨Rank.mk '' D, image_subset_iff.mpr hs, hc.image _, mem_closure_iff.mpr ?_⟩
      intro U hU hu
      by_contra hn
      have hU' := hU.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hu⟩)
      exact hi (hU'.2.subset
        (derivedSet_mono D _ fun a ha hpt ↦ hn ⟨Rank.mk a, hpt, a, ha, rfl⟩))

end TopologyByExample.RankExtensionOrdinalTrace
