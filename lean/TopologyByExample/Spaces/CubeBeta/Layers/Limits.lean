/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Leaves
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergence and coherence after adjoining leaves

A projection on the original space allows simultaneous tests for
sequences, compact saturated sets and common limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Countably many tests for convergent sequences

To amalgamate countably many converging sets it suffices to have a
countable family refining the neighbourhoods of a point, each member
of which contains the tail of every sequence converging to the point.
The members themselves need not be neighbourhoods.
-/

section

open Set Filter Topology Function

variable {Y : Type*} [TopologicalSpace Y]

/-- A countable family refining every neighbourhood and eventually containing
each sequence converging to the point. -/
def SequenceTests (x : Y) : Prop :=
  ∃ B : ℕ → Set Y, (∀ U ∈ 𝓝 x, ∃ n, B n ⊆ U) ∧
    ∀ (u : ℕ → Y), Tendsto u atTop (𝓝 x) → ∀ n, ∀ᶠ m in atTop, u m ∈ B n

theorem sequenceTests_of_isolated {x : Y} (h : IsOpen {x}) : SequenceTests x :=
  ⟨fun _ ↦ {x}, fun _ hu ↦ ⟨0, singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩,
    fun _ ht _ ↦ ht (h.mem_nhds rfl)⟩

private theorem finite_exception {x : Y} {A B : Set Y} (h : Alpha.Converges x A)
    (hb : ∀ (u : ℕ → Y), Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n ∈ B) :
    (A \ B).Finite := by
  by_contra hn
  have hi : (A \ B).Infinite := hn
  let e := Set.Infinite.natEmbedding _ hi
  let u : ℕ → Y := fun n ↦ e n
  have hinj : Injective u := Subtype.val_injective.comp e.injective
  have ht : Tendsto u atTop (𝓝 x) := by
    intro U hu
    have hf := ((h U hu).preimage hinj.injOn).compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at hf
    change u ⁻¹' U ∈ (atTop : Filter ℕ)
    exact mem_of_superset hf fun n hh ↦ by
      by_contra h'
      exact hh ⟨(e n).property.1, h'⟩
  obtain ⟨n, hm⟩ := (hb u ht).exists
  exact (e n).property.2 hm

theorem alpha_one_of_tests (h : ∀ x : Y, SequenceTests x) : Alpha.Space .one Y := by
  constructor
  intro x s hs _
  obtain ⟨B, hb, he⟩ := h x
  let C (n : ℕ) := ⋂ k ∈ Finset.range (n + 1), B k
  have hc (n : ℕ) : (s n \ C n).Finite := by
    apply finite_exception (hs n).2.2
    intro u hu
    change u ⁻¹' C n ∈ (atTop : Filter ℕ)
    simp only [C, preimage_iInter]
    exact (biInter_finset_mem _).mpr fun k _ ↦ he u hu k
  let A := ⋃ n, s n ∩ C n
  have ha : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hf (n : ℕ) : (s n \ A).Finite := (hc n).subset fun y hy ↦
    ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, hy.1, h⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha, ?_, ?_, hf⟩
  · exact ((hs 0).2.1.sdiff (hf 0)).mono fun _ hy ↦ by
      by_contra hn
      exact hy.2 ⟨hy.1, hn⟩
  intro U hu
  obtain ⟨k, hk⟩ := hb _ hu
  refine ((finite_Iio k).biUnion (t := fun n ↦ s n \ U) fun n _ ↦
    (hs n).2.2 U hu).subset ?_
  rintro y ⟨hy, hyu⟩
  obtain ⟨n, hys, hyc⟩ := mem_iUnion.mp hy
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun hkn ↦ hyu (hk (mem_iInter₂.mp hyc k
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))))), hys, hyu⟩

namespace Leaves

variable {R : Set Y}

/-- Collapse the leaves and send the hub to a chosen point. -/
def project (x : Y) : Leaves R → Y
  | hub => x
  | old y => y
  | leaf r _ => r.val

theorem project_tendsto (x : Y) :
    Tendsto (project (R := R) x) (𝓝 (old x)) (𝓝 x) := by
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  change project x ⁻¹' U ∈ 𝓝 (old (R := R) x)
  refine mem_of_superset ((isOpen_grow (R := R) ho).mem_nhds (x := old x) hx) ?_
  rintro (_ | y | ⟨r, i⟩) h
  · exact hv hx
  · exact hv h
  exact hv h

theorem tests (h : ∀ y : Y, SequenceTests y) (x : Leaves R) : SequenceTests x := by
  by_cases hx : x ∈ added R
  · exact sequenceTests_of_isolated (added_open.mp hx)
  obtain ⟨y, rfl⟩ := not_forall_not.mp hx
  obtain ⟨B, hb, he⟩ := h y
  refine ⟨fun n ↦ grow (B n), ?_, fun u hu n ↦ ?_⟩
  · intro U hu
    obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := hb _ (ho.1.mem_nhds hy)
    exact ⟨n, (grow_subset ho hy hn).trans hv⟩
  filter_upwards [he _ ((project_tendsto y).comp hu) n] with k hk
  change project y (u k) ∈ B n at hk
  cases h' : u k <;> rw [h'] at hk
  · trivial
  · exact hk
  exact hk

end Leaves

end

/-! ## A criterion for coherence after adjoining private leaves

Assume that an ultrafilter carried by a compact set admits a limit
specializing to every other limit. Project a compact set of the enlarged
space to the original space after removing the hub. This lets us apply
the criterion to every ultrafilter on an intersection of two compact
saturated sets whose limits are not isolated.
-/

section

open Set Filter Topology Function

variable {Y : Type} [TopologicalSpace Y]

/-- Every ultrafilter carried by a compact set has a limit specializing
to each of its other limits. -/
def CommonLimit (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (K : Set Y), IsCompact K → ∀ f : Ultrafilter Y, K ∈ f →
    ∃ z, f.toFilter ≤ 𝓝 z ∧ ∀ x, f.toFilter ≤ 𝓝 x → z ⤳ x

namespace Leaves

variable {R : Set Y}

omit [TopologicalSpace Y] in
theorem project_mem {a : Y} {x : Leaves R} (hx : x ≠ hub) (U : Set Y) :
    project a x ∈ U ↔ x ∈ grow U := by
  cases x with
  | hub => exact (hx rfl).elim
  | old _ | leaf _ _ => rfl

theorem compact_project (a : Y) {K : Set (Leaves R)} (hk : IsCompact K) :
    IsCompact (project a '' (K \ {hub})) := by
  apply (hk.diff open_hub).image_of_continuousOn
  intro x hx U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  change project a ⁻¹' U ∈ 𝓝[K \ {hub}] x
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    ((isOpen_grow ho).mem_nhds ((project_mem hx.2 V).mp hm))] with z hz hz'
  exact hv ((project_mem hz.2 V).mpr hz')

theorem project_limit {f : Ultrafilter (Leaves R)}
    (hf : ({hub}ᶜ : Set (Leaves R)) ∈ f) (a x : Y) :
    (f.map (project a)).toFilter ≤ 𝓝 x ↔ f.toFilter ≤ 𝓝 (old x) := by
  rw [le_nhds_iff, le_nhds_iff]
  constructor
  · intro h U hx ho
    have he : project a ⁻¹' (old ⁻¹' U) ∈ f :=
      Ultrafilter.mem_map.mp (h _ hx ho.1)
    exact mem_of_superset (inter_mem hf he) fun z hz ↦
      grow_subset ho hx Subset.rfl ((project_mem hz.1 _).mp hz.2)
  intro h U hx ho
  refine Ultrafilter.mem_map.mpr ?_
  have hg : grow (R := R) U ∈ f := h _ hx (isOpen_grow ho)
  exact mem_of_superset (inter_mem hf hg) fun z hz ↦ (project_mem hz.1 _).mpr hz.2

private theorem saturated_mem {K : Set (Leaves R)} (hs : IsSaturated K) {x z : Y}
    (hx : old x ∈ K) (hz : z ⤳ x) : old z ∈ K :=
  hs.subset (mem_saturation_iff.mpr ⟨_, hx,
    specLE_iff_specializes.mpr (hz.map old_embedding.continuous)⟩)

theorem coherent (h : CommonLimit Y) : CoherentSpace (Leaves R) := by
  refine ⟨fun K L hk hs hl ht ↦ isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_⟩
  by_cases hp : ∃ z : Leaves R, {z} ∈ f
  · obtain ⟨z, hz⟩ := hp
    obtain ⟨_, rfl, hm⟩ := Filter.nonempty_of_mem (inter_mem hz hf)
    exact ⟨_, hm, le_nhds_iff.mpr fun _ ha _ ↦ mem_of_superset hz
      (singleton_subset_iff.mpr ha)⟩
  have ho (A : Set (Leaves R)) (ha : IsCompact A) (hA : A ∈ f) :
      ∃ x : Y, old x ∈ A ∧ f.toFilter ≤ 𝓝 (old x) := by
    obtain ⟨x, hx, hh⟩ := ha.ultrafilter_le_nhds' f hA
    have hm : x ∉ added R := fun h' ↦ hp ⟨x, hh ((added_open.mp h').mem_nhds rfl)⟩
    obtain ⟨y, rfl⟩ := not_forall_not.mp hm
    exact ⟨y, hx, hh⟩
  have hm : ({hub}ᶜ : Set (Leaves R)) ∈ f := Ultrafilter.compl_mem_iff_notMem.mpr
    fun he ↦ hp ⟨_, he⟩
  have hfK : K ∈ f := mem_of_superset hf inter_subset_left
  obtain ⟨a, ha, hfa⟩ := ho K hk hfK
  obtain ⟨b, hb, hfb⟩ := ho L hl (mem_of_superset hf inter_subset_right)
  have hfm : project a '' (K \ {hub}) ∈ f.map (project a) :=
    Ultrafilter.mem_map.mpr (mem_of_superset (inter_mem hfK hm)
      (subset_preimage_image ..))
  obtain ⟨z, hz, h'⟩ := h _ (compact_project a hk) _ hfm
  exact ⟨_, ⟨saturated_mem hs ha (h' _ ((project_limit hm _ _).mpr hfa)),
    saturated_mem ht hb (h' _ ((project_limit hm _ _).mpr hfb))⟩, (project_limit hm _ _).mp hz⟩

end Leaves

end

/-! ## A coherence obstruction from two limits

A sequence of joints may converge to two points with no common
specializing point. The corresponding leaves converge to both. Saturate
the sequence together with each limit. Their intersection lies in the
discrete part and cannot be compact.
-/

section

open Set Filter Topology Function

namespace Leaves

variable {Y : Type} [TopologicalSpace Y] {R : Set Y}

theorem separate_limits {a b : Y} (h : ¬∃ z, z ⤳ a ∧ z ⤳ b)
    {u : ℕ → R} (ha : Tendsto (fun i ↦ (u i).val) atTop (𝓝 a))
    (hb : Tendsto (fun i ↦ (u i).val) atTop (𝓝 b)) : ¬CoherentSpace (Leaves R) := by
  intro hc
  let v (n : ℕ) := leaf (u n) false
  let K (x : Y) := saturation (insert (old x) (range v))
  have hk (x : Y) (ht : Tendsto (fun i ↦ (u i).val) atTop (𝓝 x)) : IsCompact (K x) := by
    have hv : Tendsto v atTop (𝓝 (old x)) := by
      refine tendsto_nhds.mpr fun U ho hx ↦ ?_
      exact (ht.eventually (ho.1.eventually_mem hx)).mono fun i hi ↦ ho.2.2 (u i) hi false
    exact IsCompact.saturation hv.isCompact_insert_range
  have hs {x z : Y} (hz : old z ∈ K x) : z ⤳ x := by
    obtain ⟨w, hw, h'⟩ := mem_saturation_iff.mp hz
    have hm := specLE_iff_specializes.mp h'
    rcases hw with rfl | ⟨n, rfl⟩
    · exact old_embedding.isInducing.specializes_iff.mp hm
    have he : old z = leaf (u n) false := hm.mem_open (open_leaf _ _) rfl
    cases he
  have hh := hc.isCompact_inter _ _ (hk a ha) (isSaturated_saturation _)
    (hk b hb) (isSaturated_saturation _)
  have hm (x : Y) (n : ℕ) : v n ∈ K x := subset_saturation _ (.inr (mem_range_self n))
  obtain ⟨z, hz, ht⟩ := hh.exists_mapClusterPt (u := v) (f := atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun n ↦ ⟨hm a n, hm b n⟩)))
  have hadd : z ∈ added R := by
    rintro x rfl
    exact h ⟨x, hs hz.1, hs hz.2⟩
  have hf := mapClusterPt_iff_frequently.mp ht _ ((added_open.mp hadd).mem_nhds rfl)
  obtain ⟨n, hn⟩ := hf.exists
  have hz' {x : Y} (hx : Tendsto (fun i ↦ (u i).val) atTop (𝓝 x)) : (u n).val ⤳ x := by
    refine specializes_iff_forall_open.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi, hi'⟩ := (hf.and_eventually (hx.eventually (ho.eventually_mem hu))).exists
    have he : u n = u i := (leaf.inj ((show v n = z from hn).trans
      (show v i = z from hi).symm)).1
    rw [he]
    exact hi'
  exact h ⟨_, hz' ha, hz' hb⟩

end Leaves

end

end TopologyByExample.CubeBeta.Layers
