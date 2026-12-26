/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NyikosExtensions.Peak
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A locally compact extension giving an escaping sequence a limit

Take the closure of the graph of a continuous real function in the product
of the one-point compactification with ℝ, then remove (∞, 0). A sequence
on which the function is one converges to (∞, 1) if it escapes every compact
set. When the support lies in a countable locally finite union of compact
sets, a single countable family of neighbourhoods suffices at all new points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos.Local

open CardinalCharacteristics OpenProblems

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

/-- A countable family refining all neighbourhoods at points outside the range. -/
@[expose] public def RemainderBasis (e : Y → Z) : Prop :=
  ∃ B : Set (Set Z), B.Countable ∧ ∀ z ∉ range e, ∀ U ∈ 𝓝 z, ∃ V ∈ B, V ∈ 𝓝 z ∧ V ⊆ U

/-- A dense locally compact subspace of a Hausdorff space is open. -/
public theorem isOpenEmbedding_of_dense [LocallyCompactSpace Y] [T2Space Z] {e : Y → Z}
    (he : IsEmbedding e) (hd : DenseRange e) : IsOpenEmbedding e := by
  refine ⟨he, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ ⟨y, rfl⟩
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  rw [he.nhds_eq_comap] at hy
  obtain ⟨V, hv, hs⟩ := hy
  obtain ⟨U, hu, ho, hy⟩ := mem_nhds_iff.mp hv
  have hcl : closure (e '' e ⁻¹' U) ⊆ e '' K :=
    closure_minimal (image_mono ((preimage_mono hu).trans hs)) (hk.image he.continuous).isClosed
  exact mem_of_superset (ho.mem_nhds hy) ((hd.subset_closure_image_preimage_of_isOpen ho).trans
    (hcl.trans (image_subset_range _ _)))

private theorem firstCountable [FirstCountableTopology Y] {e : Y → Z}
    (he : IsOpenEmbedding e) (hb : RemainderBasis e) : FirstCountableTopology Z where
  nhds_generated_countable z := by
    by_cases hz : z ∈ range e
    · obtain ⟨y, rfl⟩ := hz
      rw [← he.map_nhds_eq]
      infer_instance
    obtain ⟨B, hc, hB⟩ := hb
    have : Countable B := hc.to_subtype
    have h : (𝓝 z).HasBasis (fun V : B ↦ V.val ∈ 𝓝 z) Subtype.val := by
      refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
      · obtain ⟨V, hv, hvz, hs⟩ := hB z hz U hu
        exact ⟨⟨V, hv⟩, hvz, hs⟩
      · rintro ⟨V, hv, hs⟩
        exact mem_of_superset hv hs
    exact h.isCountablyGenerated

namespace Graph

open OnePoint



private def graph (f : Y → ℝ) (y : Y) : OnePoint Y × ℝ := (y, f y)

/-- Close the graph and delete the point at height zero over infinity. -/
private def carrier (f : Y → ℝ) : Set (OnePoint Y × ℝ) :=
  closure (range (graph f)) ∩ {(∞, 0)}ᶜ

private def embed (f : Y → ℝ) (y : Y) : carrier f :=
  ⟨graph f y, subset_closure (mem_range_self y), fun h ↦ coe_ne_infty y
    (congrArg Prod.fst (show graph f y = (∞, 0) from h))⟩

variable {f : Y → ℝ}

private theorem isEmbedding (hf : Continuous f) : IsEmbedding (embed f) := by
  have h : IsEmbedding (graph f) := .of_comp (continuous_coe.prodMk hf)
    continuous_fst isOpenEmbedding_coe.isEmbedding
  exact h.codRestrict (carrier f) (fun y ↦ (embed f y).property)

private theorem dense (f : Y → ℝ) : DenseRange (embed f) := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  exact inter_subset_left

private theorem finite_fibre (hf : Continuous f) {z : carrier f} {y : Y}
    (hy : (y : OnePoint Y) = z.val.1) : f y = z.val.2 := by
  let g : Y × ℝ → OnePoint Y × ℝ := Prod.map (↑) id
  have ho : IsOpenMap g := isOpenMap_coe.prodMap IsOpenMap.id
  have h : (y, z.val.2) ∈ g ⁻¹' closure (range (graph f)) := by
    change ((y : OnePoint Y), z.val.2) ∈ closure (range (graph f))
    rw [hy, Prod.mk.eta]
    exact z.property.1
  have hsub : g ⁻¹' range (graph f) ⊆ {p | f p.1 = p.2} := by
    rintro ⟨x, a⟩ ⟨t, ht⟩
    obtain ⟨hx, ha⟩ := Prod.mk.inj (show ((t : OnePoint Y), f t) = ((x : OnePoint Y), a) from ht)
    exact (congrArg f (coe_injective hx)).symm.trans ha
  exact closure_minimal hsub (isClosed_eq (hf.comp continuous_fst) continuous_snd)
    (ho.preimage_closure_subset_closure_preimage h)

private theorem new_fst (hf : Continuous f) (z : carrier f) (hz : z ∉ range (embed f)) :
    z.val.1 = ∞ := by
  by_contra h
  obtain ⟨y, hy⟩ := ne_infty_iff_exists.mp h
  exact hz ⟨y, Subtype.ext (Prod.ext hy (finite_fibre hf hy))⟩

private theorem remainder [T2Space Y] [LocallyCompactSpace Y] {K : ℕ → Set Y}
    (hfin : LocallyFinite K) (hK : ∀ n, IsCompact (K n))
    (hf : Continuous f) (hs : Function.support f ⊆ ⋃ n, K n) : RemainderBasis (embed f) := by
  classical
  let L (E : Finset ℕ) := ⋃ n ∈ E, K n
  let D (E : Finset ℕ) : Set (OnePoint Y) := ((↑) '' L E)ᶜ
  let B (p : Finset ℕ × countableBasis ℝ) : Set (carrier f) :=
    Subtype.val ⁻¹' (D p.1 ×ˢ p.2.val)
  refine ⟨range B, countable_range _, fun z hz U hu ↦ ?_⟩
  have h₁ := new_fst hf z hz
  have h₂ : z.val.2 ≠ 0 := fun he ↦ z.property.2 (Prod.ext h₁ he)
  rw [nhds_subtype_eq_comap] at hu
  obtain ⟨W, hw, hwu⟩ := hu
  rw [nhds_prod_eq, h₁] at hw
  obtain ⟨A, ha, V, hv, hav⟩ := Filter.mem_prod_iff.mp hw
  obtain ⟨C, ⟨-, hc⟩, hca⟩ := hasBasis_nhds_infty.mem_iff.mp ha
  obtain ⟨T, ht, hzt, htv⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.mp
    (inter_mem hv (compl_singleton_mem_nhds h₂))
  let E := (hfin.finite_nonempty_inter_compact hc).toFinset
  have hL : IsCompact (L E) := E.isCompact_biUnion fun n _ ↦ hK n
  have hD : IsOpen (D E) := (hL.image continuous_coe).isClosed.isOpen_compl
  have hzD : z.val.1 ∈ D E := by rw [h₁]; exact infty_notMem_image_coe
  refine ⟨_, mem_range_self (E, ⟨T, ht⟩), ?_, ?_⟩
  · exact ((hD.prod (isOpen_of_mem_countableBasis ht)).preimage
      continuous_subtypeVal).mem_nhds ⟨hzD, hzt⟩
  intro w hwb
  have hd : w.val.1 ∈ D E := hwb.1
  have hwv : w.val.2 ∈ V ∩ {0}ᶜ := htv hwb.2
  refine hwu (hav (show w.val ∈ A ×ˢ V from ⟨hca ?_, hwv.1⟩))
  by_cases hi : w.val.1 = ∞
  · exact Or.inr hi
  obtain ⟨y, hy⟩ := ne_infty_iff_exists.mp hi
  refine Or.inl ⟨y, fun hyc ↦ ?_, hy⟩
  have hyf : f y ≠ 0 := fun h ↦ hwv.2 ((finite_fibre hf hy).symm.trans h)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hs hyf)
  have hne : n ∈ E := (hfin.finite_nonempty_inter_compact hc).mem_toFinset.mpr
    ⟨y, hn, hyc⟩
  exact hd ⟨y, mem_iUnion₂.mpr ⟨n, hne, hn⟩, hy⟩

private theorem tends [FirstCountableTopology Y] {v : ℕ → Y} (h : ∀ y, ¬ MapClusterPt y atTop v)
    (hf : ∀ n, f (v n) = 1) : ∃ z, Tendsto (embed f ∘ v) atTop (𝓝 z) := by
  have htop : Tendsto v atTop (coclosedCompact Y) := by
    refine hasBasis_coclosedCompact.tendsto_right_iff.mpr fun K hk ↦ ?_
    by_contra hn
    obtain ⟨y, -, φ, hφ, hy⟩ := hk.2.tendsto_subseq' (show ∃ᶠ n in atTop, v n ∈ K from hn)
    exact h y (hy.mapClusterPt.of_comp hφ.tendsto_atTop)
  have ht : Tendsto (graph f ∘ v) atTop (𝓝 (∞, 1)) :=
    (tendsto_coe_infty.comp htop).prodMk_nhds (tendsto_const_nhds.congr
      (fun n ↦ (hf n).symm))
  have hz : (∞, 1) ∈ carrier f :=
    ⟨mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _),
      fun h ↦ one_ne_zero (congrArg Prod.snd (show (∞, (1 : ℝ)) = (∞, 0) from h))⟩
  exact ⟨⟨_, hz⟩, tendsto_subtype_rng.mpr ht⟩

end Graph

/-- A locally compact first countable Hausdorff space of weight below 𝔟
can acquire a limit of any escaping sequence. Only countably many new
neighbourhoods are needed for a basis at all new points. -/
public theorem exists_graph_extension [T2Space Y] [LocallyCompactSpace Y]
    [FirstCountableTopology Y] (hw : topWeight Y < boundingNumber)
    (v : ℕ → Y) (hn : ∀ y, ¬ MapClusterPt y atTop v) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T2Space Z ∧ LocallyCompactSpace Z ∧
      FirstCountableTopology Z ∧ ∃ e : Y → Z, IsEmbedding e ∧ DenseRange e ∧
        RemainderBasis e ∧ ∃ z, Tendsto (e ∘ v) atTop (𝓝 z) := by
  obtain ⟨K, hfin, hK, hk⟩ := exists_neighbourhoods hw hn
  obtain ⟨f, hf, hv, hs⟩ := exists_peak hfin hk
  have he := Graph.isEmbedding hf
  have hd := Graph.dense f
  have hb := Graph.remainder hfin hK hf hs
  have hloc : IsLocallyClosed (Graph.carrier f) :=
    isClosed_closure.isLocallyClosed.inter isClosed_singleton.isOpen_compl.isLocallyClosed
  exact ⟨Graph.carrier f, inferInstance, inferInstance, hloc.locallyCompactSpace,
    firstCountable (isOpenEmbedding_of_dense he hd) hb, Graph.embed f, he, hd, hb,
    Graph.tends hn hv⟩

end TopologyByExample.Nyikos.Local
