/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.SineContinuumNetwork
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers

/-!
# A compact extension built from a countable compact cover

On the square of a connected σ-compact space, use complements of compact squares
as a countable base at a new point. Each complement is connected, since it is a
union of horizontal and vertical lines meeting a common cross. An open copy of
the old square preserves any obstruction to local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactSquareExhaustion

private abbrev S := SineContinuumNetwork.Space
private abbrev Y := S × ℝ

private noncomputable def box (n : ℕ) := compactCovering Y n ×ˢ compactCovering Y n

private theorem mono_box : Monotone box := fun _ _ h ↦
  prod_mono (compactCovering_subset Y h) (compactCovering_subset Y h)

private theorem box_compact (n : ℕ) : IsCompact (box n) :=
  (isCompact_compactCovering Y n).prod (isCompact_compactCovering Y n)

private theorem outside (n : ℕ) : ∃ a : Y, a ∉ compactCovering Y n := by
  by_contra! he
  have h := (isCompact_compactCovering Y n).image continuous_snd
  apply noncompact_univ ℝ
  refine h.of_isClosed_subset isClosed_univ fun r _ ↦ ?_
  exact ⟨(Classical.arbitrary S, r), he _, rfl⟩

private theorem connected_tail (n : ℕ) : IsConnected (box n)ᶜ := by
  obtain ⟨a, ha⟩ := outside n
  have hor (x : Y) := isPreconnected_range
    (show Continuous (fun y : Y ↦ (x, y)) from continuous_const.prodMk continuous_id)
  have ver (y : Y) := isPreconnected_range
    (show Continuous (fun x : Y ↦ (x, y)) from continuous_id.prodMk continuous_const)
  refine ⟨⟨(a, a), fun h ↦ ha h.1⟩, isPreconnected_of_forall (a, a) ?_⟩
  rintro ⟨x, y⟩ h
  by_cases hx : x ∈ compactCovering Y n
  · have hy : y ∉ compactCovering Y n := fun h' ↦ h ⟨hx, h'⟩
    refine ⟨_, ?_, Or.inl (mem_range_self a), Or.inr (mem_range_self x),
      (hor a).union (a, y) (mem_range_self y) (mem_range_self a) (ver y)⟩
    rintro _ (⟨z, rfl⟩ | ⟨z, rfl⟩) hb
    · exact ha hb.1
    · exact hy hb.2
  · refine ⟨_, ?_, Or.inl (mem_range_self a), Or.inr (mem_range_self y),
      (ver a).union (x, a) (mem_range_self x) (mem_range_self a) (hor x)⟩
    rintro _ (⟨z, rfl⟩ | ⟨z, rfl⟩) hb
    · exact ha hb.2
    · exact hx hb.1

private inductive X
  | tip
  | old (x : Y × Y)

private instance : TopologicalSpace X where
  IsOpen W := IsOpen (X.old ⁻¹' W) ∧ (X.tip ∈ W → ∃ n, (box n)ᶜ ⊆ X.old ⁻¹' W)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 h.1
    obtain ⟨n, hn⟩ := hv.2 h.2
    exact ⟨max m n, subset_inter ((compl_subset_compl.mpr
      (mono_box (le_max_left m n))).trans hm) ((compl_subset_compl.mpr
        (mono_box (le_max_right m n))).trans hn)⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hw ↦ (hu W hw).1
    obtain ⟨W, hw, hx⟩ := mem_sUnion.mp h
    obtain ⟨n, hn⟩ := (hu W hw).2 hx
    exact ⟨n, hn.trans (preimage_mono (subset_sUnion_of_mem hw))⟩

private theorem old_open : IsOpenEmbedding X.old := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (fun _ _ h ↦ X.old.inj h) fun W hw ↦ ?_
  have hi : Function.Injective X.old := fun _ _ h ↦ X.old.inj h
  refine ⟨by rwa [hi.preimage_image], ?_⟩
  rintro ⟨z, _, h⟩
  cases h

private noncomputable def basic (n : ℕ) := insert X.tip (X.old '' (box n)ᶜ)

private theorem open_basic (n : ℕ) : IsOpen (basic n) := by
  have h : X.old ⁻¹' basic n = (box n)ᶜ := by ext x; simp [basic]
  exact ⟨h.symm ▸ (box_compact n).isClosed.isOpen_compl, fun _ ↦ ⟨n, h.ge⟩⟩

private theorem basis : (𝓝 X.tip).HasBasis (fun _ : ℕ ↦ True) basic := by
  constructor
  intro W
  constructor
  · intro h
    obtain ⟨U, hu, ho, ht⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := ho.2 ht
    exact ⟨n, trivial, insert_subset (hu ht) ((image_subset_iff.mpr hn).trans hu)⟩
  · rintro ⟨n, -, hn⟩
    exact mem_of_superset ((open_basic n).mem_nhds (mem_insert _ _)) hn

private instance : T1Space X := by
  constructor
  rintro (_ | ⟨x, y⟩)
  · rw [← isOpen_compl_iff]
    have e : X.old ⁻¹' ({X.tip} : Set X) = ∅ := by ext x; simp
    exact ⟨by rw [preimage_compl, e]; simp, fun h ↦ (h rfl).elim⟩
  · rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ ↦ ?_⟩
    · have e : X.old ⁻¹' ({X.old (x, y)} : Set X) = {(x, y)} := by ext z; simp
      rw [preimage_compl, e]
      exact isClosed_singleton.isOpen_compl
    obtain ⟨i, hi⟩ := exists_mem_compactCovering x
    obtain ⟨j, hj⟩ := exists_mem_compactCovering y
    refine ⟨max i j, fun z hz he ↦ ?_⟩
    have e : z = (x, y) := X.old.inj he
    exact hz (e.symm ▸ (show (x, y) ∈ box (max i j) from
      ⟨compactCovering_subset Y (le_max_left i j) hi,
       compactCovering_subset Y (le_max_right i j) hj⟩))

private instance : FirstCountableTopology X := by
  constructor
  rintro (_ | z)
  · exact basis.isCountablyGenerated
  · rw [← old_open.map_nhds_eq]
    infer_instance

private instance : CompactSpace X := by
  classical
  refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ X.tip))
  obtain ⟨n, hn⟩ := (ho i).2 hi
  obtain ⟨F, hf⟩ := ((box_compact n).image old_open.continuous).elim_finite_subcover U ho
    ((subset_univ _).trans hc)
  refine ⟨insert i F, ?_⟩
  rintro (_ | z) _
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  by_cases hz : z ∈ box n
  · obtain ⟨j, hj, hjz⟩ := mem_iUnion₂.mp (hf (mem_image_of_mem _ hz))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjz⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hn hz⟩

private theorem conn_basic (n : ℕ) : IsConnected (basic n) := by
  refine ((connected_tail n).image _ old_open.continuous.continuousOn).subset_closure
    (subset_insert _ _) (insert_subset ?_ subset_closure)
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨m, -, hm⟩ := basis.mem_iff.mp hu
  obtain ⟨z, hz⟩ := (connected_tail (max n m)).nonempty
  exact ⟨X.old z, hm (Or.inr (mem_image_of_mem _ (fun h ↦ hz (mono_box (le_max_right n m) h)))),
    mem_image_of_mem _ (fun h ↦ hz (mono_box (le_max_left n m) h))⟩

private instance : LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  rintro (_ | z) U hu
  · obtain ⟨n, -, hn⟩ := basis.mem_iff.mp hu
    exact ⟨_, hn, open_basic n, mem_insert _ _, conn_basic n⟩
  · obtain ⟨V, hv, ho, hz, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace (Y × Y)) z _
      (old_open.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, image_subset_iff.mpr hv, old_open.isOpenMap _ ho, mem_image_of_mem _ hz,
      hc.image _ old_open.continuous.continuousOn⟩

private instance : SeparableSpace X := by
  have h : univ = insert X.tip (range X.old) := by
    symm
    apply eq_univ_of_forall
    rintro (_ | x)
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self _)
  apply isSeparable_univ_iff.mp
  rw [h]
  rw [← singleton_union]
  exact (finite_singleton _).isSeparable.union (isSeparable_range old_open.continuous)

private abbrev C := UniformCone X

private theorem no_local : ¬ LocallyPathConnectedSpace C := by
  intro h
  have : LocallyPathConnectedSpace X := UniformCone.locallyPathConnectedSpace_of
  have := (locallyPathConnectedSpace_prod_iff.mp
    (locallyPathConnectedSpace_prod_iff.mp old_open.locallyPathConnectedSpace).1).1
  obtain ⟨x, y, hxy⟩ := exists_pair_ne S
  have hp : PathPreconnectedSpace S := pathPreconnectedSpace_of_locallyPathConnectedSpace
  exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (hp.joined x y))

/-- TBE-OP-11735. The cone, the Helly compactum and the line give the required product. -/
public theorem op11735 : FrontierMined.GeneralObstructionRowMUA11735 := by
  have : T1Space C := UniformCone.t1Space
  have : LocallyConnectedSpace C := UniformCone.locallyConnectedSpace
  have : CompactSpace C := UniformCone.compactSpace_iff.mpr inferInstance
  have : FirstCountableTopology C := UniformCone.firstCountableTopology_iff.mpr inferInstance
  have : SeparableSpace C := UniformCone.separableSpace_iff.mpr inferInstance
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.locallyInjectivelyPathConnectedSpace
  refine ⟨(C × Helly.Space) × ℝ, inferInstance, inferInstance, inferInstance, inferInstance,
    fun h ↦ no_local (locallyPathConnectedSpace_prod_iff.mp
      (locallyPathConnectedSpace_prod_iff.mp h).1).1, inferInstance, fun h ↦ ?_,
    inferInstance, inferInstance, fun h ↦ ?_, inferInstance⟩
  · have := (isEmbedding_prodMkLeft (X := C × Helly.Space) (0 : ℝ)).secondCountableTopology
    have := (isEmbedding_prodMkRight (Y := Helly.Space)
      (Classical.arbitrary C)).secondCountableTopology
    exact Helly.not_hereditarilyLindelofSpace inferInstance
  · have := (CoreProductTransfers.seqCompactSpace_prod_iff.mp h).2
    have : CompactSpace ℝ := LindelofSpace.compactSpace
    exact noncompact_univ ℝ isCompact_univ

end TopologyByExample.OpenProblems.Resolved.CompactSquareExhaustion
