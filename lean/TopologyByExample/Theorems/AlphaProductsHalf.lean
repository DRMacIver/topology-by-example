/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPerturbations
public import TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The missing case for α₁.₅ products

If the second factor has no injective convergent sequence, then over a limit
in that factor only finitely many coordinate values need attention. On each
of these slices use α₁.₅ in the first factor, shrinking the infinite set of
surviving row indices at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The only values that can occur infinitely often are those in the intersection
of all neighbourhoods of the limit. -/
private theorem finite_saturation (h : ¬HasNontrivialConvergentSequence Y) (y : Y) :
    {z | ∀ U ∈ 𝓝 y, z ∈ U}.Finite := by
  by_contra hi
  have hc : Converges y {z | ∀ U ∈ 𝓝 y, z ∈ U} :=
    fun U hu ↦ finite_empty.subset fun _ hz ↦ (hz.2 (hz.1 U hu)).elim
  obtain ⟨f, hf, -, ht⟩ := tendsto_of_infinite hc hi
  exact h ⟨f, y, hf, ht⟩

/-- A converging set projects almost entirely into the saturation of the limit
when the target has no injective convergent sequence. -/
private theorem almost_saturation {f : X → Y} (hf : Continuous f)
    (h : ¬HasNontrivialConvergentSequence Y) {x : X} {S : Set X} (hs : Converges x S) :
    (S \ f ⁻¹' {z | ∀ U ∈ 𝓝 (f x), z ∈ U}).Finite := by
  let K := {z | ∀ U ∈ 𝓝 (f x), z ∈ U}
  have hc : Converges (f x) (f '' S) := by
    intro U hu
    refine ((hs _ (hf.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, hn⟩, rfl⟩
  have hi : (f '' S).Finite := by
    by_contra hin
    obtain ⟨g, hg, -, ht⟩ := tendsto_of_infinite hc hin
    exact h ⟨g, f x, hg, ht⟩
  have fin (y : Y) (hy : y ∈ f '' S \ K) : {z ∈ S | f z = y}.Finite := by
    have hn : ¬∀ U ∈ 𝓝 (f x), y ∈ U := hy.2
    push Not at hn
    obtain ⟨U, hu, hyu⟩ := hn
    exact (hs _ (hf.continuousAt.preimage_mem_nhds hu)).subset fun z hz ↦
      ⟨hz.1, fun h' ↦ hyu (hz.2 ▸ (show f z ∈ U from h'))⟩
  exact (hi.sdiff.biUnion fin).subset fun z hz ↦
    mem_iUnion₂.mpr ⟨f z, ⟨mem_image_of_mem _ hz.1, hz.2⟩, hz.1, rfl⟩

/-- On one slice, discard rows until either all remaining rows are finite
or α₁.₅ supplies a single converging set almost containing them. -/
private theorem half_rows (h : Space .half X) (x : X) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ Converges x (s n)) (hd : Pairwise (Disjoint on s))
    {J : Set ℕ} (hj : J.Infinite) :
    ∃ I ⊆ J, I.Infinite ∧ ∃ A : Set X, Converges x A ∧ ∀ n ∈ I, (s n \ A).Finite := by
  let F := {n ∈ J | (s n).Finite}
  by_cases hf : F.Infinite
  · exact ⟨F, sep_subset _ _, hf, ∅, fun _ _ ↦ finite_empty.sdiff, fun _ hn ↦ hn.2.sdiff⟩
  let u := (hj.sdiff (not_infinite.mp hf)).natEmbedding _
  let e (n) := (u n).val
  have he : Injective e := Subtype.val_injective.comp u.injective
  have hi (n) : (s (e n)).Infinite := fun h ↦ (u n).property.2 ⟨(u n).property.1, h⟩
  obtain ⟨A, -, -, -, ha, hit⟩ := h.out x (s ∘ e)
    (fun n ↦ ⟨(hs _).1, hi n, (hs _).2⟩) (fun _ _ _ h ↦ hd (he.ne h))
  change {n | (s (e n) \ A).Finite}.Infinite at hit
  refine ⟨_, image_subset_iff.mpr (fun n _ ↦ (u n).property.1), hit.image he.injOn, A, ha, ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hn

omit [TopologicalSpace Y] in
/-- Finite iteration gives one infinite set of indices and one converging set
working on all slices. -/
private theorem half_slices (h : Space .half X) (x : X) (r : Y → ℕ → Set X)
    (hr : ∀ y n, (r y n).Countable ∧ Converges x (r y n))
    (hd : ∀ y, Pairwise (Disjoint on r y)) {K : Set Y} (hk : K.Finite) :
    ∃ J : Set ℕ, J.Infinite ∧ ∃ A : Set X, Converges x A ∧
      ∀ y ∈ K, ∀ n ∈ J, (r y n \ A).Finite := by
  induction K, hk using Set.Finite.induction_on with
  | empty =>
    exact ⟨univ, infinite_univ, ∅, fun _ _ ↦ finite_empty.sdiff, by simp⟩
  | @insert y K _ _ ih =>
    obtain ⟨J, hj, A, ha, hA⟩ := ih
    obtain ⟨I, hi, hi', B, hb, hB⟩ := half_rows h x (r y) (hr y) (hd y) hj
    refine ⟨I, hi', A ∪ B, fun U hu ↦ ((ha U hu).union (hb U hu)).subset ?_, ?_⟩
    · rintro z ⟨hz, hn⟩
      exact hz.imp (fun h ↦ ⟨h, hn⟩) fun h ↦ ⟨h, hn⟩
    rintro z (rfl | hz) n hn
    · exact (hB n hn).subset (sdiff_subset_sdiff Subset.rfl subset_union_right)
    exact (hA z hz n (hi hn)).subset (sdiff_subset_sdiff Subset.rfl subset_union_left)

/-- An α₁.₅ factor can be multiplied by a space without a nontrivial convergent
sequence, even when limits are not unique. -/
theorem half_prod_of_no_sequence (hx : Space .half X) (hy : ¬HasNontrivialConvergentSequence Y) :
    Space .half (X × Y) := by
  constructor
  rintro ⟨x, y⟩ s hs hd
  let K := {z | ∀ U ∈ 𝓝 y, z ∈ U}
  have hk : K.Finite := finite_saturation hy y
  let r (z : Y) (n : ℕ) := (fun a ↦ (a, z)) ⁻¹' s n
  have hr (z : Y) (n : ℕ) : (r z n).Countable ∧ Converges x (r z n) := by
    have hi : Injective (fun a : X ↦ (a, z)) := fun _ _ h ↦ (Prod.mk.inj h).1
    refine ⟨(hs n).1.preimage hi, fun U hu ↦ ?_⟩
    exact (((hs n).2.2 _ (continuous_fst.continuousAt.preimage_mem_nhds hu)).preimage
      hi.injOn).subset fun _ h ↦ h
  obtain ⟨J, hj, A, ha, hit⟩ := half_slices hx x r hr
    (fun _ _ _ h ↦ (hd rfl h).preimage _) hk
  let B := (⋃ n, s n) ∩ (A ×ˢ K)
  have cap (n : ℕ) (hn : n ∈ J) : (s n \ B).Finite := by
    have hh : (s n \ Prod.snd ⁻¹' K).Finite :=
      almost_saturation continuous_snd hy (hs n).2.2
    have he (z : Y) (hz : z ∈ K) := (hit z hz n hn).image fun a ↦ (a, z)
    refine (hh.union (hk.biUnion he)).subset ?_
    rintro ⟨a, z⟩ ⟨hsn, hnb⟩
    by_cases hz : z ∈ K
    · exact .inr (mem_iUnion₂.mpr ⟨z, hz, a, ⟨hsn,
        fun haz ↦ hnb ⟨subset_iUnion s n hsn, haz, hz⟩⟩, rfl⟩)
    exact .inl ⟨hsn, hz⟩
  obtain ⟨n, hn⟩ := hj.nonempty
  refine ⟨B, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ?_, ?_, hj.mono cap⟩
  · exact fun hf ↦ (hs n).2.1 (.of_sdiff (cap n hn) hf)
  intro W hw
  obtain ⟨U, hu, V, hv, hw⟩ := mem_nhds_prod_iff.mp hw
  exact ((ha U hu).prod hk).subset fun _ h ↦
    ⟨⟨h.1.2.1, fun h' ↦ h.2 (hw ⟨h', h.1.2.2 V hv⟩)⟩, h.1.2.2⟩

/-- Exact binary product criterion for the intermediate property α₁.₅. -/
theorem half_prod_iff [Nonempty X] [Nonempty Y] : Space .half (X × Y) ↔
    (Space .one X ∧ Space .one Y) ∨
    (Space .half X ∧ ¬HasNontrivialConvergentSequence Y) ∨
    (Space .half Y ∧ ¬HasNontrivialConvergentSequence X) := by
  have hc := space_iff (k := .half) (Homeomorph.prodComm X Y)
  constructor
  · intro h
    by_cases hy : HasNontrivialConvergentSequence Y
    · by_cases hx : HasNontrivialConvergentSequence X
      · exact .inl ⟨one_of_half_prod h hy, one_of_half_prod (hc.mp h) hx⟩
      exact .inr (.inr ⟨of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X)), hx⟩)
    exact .inr (.inl ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)), hy⟩)
  rintro (⟨_, _⟩ | ⟨hx, hy⟩ | ⟨hy, hx⟩)
  · exact one_half one_prod
  · exact half_prod_of_no_sequence hx hy
  exact hc.mpr (half_prod_of_no_sequence hy hx)

end TopologyByExample.Alpha
