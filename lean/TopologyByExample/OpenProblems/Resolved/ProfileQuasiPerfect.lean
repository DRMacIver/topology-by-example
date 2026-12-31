/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Tactic

/-!
# Locally compact quasi-perfect preimages of first-countable regular spaces

Take the ultrafilters on the underlying set that contain some compact
subset of the original space. They form an open subspace of the compact
space of ultrafilters. The map sending each to its limit is continuous.
If a sequence of limits converges to a point, a subsequence of the
ultrafilters has a common compact support, by shrinking their supports
in a countable neighbourhood base at that point. This gives both closedness
and countable compactness of fibres, without a cardinality restriction.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactSupportFilters

variable {X : Type} [TopologicalSpace X]

private def part (X : Type) [TopologicalSpace X] : Set (Ultrafilter X) :=
  {u | ∃ K : Set X, IsCompact K ∧ K ∈ u}

private theorem open_part : IsOpen (part X) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro u ⟨K, hk, hu⟩
  exact mem_of_superset ((ultrafilter_isOpen_basic K).mem_nhds hu)
    fun v hv ↦ ⟨K, hk, hv⟩

private theorem piece {K : Set X} (hk : IsCompact K) :
    IsCompact {u : part X | K ∈ u.val} := by
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  have he : (Subtype.val : part X → Ultrafilter X) '' {u | K ∈ u.val} = {u | K ∈ u} := by
    ext u
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact hv
    exact fun hu ↦ ⟨⟨u, K, hk, hu⟩, hu, rfl⟩
  rw [he]
  exact (ultrafilter_isClosed_basic K).isCompact

private theorem converges (u : part X) : ∃ x, (u.val : Filter X) ≤ 𝓝 x := by
  obtain ⟨K, hk, hu⟩ := u.property
  obtain ⟨x, -, hx⟩ := hk.ultrafilter_le_nhds u.val (le_principal_iff.mpr hu)
  exact ⟨x, hx⟩

private noncomputable def project (u : part X) : X := (converges u).choose

private theorem limit (u : part X) : (u.val : Filter X) ≤ 𝓝 (project u) :=
  (converges u).choose_spec

variable [RegularSpace X] [T1Space X]

private theorem onto : Surjective (project (X := X)) := by
  intro x
  let u : part X := ⟨pure x, {x}, isCompact_singleton, by simp⟩
  exact ⟨u, tendsto_nhds_unique (show Tendsto id (u.val : Filter X) (𝓝 (project u)) from
    tendsto_id.mono_right (limit u)) (tendsto_id.mono_right (pure_le_nhds x))⟩

omit [T1Space X] in
private theorem cont : Continuous (project (X := X)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun u hx ↦ ?_
  obtain ⟨F, hf, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset
    (hu.mem_nhds (show project u ∈ U from hx))
  refine mem_of_superset (((ultrafilter_isOpen_basic F).preimage continuous_subtypeVal).mem_nhds
    (show F ∈ u.val from limit u hf)) fun v hv ↦ hsub ?_
  exact hcl.mem_of_tendsto (show Tendsto id (v.val : Filter X) (𝓝 (project v)) from
    tendsto_id.mono_right (limit v)) hv


omit [RegularSpace X] [T1Space X] in
private theorem compact_union {x : X} {K : ℕ → Set X} (hc : ∀ n, IsCompact (K n))
    (h : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, K n ⊆ U) : IsCompact (insert x (⋃ n, K n)) := by
  classical
  refine isCompact_of_finite_subcover fun U hu hs ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (mem_insert x _))
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h _ ((hu i).mem_nhds hi))
  obtain ⟨t, ht⟩ := ((finite_Iio N).isCompact_biUnion fun n _ ↦ hc n).elim_finite_subcover
    U hu (iUnion₂_subset fun n _ ↦ (subset_iUnion K n).trans ((subset_insert _ _).trans hs))
  refine ⟨insert i t, ?_⟩
  rintro y (rfl | hy)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with hl | hl
  · obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨n, hl, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n hl hn⟩

variable [FirstCountableTopology X]

private theorem cluster {u : ℕ → part X} {x : X}
    (ht : Tendsto (project ∘ u) atTop (𝓝 x)) :
    ∃ z : part X, MapClusterPt z atTop u ∧ project z = x := by
  obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
  choose D hd hcl hsub using fun n ↦ exists_mem_nhds_isClosed_subset (hb.mem n)
  obtain ⟨φ, hφ, hp⟩ := extraction_forall_of_eventually fun i ↦
    ht.eventually (interior_mem_nhds.mpr (hd i))
  choose C hc hm using fun n ↦ (u (φ n)).property
  let K (n : ℕ) := C n ∩ D n
  have hk : IsCompact (insert x (⋃ n, K n)) := by
    refine compact_union (fun n ↦ (hc n).inter_right (hcl n)) fun U hu ↦ ?_
    obtain ⟨N, hN⟩ := hb.mem_iff.mp hu
    filter_upwards [eventually_ge_atTop N] with n hn
    exact inter_subset_right.trans ((hsub n).trans ((hb.antitone hn).trans hN))
  have hs (n : ℕ) : K n ∈ (u (φ n)).val := by
    exact inter_mem (hm n) (limit _ (mem_interior_iff_mem_nhds.mp (hp n)))
  obtain ⟨z, -, hz⟩ := (piece hk).isCountablyCompact.seq_clusterPt (u ∘ φ)
    (.of_forall fun n ↦ mem_of_superset (hs n) ((subset_iUnion K n).trans (subset_insert _ _)))
  have hu := hz.of_comp hφ.tendsto_atTop
  refine ⟨z, hu, ?_⟩
  have h := hu.continuousAt_comp cont.continuousAt
  have : NeBot (𝓝 (project z) ⊓ 𝓝 x) := h.clusterPt.mono ht
  exact tendsto_nhds_unique (tendsto_id.mono_right inf_le_left)
    (tendsto_id.mono_right inf_le_right)


private theorem closed : IsClosedMap (project (X := X)) := by
  intro F hf
  refine IsSeqClosed.isClosed fun v x hv ht ↦ ?_
  choose u hu he using hv
  obtain ⟨z, hz, he'⟩ := cluster (u := u) (x := x) (ht.congr fun n ↦ (he n).symm)
  exact ⟨z, hf.mem_of_mapClusterPt hz (.of_forall hu), he'⟩

private theorem fibre (x : X) : CountablyCompactSpace (project ⁻¹' {x} : Set (part X)) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  have ht : Tendsto (project ∘ u) atTop (𝓝 x) :=
    tendsto_const_nhds.congr' (hu.mono fun _ h ↦ (show project _ = x from h).symm)
  obtain ⟨z, hz, he⟩ := cluster ht
  exact ⟨z, he, hz⟩

/-- Every first-countable regular T₁ space is a quasi-perfect image of
a locally compact Hausdorff space. -/
public theorem exists_presentation (X : Type) [TopologicalSpace X] [RegularSpace X] [T1Space X]
    [FirstCountableTopology X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
      T2Space Y ∧ LocallyCompactSpace Y ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f ∧
        ∀ x : X, CountablyCompactSpace (f ⁻¹' {x} : Set Y) :=
  ⟨part X, inferInstance, project, inferInstance, open_part.locallyCompactSpace, cont, closed,
    onto, fibre⟩

/-- TBE-OP-2567. The cardinality bound is unnecessary. -/
public theorem op2567 : Opit1SetTheoretic.VaughanVanDouwenFirstCountableCardCQuasiPerfectImageLc :=
  fun X _ _ _ _ _ ↦ exists_presentation X

assert_standard_axioms op2567

end TopologyByExample.OpenProblems.Resolved.CompactSupportFilters
