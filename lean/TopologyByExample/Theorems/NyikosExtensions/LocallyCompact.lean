/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.TFAE
public import TopologyByExample.Theorems.NyikosExtensions.Graph
public import TopologyByExample.Theorems.NyikosExtensions.Iteration
import Mathlib.Tactic.TFAE
import TopologyByExample.Theorems.NyikosExtensions.Bounding

/-!
# Locally compact extensions and the bounding number

Theorem 3.2 of Bardyla, Nyikos and Zdomskyy, *Countably compact extensions
and cardinal characteristics of the continuum*. At a successor stage add
a limit by the graph construction, then realize the extension by its
neighbourhood traces. At a limit stage the space is Hausdorff by separation
of the traces. Each previous stage is a dense locally compact subspace and
hence open, so the union remains locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics OpenProblems

namespace Local

open Point Iteration

variable {X : Type} [TopologicalSpace X] [FirstCountableTopology X]

private abbrev Data (X : Type) [TopologicalSpace X] := Stage (Point X) (Set X)

/-- Local compactness and a family of traces refining all point filters. -/
private structure Good (s : Data X) : Prop where
  seed : range base ⊆ s.1
  based : ∀ p ∈ s.1, ∀ U ∈ p.F, ∃ V ∈ s.2, V ∈ p.F ∧ V ⊆ U
  hausdorff : T2Space s.1
  locallyCompact : LocallyCompactSpace s.1

private theorem Good.weight {s : Data X} (hs : Good s) : topWeight s.1 ≤ #s.2 := by
  refine Point.weight_le (fun m : s.2 ↦ m.val) ?_
  intro p hp U hu
  obtain ⟨V, hv, h⟩ := hs.based p hp U hu
  exact ⟨⟨V, hv⟩, h⟩

/-- Disjoint neighbourhoods in a stage separate the filters in the whole ambient space. -/
private theorem Good.separate {s : Data X} (hs : Good s) {p q : Point X}
    (hp : p ∈ s.1) (hq : q ∈ s.1) (hne : p ≠ q) :
    ∃ U ∈ p.F, ∃ V ∈ q.F, Disjoint (patch U) (patch V) := by
  have := hs.hausdorff
  have hn : (⟨p, hp⟩ : s.1) ≠ ⟨q, hq⟩ := fun h ↦ hne (congrArg Subtype.val h)
  obtain ⟨A, B, ha, hb, hpa, hqb, hd⟩ := t2_separation hn
  obtain ⟨U, hu, hU⟩ := (subtype_basis ⟨p, hp⟩).mem_iff.mp (ha.mem_nhds hpa)
  obtain ⟨V, hv, hV⟩ := (subtype_basis ⟨q, hq⟩).mem_iff.mp (hb.mem_nhds hqb)
  refine ⟨_, p.interior_mem hu, _, q.interior_mem hv, patch_disjoint ?_⟩
  exact disjoint_left.mpr fun x hx hy ↦ disjoint_left.mp hd
    (hU (show includeBase hs.seed x ∈ _ from mem_interior_iff_mem_nhds.mp hx))
    (hV (show includeBase hs.seed x ∈ _ from mem_interior_iff_mem_nhds.mp hy))

private theorem stable : Stable (Good (X := X)) := by
  intro ι _ hi f hm hf
  obtain ⟨i⟩ := hi
  let Y := (unionStages f).1
  have hiY (j : ι) : (f j).1 ⊆ Y := subset_iUnion (fun j ↦ (f j).1) j
  have hseed : range base ⊆ Y := (hf i).seed.trans (hiY i)
  have hT : T2Space Y := by
    constructor
    intro p q hne
    obtain ⟨j, hj⟩ := mem_iUnion.mp p.property
    obtain ⟨k, hk⟩ := mem_iUnion.mp q.property
    obtain ⟨U, hu, V, hv, hd⟩ := (hf (max j k)).separate
      ((hm (le_max_left _ _)).1 hj) ((hm (le_max_right _ _)).1 hk)
      (fun h ↦ hne (Subtype.ext h))
    exact ⟨_, _, (isOpen_patch U).preimage continuous_subtypeVal,
      (isOpen_patch V).preimage continuous_subtypeVal, hu, hv, hd.preimage _⟩
  have hloc : WeaklyLocallyCompactSpace Y := by
    constructor
    intro p
    obtain ⟨j, hj⟩ := mem_iUnion.mp p.property
    have := (hf j).locallyCompact
    have hd : DenseRange (Set.inclusion (hiY j)) := by
      intro q
      refine closure_mono ?_ (denseRange_includeBase hseed q)
      rintro _ ⟨x, rfl⟩
      exact ⟨includeBase (hf j).seed x, rfl⟩
    have he := isOpenEmbedding_of_dense (IsEmbedding.inclusion (hiY j)) hd
    obtain ⟨K, hK, hp⟩ := exists_compact_mem_nhds (⟨p.val, hj⟩ : (f j).1)
    exact ⟨_, hK.image he.continuous, he.isOpenMap.image_mem_nhds hp⟩
  refine ⟨hseed, ?_, hT, inferInstanceAs (LocallyCompactSpace Y)⟩
  intro p hp U hu
  obtain ⟨j, hj⟩ := mem_iUnion.mp hp
  obtain ⟨V, hv, h⟩ := (hf j).based p hj U hu
  exact ⟨V, mem_iUnion.mpr ⟨j, hv⟩, h⟩

variable [T2Space X]

private theorem canAdvance (h : boundingNumber = 𝔠) : CanAdvance (Good (X := X)) := by
  intro s hs hc u hu hn
  have := hs.hausdorff
  have := hs.locallyCompact
  let v : ℕ → s.1 := fun n ↦ ⟨u n, hu n⟩
  have hnv (p : s.1) : ¬ MapClusterPt p atTop v := fun h ↦
    hn _ p.property (h.continuousAt_comp continuous_subtypeVal.continuousAt)
  obtain ⟨Z, _, _, _, _, g, hg, hd, ⟨B, hb, hB⟩, z, hz⟩ :=
    exists_graph_extension (hs.weight.trans_lt (hc.trans_eq h.symm)) v hnv
  let e := g ∘ includeBase hs.seed
  have d : IsDenseInducing e := ⟨hg.isInducing.comp (isEmbedding_includeBase hs.seed).isInducing,
    hd.comp (denseRange_includeBase hs.seed) hg.continuous⟩
  have ht := isEmbedding_trace d
  have he (p : s.1) : trace d (g p) = p.val := trace_extend hs.seed hg.isInducing d p
  have hsub : s.1 ⊆ range (trace d) := fun p hp ↦ ⟨_, he ⟨p, hp⟩⟩
  refine ⟨(range (trace d), s.2 ∪ (fun W ↦ e ⁻¹' W) '' B), ⟨hsub, subset_union_left⟩,
    ⟨hs.seed.trans hsub, ?_, ht.toHomeomorph.t2Space,
      ht.toHomeomorph.symm.isOpenEmbedding.locallyCompactSpace⟩,
    (hb.image _).mono fun _ h ↦ h.1.resolve_left h.2, _, mem_range_self z, ?_⟩
  · rintro _ ⟨w, rfl⟩ U hU
    by_cases hw : w ∈ range g
    · obtain ⟨p, rfl⟩ := hw
      rw [he] at hU ⊢
      obtain ⟨V, hv, h⟩ := hs.based _ p.property U hU
      exact ⟨V, Or.inl hv, h⟩
    obtain ⟨W, hW, hwu⟩ := hU
    obtain ⟨V, hv, hV, hvw⟩ := hB w hw W hW
    exact ⟨_, Or.inr (mem_image_of_mem _ hv), preimage_mem_comap hV, (preimage_mono hvw).trans hwu⟩
  · have hlim := (ht.continuous.tendsto z).comp hz
    exact (hlim.congr fun n ↦ he (v n)).mapClusterPt

/-- The locally compact dense extension under 𝔟 = 𝔠. -/
public theorem exists_extension [LocallyCompactSpace X] (h : boundingNumber = 𝔠)
    (hw : topWeight X < 𝔠) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ LocallyCompactSpace Y ∧
      FirstCountableTopology Y ∧ CountablyCompactSpace Y ∧
      ∃ e : X → Y, IsEmbedding e ∧ DenseRange e := by
  rcases isEmpty_or_nonempty X with he | hx
  · exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, id,
      IsEmbedding.id, denseRange_id⟩
  have : Nonempty (Point X) := ⟨Point.base (Classical.choice hx)⟩
  obtain ⟨B, hB, hc⟩ := exists_basis X
  have h₀ : Good (range (base : X → Point X), B) := by
    refine ⟨Subset.rfl, ?_, isEmbedding_base.toHomeomorph.t2Space,
      isEmbedding_base.toHomeomorph.symm.isOpenEmbedding.locallyCompactSpace⟩
    rintro _ ⟨x, rfl⟩ U hu
    obtain ⟨V, hv, hx, hs⟩ := hB.mem_nhds_iff.mp (show U ∈ 𝓝 x from hu)
    exact ⟨V, hv, (hB.isOpen hv).mem_nhds hx, hs⟩
  obtain ⟨s, hs, hcomp⟩ := Iteration.complete stable (canAdvance h)
    (fun _ hs hc ↦ mk_le_continuum (hs.weight.trans hc)) _ h₀ (hc.trans_lt hw)
  exact ⟨s.1, inferInstance, hs.hausdorff, hs.locallyCompact, inferInstance, hcomp,
    includeBase hs.seed, isEmbedding_includeBase hs.seed, denseRange_includeBase hs.seed⟩

end Local

/-- The bounding number is the continuum exactly when small locally
compact first countable Hausdorff spaces admit first countable countably
compact Hausdorff dense extensions. The weight version also preserves
local compactness. -/
public theorem locallyCompact_tfae :
    List.TFAE [boundingNumber = 𝔠,
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
        [FirstCountableTopology X], topWeight X < 𝔠 →
        ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ LocallyCompactSpace Y ∧
          FirstCountableTopology Y ∧ CountablyCompactSpace Y ∧
          ∃ e : X → Y, IsEmbedding e ∧ DenseRange e,
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
        [FirstCountableTopology X], #X < 𝔠 →
        ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ FirstCountableTopology Y ∧
          CountablyCompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e ∧ DenseRange e] := by
  tfae_have 1 → 2 := fun h _ _ _ _ _ hw ↦ Local.exists_extension h hw
  tfae_have 2 → 3 := by
    intro H X _ _ _ _ h
    obtain ⟨Y, t, h₁, -, h₂, h₃, he⟩ := H X (topWeight_lt_of_mk_lt h)
    exact ⟨Y, t, h₁, h₂, h₃, he⟩
  tfae_have 3 → 1 := by
    intro H
    refine boundingNumber_le_continuum.eq_of_not_lt fun h ↦ ?_
    obtain ⟨X, _, _, _, _, _, _, hx, hn⟩ := exists_bounding_counterexample
    obtain ⟨Y, _, _, _, _, e, he, -⟩ := H X (hx.trans_lt h)
    exact hn Y e he
  tfae_finish

end TopologyByExample.Nyikos
