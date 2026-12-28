/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Compact embeddings in non-locally compact groups

Given a map from a compact space into the group, any sufficiently small
translation is a small perturbation. A translation outside the compact set
of pairwise quotients moves the entire image off itself. A path from the
identity to such a translation, parametrised by a Urysohn function, lets us
separate the images of any two prescribed disjoint closed sets.

For a compact metrizable domain it suffices to do this countably often.
The Baire theorem gives a single embedding. Applied to the Hilbert cube,
this rules out weak infinite dimension in the non-locally compact case.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GroupCompactEmbeddings

variable {K G : Type*} [TopologicalSpace K] [CompactSpace K]
    [TopologicalSpace G]

private theorem open_separating [T2Space G] [NormalSpace G]
    {A B : Set K} (ha : IsClosed A) (hb : IsClosed B) :
    IsOpen {f : C(K,G) | Disjoint (f '' A) (f '' B)} := by
  apply isOpen_iff_forall_mem_open.mpr
  intro f hf
  obtain ⟨U, V, hu, hv, ha', hb', hd⟩ :=
    normal_separation (ha.isCompact.image f.continuous).isClosed
      (hb.isCompact.image f.continuous).isClosed hf
  refine ⟨{g : C(K,G) | MapsTo g A U} ∩ {g : C(K,G) | MapsTo g B V},
    fun g hg ↦ hd.mono (MapsTo.image_subset hg.1) (MapsTo.image_subset hg.2),
    (ContinuousMap.isOpen_setOfPred_mapsTo ha.isCompact hu).inter
      (ContinuousMap.isOpen_setOfPred_mapsTo hb.isCompact hv),
    mapsTo_iff_image_subset.mpr ha', mapsTo_iff_image_subset.mpr hb'⟩

variable [T2Space K] [Group G] [IsTopologicalGroup G] [LocallyPathConnectedSpace G]

private theorem dense_separating (hn : ¬LocallyCompactSpace G)
    {A B : Set K} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    Dense {f : C(K,G) | Disjoint (f '' A) (f '' B)} := by
  rw [dense_iff_inter_open]
  rintro W hw ⟨f, hf⟩
  have hc : Continuous (fun u : C(K,G) ↦ f * u) := continuous_const.mul continuous_id
  have hW : (fun u : C(K,G) ↦ f * u) ⁻¹' W ∈ 𝓝 (ContinuousMap.const K (1 : G)) := by
    apply (hw.preimage hc).mem_nhds
    change f * (1 : C(K,G)) ∈ W
    rwa [mul_one]
  obtain ⟨⟨T, V⟩, ⟨_, hv, hp⟩, hsub⟩ :=
    (Filter.HasBasis.nhds_continuousMapConst (X := K)
      (path_connected_basis (1 : G))).mem_iff.mp hW
  let d : K × K → G := fun z ↦ (f z.1)⁻¹ * f z.2
  have hk : IsCompact (range d) :=
    isCompact_range ((f.continuous.comp continuous_fst).inv.mul
      (f.continuous.comp continuous_snd))
  obtain ⟨g, hg, hng⟩ : ∃ g ∈ V, g ∉ range d := by
    by_contra! h
    exact hn (hk.locallyCompactSpace_of_mem_nhds_of_group (mem_of_superset hv h))
  obtain ⟨p, hp'⟩ := hp.joinedIn _ (mem_of_mem_nhds hv) _ hg
  obtain ⟨q, hq0, hq1, hq⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  let r : K → unitInterval := fun x ↦ ⟨q x, hq x⟩
  have hr : Continuous r := q.continuous.subtype_mk _
  let u : C(K,G) := ⟨p ∘ r, p.continuous.comp hr⟩
  have hu : f * u ∈ W := hsub (show MapsTo u T V from fun x _ ↦ hp' (r x))
  refine ⟨f * u, hu, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  have hx' : r x = 0 := Subtype.ext (hq0 hx)
  have hy' : r y = 1 := Subtype.ext (hq1 hy)
  change f y * p (r y) = f x * p (r x) at he
  rw [hx', hy', p.source, p.target, mul_one] at he
  refine hng ⟨(y, x), ?_⟩
  change (f y)⁻¹ * f x = g
  rw [← he, inv_mul_cancel_left]

/-- Every second-countable compact Hausdorff space embeds in a non-locally
compact, locally path connected, completely metrizable topological group. -/
public theorem compact_embedding [SecondCountableTopology K] [IsCompletelyMetrizableSpace G]
    (hn : ¬LocallyCompactSpace G) : ∃ f : K → G, IsClosedEmbedding f := by
  let := upgradeIsCompletelyMetrizable G
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis K
  have := hb.to_subtype
  let J := {a : B × B // closure a.1.val ⊆ a.2.val}
  let S (j : J) := {f : C(K,G) |
    Disjoint (f '' closure j.val.1.val) (f '' (j.val.2.val)ᶜ)}
  have hs : Dense (⋂ j, S j) := by
    refine dense_iInter_of_isOpen (f := S) (fun j ↦
      open_separating isClosed_closure (hbase.isOpen j.val.2.property).isClosed_compl) fun j ↦ ?_
    exact dense_separating hn isClosed_closure (hbase.isOpen j.val.2.property).isClosed_compl
      (disjoint_compl_right.mono_left j.property)
  obtain ⟨f, hf⟩ := hs.nonempty
  refine ⟨f, f.continuous.isClosedEmbedding ?_⟩
  intro x y he
  by_contra hne
  obtain ⟨V, hv, hxv, hvy⟩ := hbase.exists_subset_of_mem_open
    (show x ∈ ({y} : Set K)ᶜ from hne) isOpen_compl_singleton
  obtain ⟨U, hu, hxu, huv⟩ := hbase.exists_closure_subset ((hbase.isOpen hv).mem_nhds hxv)
  let j : J := ⟨(⟨U, hu⟩, ⟨V, hv⟩), huv⟩
  exact disjoint_left.mp (mem_iInter.mp hf j)
    (mem_image_of_mem f (subset_closure hxu)) ⟨y, fun hy ↦ hvy hy rfl, he.symm⟩

/-- A locally connected weakly infinite-dimensional Polish group is locally compact. -/
public theorem op11625 : ¬ FrontierMined.PolishObstructionRowMUA11625 := by
  rintro ⟨G, t, cm, sep, hl, hn, ⟨⟨grp, ht⟩⟩, hw⟩
  have : LocallyPathConnectedSpace G :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have hn' : ¬LocallyCompactSpace G := fun _ ↦ hn inferInstance
  obtain ⟨_, he⟩ := compact_embedding (K := ℕ → unitInterval) hn'
  exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding he)

end TopologyByExample.OpenProblems.Resolved.GroupCompactEmbeddings
