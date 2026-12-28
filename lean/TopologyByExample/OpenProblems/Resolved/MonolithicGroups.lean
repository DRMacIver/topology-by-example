/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.OpenProblems.Resolved.GDeltaIdentity

/-!
# Monolithic countably compact groups

In a monolithic space the closure of a countable set has a countable network. We use this for two
problems of Arhangel'skii and Tkachenko on countably compact Hausdorff groups `G`.

* If `G` is hereditarily normal and monolithic, it is compact, and even metrizable. An infinite
  such group contains a sequence converging to a different point, and Katětov's argument then shows
  that the identity is a `G_δ` point. The key step is a special case of theorems of Eisworth and
  Buzyakova.
* If `G` is monolithic and not metrizable, it contains an uncountable discrete subspace. By
  recursion of length `ω₁` choose points different from the identity, each outside the closure of
  the earlier points and outside fixed neighbourhoods of the earlier points whose closures miss the
  identity. If no such point were left, the identity would be a `G_δ` point.

## References

* R. Z. Buzyakova, *On hereditarily normal topological groups*, Fund. Math. 219 (2012), 245–251.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MonolithicGroups

open GDeltaIdentity ArhangelskiiTkachenkoGroups1

/-- An infinite monolithic countably compact Hausdorff space contains a sequence converging to a
point different from all its terms. -/
private theorem exists_tendsto {X : Type*} [TopologicalSpace X] [T3Space X] [Infinite X]
    [CountablyCompactSpace X] (h : IsMonolithicSpace X) :
    ∃ (s : ℕ → X) (a : X), (∀ n, s n ≠ a) ∧ Tendsto s atTop (𝓝 a) := by
  let e := Infinite.natEmbedding X
  let K : Set X := closure (range e)
  obtain ⟨N, hN, hn⟩ := countable_network h (countable_range e)
  have : CountablyCompactSpace K :=
    isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact
  obtain ⟨a, haK, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt e
    (.of_forall fun _ ↦ mem_univ _)
  have hle : map e atTop ≤ 𝓟 (range e) :=
    le_principal_iff.2 (mem_map.2 (univ_mem' mem_range_self))
  have haK : a ∈ K := mem_closure_iff_clusterPt.2 (ClusterPt.mono ha hle)
  obtain ⟨W, hW, hWa⟩ := exists_nhds_of_network hN hn a
  have hgen : (𝓝 (⟨a, haK⟩ : K)).IsCountablyGenerated :=
    isCountablyGenerated_nhds (fun n ↦ Subtype.val ⁻¹' W n)
      (fun n ↦ continuous_subtypeVal.continuousAt.preimage_mem_nhds (hW n))
      fun x hx ↦ Subtype.ext (hWa x x.property hx)
  have hne : (𝓝[≠] (⟨a, haK⟩ : K)).NeBot := by
    rw [← mem_closure_iff_nhdsWithin_neBot, mem_closure_iff_nhds]
    intro U hU
    obtain ⟨V, hV, hVU⟩ := mem_nhds_subtype _ _ _ |>.mp hU
    have hev : ∀ᶠ n in atTop, e n ≠ a := by
      rw [← Nat.cofinite_eq_atTop]
      exact e.injective.tendsto_cofinite.eventually (eventually_cofinite_ne a)
    obtain ⟨n, hn, hna⟩ := ((ha.frequently hV).and_eventually hev).exists
    exact ⟨⟨e n, subset_closure (mem_range_self n)⟩, hVU hn, fun h ↦ hna (congrArg Subtype.val h)⟩
  obtain ⟨s, hs⟩ := exists_seq_tendsto (𝓝[≠] (⟨a, haK⟩ : K))
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hs.eventually self_mem_nhdsWithin)
  refine ⟨fun n ↦ (s (n + m)).val, a,
    fun n h ↦ hm (n + m) (Nat.le_add_left _ _) (Subtype.ext h), ?_⟩
  exact ((continuous_subtypeVal.tendsto _).comp (hs.mono_right nhdsWithin_le_nhds)).comp
    (tendsto_add_atTop_nat m)

/-- A hereditarily normal monolithic countably compact Hausdorff group is compact. -/
public theorem op1124 :
    At422MonolithicHereditarilyNormalCountablyCompactGroupCompact := by
  intro G _ _ _ _ hm _
  rcases finite_or_infinite G with hf | hi
  · infer_instance
  obtain ⟨s, a, hs, ht⟩ := exists_tendsto hm
  obtain ⟨W, hW, h⟩ := exists_nhds_of_tendsto hs ht
  have := metrizableSpace W hW h
  let _ : MetricSpace G := metrizableSpaceMetric G
  exact compactSpace_iff_seqCompactSpace.mpr inferInstance

/-- A monolithic countably compact Hausdorff group which is not metrizable has an uncountable
discrete subspace. -/
public theorem op1921 :
    At423MonolithicNonMetrizableCountablyCompactGroupUncountableDiscrete := by
  intro G _ _ _ _ hm _ hM
  -- neighbourhoods whose closures miss the identity
  have hO (x : G) : ∃ O : Set G, IsOpen O ∧ (x ≠ 1 → x ∈ O ∧ (closure O)ᶜ ∈ 𝓝 1) := by
    by_cases hx : x = 1
    · exact ⟨∅, isOpen_empty, fun h ↦ (h hx).elim⟩
    obtain ⟨U, V, hU, hV, hxU, hV1, hd⟩ := t2_separation hx
    refine ⟨U, hU, fun _ ↦ ⟨hxU, mem_of_superset (hV.mem_nhds hV1) ?_⟩⟩
    exact (hd.closure_left hV).subset_compl_left
  choose O hO hO1 using hO
  have step (C : Set G) (hC : C.Countable) (h1 : 1 ∉ C) :
      ∃ y, y ≠ 1 ∧ y ∉ closure C ∧ ∀ c ∈ C, y ∉ O c := by
    by_contra! hno
    obtain ⟨N, hN, hn⟩ := countable_network hm hC
    obtain ⟨W, hW, hWC⟩ := exists_nhds_of_network hN hn 1
    rcases C.eq_empty_or_nonempty with rfl | hne
    · refine hM (metrizableSpace (fun _ ↦ univ) (fun _ ↦ univ_mem) fun x _ ↦ ?_)
      by_contra hx
      obtain ⟨c, hc, -⟩ := hno x hx (by simp)
      exact hc
    obtain ⟨c, rfl⟩ := hC.exists_eq_range hne
    have hc1 (n : ℕ) : c n ≠ 1 := fun h ↦ h1 (h ▸ mem_range_self n)
    refine hM (metrizableSpace (fun n ↦ W n ∩ (closure (O (c n)))ᶜ)
      (fun n ↦ inter_mem (hW n) (hO1 _ (hc1 n)).2) fun x hx ↦ ?_)
    by_contra hx1
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hno x hx1 fun hcl ↦ hx1 (hWC x hcl fun n ↦ (hx n).1)
    exact (hx n).2 (subset_closure hn)
  choose! f hf1 hfc hfO using step
  let x : OmegaOne → G := wellFounded_lt.fix fun α ih ↦
    f (range fun β : Iio α ↦ ih β.val β.property)
  have hx (α : OmegaOne) : x α = f (x '' Iio α) := by
    rw [image_eq_range]
    exact wellFounded_lt.fix_eq _ α
  have hcount (α : OmegaOne) : (x '' Iio α).Countable := (OmegaOne.countable_Iio α).image x
  have h1 (α : OmegaOne) : x α ≠ 1 := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hx]
      refine hf1 _ (hcount α) ?_
      rintro ⟨β, hβ, he⟩
      exact ih β hβ he
  have hnot (α : OmegaOne) : (1 : G) ∉ x '' Iio α := by
    rintro ⟨β, -, he⟩
    exact h1 β he
  have hcl (α : OmegaOne) : x α ∉ closure (x '' Iio α) := by
    rw [hx α]
    exact hfc _ (hcount α) (hnot α)
  have hOx {β α : OmegaOne} (h : β < α) : x α ∉ O (x β) := by
    rw [hx α]
    exact hfO _ (hcount α) (hnot α) _ (mem_image_of_mem x h)
  have hinj : Function.Injective x := by
    have hlt {β α : OmegaOne} (h : β < α) : x β ≠ x α := fun he ↦
      hcl α (he ▸ subset_closure (mem_image_of_mem x h))
    intro β α he
    exact le_antisymm (not_lt.1 fun h ↦ hlt h he.symm) (not_lt.1 fun h ↦ hlt h he)
  refine ⟨range x, fun hc ↦ ?_, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  · have : Countable OmegaOne := by
      have := hc.to_subtype
      exact (rangeFactorization_injective.2 hinj).countable
    exact not_countable this
  · rintro _ ⟨α, rfl⟩
    refine ⟨O (x α) ∩ (closure (x '' Iio α))ᶜ, (hO _).inter isClosed_closure.isOpen_compl, ?_⟩
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨⟨hy, hy'⟩, β, rfl⟩
      rcases lt_trichotomy α β with h | rfl | h
      · exact (hOx h hy).elim
      · rfl
      · exact (hy' (subset_closure (mem_image_of_mem x h))).elim
    · rintro _ rfl
      exact ⟨⟨(hO1 _ (h1 α)).1, hcl α⟩, mem_range_self α⟩

end TopologyByExample.OpenProblems.Resolved.MonolithicGroups
